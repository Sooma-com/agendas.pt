//! Agendas.pt: tests of the fork's own behaviour on top of upstream 2.0
//! (root public URLs, the `/u/` redirect, the visitor's language cookie,
//! content translations, following the default availability, and team
//! bookings on the assignee's dashboard).

use super::*;

/// Every static first path segment a route uses must be reserved, or a user
/// could take it as a username and shadow (or be shadowed by) that route.
#[test]
fn routes_stay_within_reserved_top_level() {
    let src = include_str!("../mod.rs");
    let mut missing = Vec::new();
    for (at, _) in src.match_indices(".route(\"/") {
        let rest = &src[at + ".route(\"/".len()..];
        let path = &rest[..rest.find('"').unwrap()];
        let first = path.split('/').next().unwrap_or("");
        if first.is_empty() || first.starts_with('{') {
            continue;
        }
        if !RESERVED_TOP_LEVEL.contains(&first) {
            missing.push(first.to_string());
        }
    }
    missing.sort();
    missing.dedup();
    assert!(
        missing.is_empty(),
        "add these to RESERVED_TOP_LEVEL: {missing:?}"
    );
}

#[tokio::test]
async fn u_prefix_redirects_to_the_root_page() {
    let (app, _pool, _session, _et_id) = setup_test_app().await;
    let res = app
        .oneshot(get("/u/testuser/test-meeting?month=2030-01"))
        .await
        .unwrap();
    assert_eq!(res.status(), axum::http::StatusCode::PERMANENT_REDIRECT);
    assert_eq!(
        res.headers().get("location").unwrap(),
        "/testuser/test-meeting?month=2030-01"
    );
}

#[tokio::test]
async fn u_prefix_redirect_never_leaves_the_site() {
    let (app, _pool, _session, _et_id) = setup_test_app().await;
    let res = app.oneshot(get("/u//evil.example/x")).await.unwrap();
    let location = res
        .headers()
        .get("location")
        .map(|v| v.to_str().unwrap().to_string())
        .unwrap_or_default();
    assert!(!location.starts_with("//"), "{location}");
}

#[tokio::test]
async fn profile_is_served_at_the_root() {
    let (app, _pool, _session, _et_id) = setup_test_app().await;
    let res = app.oneshot(get("/testuser")).await.unwrap();
    assert_eq!(res.status(), axum::http::StatusCode::OK);
    let body = body_string(res).await;
    assert!(body.contains("href=\"/testuser/test-meeting\""), "{body}");
    assert!(!body.contains("/u/testuser"));
}

#[tokio::test]
async fn language_cookie_beats_accept_language_on_public_pages() {
    let (app, _pool, _session, _et_id) = setup_test_app().await;
    let req = axum::http::Request::builder()
        .uri("/testuser")
        .header("accept-language", "en-GB,en;q=0.9")
        .header("cookie", "calrs_lang=pt")
        .body(Body::empty())
        .unwrap();
    let body = body_string(app.oneshot(req).await.unwrap()).await;
    assert!(body.contains("<html lang=\"pt-PT\""), "{}", &body[..200]);
}

#[tokio::test]
async fn about_page_follows_the_visitor() {
    let (app, _pool, _session, _et_id) = setup_test_app().await;
    let body = body_string(
        app.clone()
            .oneshot(get_with_language("/about", "pt-PT"))
            .await
            .unwrap(),
    )
    .await;
    assert!(body.contains("Agendamentos gratuitos"), "{body}");
    let body = body_string(
        app.oneshot(get_with_language("/about", "en"))
            .await
            .unwrap(),
    )
    .await;
    assert!(body.contains("Free scheduling"), "{body}");
}

#[tokio::test]
async fn dutch_is_offered_for_pages_and_content() {
    let (app, pool, _session, _et_id) = setup_test_app().await;
    let body = body_string(
        app.clone()
            .oneshot(get_with_language("/about", "nl-NL,nl;q=0.9"))
            .await
            .unwrap(),
    )
    .await;
    assert!(body.contains("Gratis afspraken plannen"), "{body}");
    assert!(body.contains("<html lang=\"nl\""), "{}", &body[..200]);
    sqlx::query(
        "UPDATE users SET language = 'pt', active_languages = 'nl' WHERE username = 'testuser'",
    )
    .execute(&pool)
    .await
    .unwrap();
    let page = body_string(app.oneshot(get("/testuser")).await.unwrap()).await;
    assert!(page.contains("Nederlands"), "the switcher offers Dutch");
}

#[tokio::test]
async fn event_type_title_follows_the_visitor_language() {
    let (app, pool, _session, et_id) = setup_test_app().await;
    sqlx::query("UPDATE event_types SET default_lang = 'pt', title = 'Reunião' WHERE id = ?")
        .bind(&et_id)
        .execute(&pool)
        .await
        .unwrap();
    sqlx::query(
        "INSERT INTO event_type_translations (event_type_id, lang, title, description) VALUES (?, 'en', 'Meeting', NULL)",
    )
    .bind(&et_id)
    .execute(&pool)
    .await
    .unwrap();
    let en = body_string(
        app.clone()
            .oneshot(get_with_language("/testuser/test-meeting", "en"))
            .await
            .unwrap(),
    )
    .await;
    assert!(en.contains("<h1>Meeting</h1>"), "{en}");
    let pt = body_string(
        app.oneshot(get_with_language("/testuser/test-meeting", "pt-PT"))
            .await
            .unwrap(),
    )
    .await;
    assert!(pt.contains("<h1>Reunião</h1>"), "{pt}");
}

#[tokio::test]
async fn following_the_default_availability_reads_the_users_hours() {
    let pool = setup_test_db().await;
    let (user_id, _account_id, et_id) = seed_test_data(&pool).await;
    sqlx::query(
        "INSERT INTO user_availability_rules (id, user_id, day_of_week, start_time, end_time) VALUES (?, ?, 6, '10:00', '12:00')",
    )
    .bind(uuid::Uuid::new_v4().to_string())
    .bind(&user_id)
    .execute(&pool)
    .await
    .unwrap();

    let rules = |pool: SqlitePool, et_id: String| async move {
        sqlx::query_as::<_, (i64, String, String)>(
            "SELECT day_of_week, start_time, end_time FROM effective_availability_rules WHERE event_type_id = ? ORDER BY day_of_week",
        )
        .bind(et_id)
        .fetch_all(&pool)
        .await
        .unwrap()
    };
    // Own rules: Monday to Friday, 09:00 to 17:00.
    let own = rules(pool.clone(), et_id.clone()).await;
    assert_eq!(own.len(), 5);
    assert_eq!(own[0], (1, "09:00".into(), "17:00".into()));

    sqlx::query("UPDATE event_types SET follow_default_availability = 1 WHERE id = ?")
        .bind(&et_id)
        .execute(&pool)
        .await
        .unwrap();
    let followed = rules(pool.clone(), et_id.clone()).await;
    assert_eq!(followed, vec![(6, "10:00".into(), "12:00".into())]);
}

/// Fork fix 4c11a34: a round robin booking shows on the dashboard of the
/// member it was assigned to, not only on the event type creator's.
#[tokio::test]
async fn assigned_team_booking_is_on_the_assignees_dashboard() {
    let (app, pool, _owner_session, _et_id) = setup_test_app().await;
    let (_team_id, team_et) = seed_team_event_type(&pool).await;
    let (member_id, member_session) =
        insert_test_user_with_session(&pool, "Rita Member", "rita@example.com", "rita").await;
    let (other_id, other_session) =
        insert_test_user_with_session(&pool, "Other Member", "other@example.com", "other").await;
    let team_id: String = sqlx::query_scalar("SELECT team_id FROM event_types WHERE id = ?")
        .bind(&team_et)
        .fetch_one(&pool)
        .await
        .unwrap();
    for uid in [&member_id, &other_id] {
        sqlx::query("INSERT INTO team_members (team_id, user_id, role, source) VALUES (?, ?, 'member', 'direct')")
            .bind(&team_id)
            .bind(uid)
            .execute(&pool)
            .await
            .unwrap();
    }
    let start = booking_start_at(Duration::days(3));
    let end = booking_end_at(Duration::days(3), 30);
    sqlx::query(
        "INSERT INTO bookings (id, event_type_id, uid, guest_name, guest_email, guest_timezone, start_at, end_at, status, cancel_token, reschedule_token, assigned_user_id) \
         VALUES (?, ?, ?, 'Guest Assigned', 'g@example.com', 'UTC', ?, ?, 'confirmed', ?, ?, ?)",
    )
    .bind(uuid::Uuid::new_v4().to_string())
    .bind(&team_et)
    .bind(uuid::Uuid::new_v4().to_string())
    .bind(&start)
    .bind(&end)
    .bind(uuid::Uuid::new_v4().to_string())
    .bind(uuid::Uuid::new_v4().to_string())
    .bind(&member_id)
    .execute(&pool)
    .await
    .unwrap();

    let member = body_string(
        app.clone()
            .oneshot(get_authed("/dashboard/bookings", &member_session))
            .await
            .unwrap(),
    )
    .await;
    assert!(member.contains("Guest Assigned"), "assignee must see it");
    let other = body_string(
        app.oneshot(get_authed("/dashboard/bookings", &other_session))
            .await
            .unwrap(),
    )
    .await;
    assert!(
        !other.contains("Guest Assigned"),
        "another plain member must not see it"
    );
}

#[tokio::test]
async fn reserved_names_cannot_be_usernames() {
    for name in ["about", "dashboard", "team", "u", "favicon.ico"] {
        assert!(RESERVED_TOP_LEVEL.contains(&name), "{name}");
    }
}

/// The guest reads reminders (and every later email about the booking) with
/// the event type title in the language they booked in, not the host's.
#[tokio::test]
async fn reminders_use_the_title_in_the_booking_language() {
    let pool = setup_test_db().await;
    let (_user_id, _account_id, et_id) = seed_test_data(&pool).await;
    sqlx::query(
        "UPDATE event_types SET title = 'Reunião', default_lang = 'pt', reminder_minutes = 60 WHERE id = ?",
    )
    .bind(&et_id)
    .execute(&pool)
    .await
    .unwrap();
    sqlx::query(
        "INSERT INTO event_type_translations (event_type_id, lang, title) VALUES (?, 'en', 'Meeting')",
    )
    .bind(&et_id)
    .execute(&pool)
    .await
    .unwrap();
    for (i, (lang, email)) in [
        ("en", "en@example.com"),
        ("pt", "pt@example.com"),
        ("fr", "fr@example.com"),
    ]
    .into_iter()
    .enumerate()
    {
        let start = Utc::now() + Duration::minutes(30 + i as i64);
        sqlx::query(
            "INSERT INTO bookings (id, event_type_id, uid, guest_name, guest_email, guest_timezone, start_at, end_at, status, cancel_token, reschedule_token, language, time_version) \
             VALUES (?, ?, ?, 'Guest', ?, 'UTC', ?, ?, 'confirmed', ?, ?, ?, 1)",
        )
        .bind(uuid::Uuid::new_v4().to_string())
        .bind(&et_id)
        .bind(uuid::Uuid::new_v4().to_string())
        .bind(email)
        .bind(start.format("%Y-%m-%dT%H:%M:%SZ").to_string())
        .bind((start + Duration::minutes(30)).format("%Y-%m-%dT%H:%M:%SZ").to_string())
        .bind(uuid::Uuid::new_v4().to_string())
        .bind(uuid::Uuid::new_v4().to_string())
        .bind(lang)
        .execute(&pool)
        .await
        .unwrap();
    }
    let due = crate::web::notify::due_reminders(&pool, Utc::now()).await;
    let title_for = |email: &str| {
        due.iter()
            .find(|r| r.2 == email)
            .map(|r| r.6.clone())
            .unwrap_or_default()
    };
    assert_eq!(title_for("en@example.com"), "Meeting");
    assert_eq!(title_for("pt@example.com"), "Reunião");
    // No French translation: the base title.
    assert_eq!(title_for("fr@example.com"), "Reunião");
}

/// `?lang=` is read by a script in base.html with its own list of codes: it
/// must know every content language.
#[test]
fn lang_parameter_script_knows_every_content_language() {
    let base = include_str!("../../../templates/base.html");
    let line = base
        .lines()
        .find(|l| l.contains("var SUP = ["))
        .expect("SUP list in base.html");
    for code in crate::web::content_langs::CONTENT_LANGS {
        assert!(
            line.contains(&format!("'{code}'")),
            "{code} missing: {line}"
        );
    }
}

/// Types nobody has placed by hand read from the shortest to the longest.
#[tokio::test]
async fn unplaced_event_types_go_from_shortest_to_longest() {
    let (app, pool, _session, et_id) = setup_test_app().await;
    let account_id: String = sqlx::query_scalar("SELECT account_id FROM event_types WHERE id = ?")
        .bind(&et_id)
        .fetch_one(&pool)
        .await
        .unwrap();
    sqlx::query("UPDATE event_types SET duration_min = 25, title = 'Middle', created_at = '2026-06-26 03:15:32' WHERE id = ?")
        .bind(&et_id)
        .execute(&pool)
        .await
        .unwrap();
    for (slug, title, min) in [("long", "Longest", 50), ("short", "Shortest", 15)] {
        sqlx::query(
            "INSERT INTO event_types (id, account_id, slug, title, duration_min, buffer_before, buffer_after, min_notice_min, enabled, created_at) \
             VALUES (?, ?, ?, ?, ?, 0, 0, 0, 1, '2026-06-26 03:15:32')",
        )
        .bind(uuid::Uuid::new_v4().to_string())
        .bind(&account_id)
        .bind(slug)
        .bind(title)
        .bind(min)
        .execute(&pool)
        .await
        .unwrap();
    }
    let body = body_string(app.oneshot(get("/testuser")).await.unwrap()).await;
    let at = |t: &str| body.find(t).unwrap_or_else(|| panic!("{t} missing"));
    assert!(
        at("Shortest") < at("Middle") && at("Middle") < at("Longest"),
        "{body}"
    );
}
