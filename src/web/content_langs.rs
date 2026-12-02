//! Agendas.pt: content written in several languages.
//!
//! The base columns (`event_types.title`/`description`, `users.bio`,
//! `teams.name`/`description`) hold the content in its default language; the
//! `*_translations` tables hold the other languages (migrations
//! `20260901000002` to `20260901000007`). Each user has a default content
//! language (`users.language`, which also drives their dashboard) and a set of
//! additionally active languages (`users.active_languages`), which decide the
//! language tabs of their forms and the languages the public switcher offers
//! on their pages. Visitors read the translation in their language when one
//! exists, the default language otherwise.

use super::*;

/// The languages content can be written in, in display order. `de-formal` is
/// a register of the interface, not a content language: German content is
/// stored under `de`.
pub(super) const CONTENT_LANGS: [&str; 7] = ["en", "pt", "es", "fr", "de", "it", "nl"];

/// The content language a page language reads: German content for both
/// registers of German.
pub(super) fn content_lang(lang: &str) -> &str {
    match lang {
        "de-formal" => "de",
        other => other,
    }
}

/// The default content language when a user has none saved.
const FALLBACK_CONTENT_LANG: &str = "pt";

/// Ordered content languages from a default preference and an active list
/// (comma-separated): the default first, then the others in display order.
pub(super) fn content_langs(default_pref: Option<&str>, active_csv: Option<&str>) -> Vec<String> {
    let default = default_pref
        .map(content_lang)
        .filter(|s| CONTENT_LANGS.contains(s))
        .unwrap_or(FALLBACK_CONTENT_LANG);
    let set: std::collections::HashSet<&str> = active_csv
        .unwrap_or("")
        .split(',')
        .map(str::trim)
        .filter(|s| !s.is_empty())
        .collect();
    let mut langs = vec![default.to_string()];
    langs.extend(
        CONTENT_LANGS
            .iter()
            .filter(|c| **c != default && set.contains(*c))
            .map(|c| c.to_string()),
    );
    langs
}

/// A user's default content language and their active languages (default
/// included, first).
pub(super) fn user_content_langs(user: &crate::models::User) -> (String, Vec<String>) {
    let langs = content_langs(user.language.as_deref(), user.active_languages.as_deref());
    (langs[0].clone(), langs)
}

/// The native name of a language, for tabs and the switcher.
fn language_label(code: &str) -> &'static str {
    crate::i18n::supported_with_labels()
        .find(|(c, _)| *c == code)
        .map(|(_, label)| label)
        .unwrap_or("")
}

/// The public language switcher's options, `[{code, label}]`, for a set of
/// codes, deduplicated and in display order.
pub(super) fn page_lang_options(codes: &[String]) -> Vec<minijinja::Value> {
    CONTENT_LANGS
        .iter()
        .filter(|code| codes.iter().any(|c| c == *code))
        .map(|code| context! { code => code, label => language_label(code) })
        .collect()
}

/// The languages a user's pages offer: their default and active languages.
pub(super) async fn user_page_langs(pool: &SqlitePool, user_id: &str) -> Vec<String> {
    let row: Option<(Option<String>, Option<String>)> =
        sqlx::query_as("SELECT language, active_languages FROM users WHERE id = ?")
            .bind(user_id)
            .fetch_optional(pool)
            .await
            .unwrap_or(None);
    let (lang, active) = row.unwrap_or_default();
    content_langs(lang.as_deref(), active.as_deref())
}

/// The languages a team offers: those of its enabled members, so the switcher
/// shows what the team can serve, each event falling back to its default
/// language where a translation is missing.
pub(super) async fn team_member_langs(pool: &SqlitePool, team_id: &str) -> Vec<String> {
    let rows: Vec<(Option<String>, Option<String>)> = sqlx::query_as(
        "SELECT u.language, u.active_languages FROM users u
         JOIN team_members tm ON tm.user_id = u.id
         WHERE tm.team_id = ? AND u.enabled = 1",
    )
    .bind(team_id)
    .fetch_all(pool)
    .await
    .unwrap_or_default();
    rows.iter()
        .flat_map(|(lang, active)| content_langs(lang.as_deref(), active.as_deref()))
        .collect()
}

/// The languages an event type's pages offer: its team's, or its owner's.
pub(super) async fn et_page_langs(pool: &SqlitePool, et_id: &str) -> Vec<String> {
    let row: Option<(Option<String>, Option<String>)> = sqlx::query_as(
        "SELECT et.team_id, a.user_id FROM event_types et
         LEFT JOIN accounts a ON a.id = et.account_id
         WHERE et.id = ?",
    )
    .bind(et_id)
    .fetch_optional(pool)
    .await
    .unwrap_or(None);
    match row {
        Some((Some(team_id), _)) if !team_id.is_empty() => team_member_langs(pool, &team_id).await,
        Some((_, Some(user_id))) => user_page_langs(pool, &user_id).await,
        _ => vec![FALLBACK_CONTENT_LANG.to_string()],
    }
}

/// Switcher options for an event type's pages.
pub(super) async fn et_page_languages(pool: &SqlitePool, et_id: &str) -> Vec<minijinja::Value> {
    page_lang_options(&et_page_langs(pool, et_id).await)
}

/// Deterministic avatar colour for a member's initials: a hue from a stable
/// FNV-1a hash (no per-process seed, so it survives restarts), with fixed
/// saturation and lightness readable under white text.
pub(super) fn color_from_initials(initials: &str) -> String {
    let mut hash: u32 = 2_166_136_261;
    for b in initials.to_uppercase().bytes() {
        hash ^= b as u32;
        hash = hash.wrapping_mul(16_777_619);
    }
    format!("hsl({}, 55%, 42%)", hash % 360)
}

// --- Event types ---

/// A form's text for `lang` in one of its per-language fields, trimmed,
/// `None` when blank.
fn field(value: Option<&str>) -> Option<&str> {
    value.map(str::trim).filter(|s| !s.is_empty())
}

/// The title the event type form posted for a non-default language.
pub(super) fn form_title_for<'a>(form: &'a EventTypeForm, lang: &str) -> Option<&'a str> {
    field(match lang {
        "en" => form.title_en.as_deref(),
        "pt" => form.title_pt.as_deref(),
        "es" => form.title_es.as_deref(),
        "fr" => form.title_fr.as_deref(),
        "de" => form.title_de.as_deref(),
        "it" => form.title_it.as_deref(),
        "nl" => form.title_nl.as_deref(),
        _ => None,
    })
}

/// The description the event type form posted for a non-default language.
pub(super) fn form_desc_for<'a>(form: &'a EventTypeForm, lang: &str) -> Option<&'a str> {
    field(match lang {
        "en" => form.description_en.as_deref(),
        "pt" => form.description_pt.as_deref(),
        "es" => form.description_es.as_deref(),
        "fr" => form.description_fr.as_deref(),
        "de" => form.description_de.as_deref(),
        "it" => form.description_it.as_deref(),
        "nl" => form.description_nl.as_deref(),
        _ => None,
    })
}

/// Whether the event type form carried its language tabs. Older clients (and
/// the API) post none: the stored translations are then left alone.
fn form_has_translations(form: &EventTypeForm) -> bool {
    CONTENT_LANGS
        .iter()
        .any(|l| form_title_for_raw(form, l).is_some() || form_desc_for_raw(form, l).is_some())
}

fn form_title_for_raw<'a>(form: &'a EventTypeForm, lang: &str) -> Option<&'a str> {
    match lang {
        "en" => form.title_en.as_deref(),
        "pt" => form.title_pt.as_deref(),
        "es" => form.title_es.as_deref(),
        "fr" => form.title_fr.as_deref(),
        "de" => form.title_de.as_deref(),
        "it" => form.title_it.as_deref(),
        "nl" => form.title_nl.as_deref(),
        _ => None,
    }
}

fn form_desc_for_raw<'a>(form: &'a EventTypeForm, lang: &str) -> Option<&'a str> {
    match lang {
        "en" => form.description_en.as_deref(),
        "pt" => form.description_pt.as_deref(),
        "es" => form.description_es.as_deref(),
        "fr" => form.description_fr.as_deref(),
        "de" => form.description_de.as_deref(),
        "it" => form.description_it.as_deref(),
        "nl" => form.description_nl.as_deref(),
        _ => None,
    }
}

/// Stores what the event type form posted: the default content language on a
/// new event type, whether it follows the default schedule (personal event
/// types only), and the translations of every non-default active language
/// (removed when blank or no longer active). Called after the event type's
/// own INSERT or UPDATE.
pub(super) async fn save_event_type_content(
    pool: &SqlitePool,
    et_id: &str,
    user: &crate::models::User,
    form: &EventTypeForm,
    creating: bool,
) {
    let (user_default, active) = user_content_langs(user);
    if creating {
        let _ = sqlx::query("UPDATE event_types SET default_lang = ? WHERE id = ?")
            .bind(&user_default)
            .bind(et_id)
            .execute(pool)
            .await;
    }
    // Only personal event types follow their owner's schedule.
    let follow = form.follow_default_availability.as_deref() == Some("on");
    let _ = sqlx::query(
        "UPDATE event_types SET follow_default_availability = ? WHERE id = ? AND team_id IS NULL",
    )
    .bind(follow as i32)
    .bind(et_id)
    .execute(pool)
    .await;

    if !creating && !form_has_translations(form) {
        return;
    }
    let default: String = sqlx::query_scalar(
        "SELECT COALESCE(NULLIF(default_lang, ''), ?) FROM event_types WHERE id = ?",
    )
    .bind(FALLBACK_CONTENT_LANG)
    .bind(et_id)
    .fetch_one(pool)
    .await
    .unwrap_or_else(|_| FALLBACK_CONTENT_LANG.to_string());
    for lang in CONTENT_LANGS {
        if lang == default {
            continue;
        }
        let keep = active.iter().any(|l| l == lang);
        let title = form_title_for(form, lang).filter(|_| keep);
        let desc = form_desc_for(form, lang).filter(|_| keep);
        if title.is_none() && desc.is_none() {
            let _ = sqlx::query(
                "DELETE FROM event_type_translations WHERE event_type_id = ? AND lang = ?",
            )
            .bind(et_id)
            .bind(lang)
            .execute(pool)
            .await;
        } else {
            let _ = sqlx::query(
                "INSERT INTO event_type_translations (event_type_id, lang, title, description)
                 VALUES (?, ?, ?, ?)
                 ON CONFLICT(event_type_id, lang) DO UPDATE
                 SET title = excluded.title, description = excluded.description",
            )
            .bind(et_id)
            .bind(lang)
            .bind(title)
            .bind(desc)
            .execute(pool)
            .await;
        }
    }
}

/// The language tabs of the event type form, `(form_languages, form_titles,
/// form_descriptions)`: `[{code, label, is_default}]` in tab order (the
/// default first) and the text of each tab.
pub(super) type LangFormContext = (
    Vec<minijinja::Value>,
    std::collections::HashMap<String, String>,
    std::collections::HashMap<String, String>,
);

fn lang_form_context(
    default_lang: &str,
    show_langs: &[String],
    content: &std::collections::HashMap<String, (String, String)>,
) -> LangFormContext {
    let mut tabs = Vec::new();
    let mut titles = std::collections::HashMap::new();
    let mut descs = std::collections::HashMap::new();
    for code in show_langs {
        tabs.push(context! {
            code => code,
            label => language_label(code),
            is_default => code == default_lang,
        });
        let (t, d) = content.get(code).cloned().unwrap_or_default();
        titles.insert(code.clone(), t);
        descs.insert(code.clone(), d);
    }
    (tabs, titles, descs)
}

/// The tabs of a new event type form: the user's languages, empty.
pub(super) fn new_et_lang_context(user: &crate::models::User) -> LangFormContext {
    let (default, active) = user_content_langs(user);
    lang_form_context(&default, &active, &std::collections::HashMap::new())
}

/// The tabs of an event type being edited: its default language first, then
/// the editor's active languages and any language it has a translation in,
/// filled from the stored content.
pub(super) async fn edit_et_lang_context(
    pool: &SqlitePool,
    et_id: &str,
    editor: &crate::models::User,
    base_title: &str,
    base_desc: Option<&str>,
) -> LangFormContext {
    let default: String = sqlx::query_scalar(
        "SELECT COALESCE(NULLIF(default_lang, ''), ?) FROM event_types WHERE id = ?",
    )
    .bind(FALLBACK_CONTENT_LANG)
    .bind(et_id)
    .fetch_one(pool)
    .await
    .unwrap_or_else(|_| FALLBACK_CONTENT_LANG.to_string());
    let rows: Vec<(String, Option<String>, Option<String>)> = sqlx::query_as(
        "SELECT lang, title, description FROM event_type_translations WHERE event_type_id = ?",
    )
    .bind(et_id)
    .fetch_all(pool)
    .await
    .unwrap_or_default();
    let mut content = std::collections::HashMap::new();
    content.insert(
        default.clone(),
        (
            base_title.to_string(),
            base_desc.unwrap_or_default().to_string(),
        ),
    );
    for (lang, t, d) in rows {
        content.insert(lang, (t.unwrap_or_default(), d.unwrap_or_default()));
    }
    let (_, editor_active) = user_content_langs(editor);
    let mut show = vec![default.clone()];
    show.extend(
        CONTENT_LANGS
            .iter()
            .filter(|c| **c != default)
            .filter(|c| editor_active.iter().any(|l| l == *c) || content.contains_key(**c))
            .map(|c| c.to_string()),
    );
    lang_form_context(&default, &show, &content)
}

/// The tabs of an event type form sent back with an error: what was posted.
pub(super) async fn posted_et_lang_context(
    pool: &SqlitePool,
    et_id: Option<&str>,
    editor: &crate::models::User,
    form: &EventTypeForm,
) -> LangFormContext {
    let (user_default, user_active) = user_content_langs(editor);
    let default = match et_id {
        Some(id) => sqlx::query_scalar(
            "SELECT COALESCE(NULLIF(default_lang, ''), ?) FROM event_types WHERE id = ?",
        )
        .bind(FALLBACK_CONTENT_LANG)
        .bind(id)
        .fetch_one(pool)
        .await
        .unwrap_or(user_default),
        None => user_default,
    };
    let mut show = vec![default.clone()];
    show.extend(
        CONTENT_LANGS
            .iter()
            .filter(|c| **c != default)
            .filter(|c| {
                user_active.iter().any(|l| l == *c)
                    || form_title_for(form, c).is_some()
                    || form_desc_for(form, c).is_some()
            })
            .map(|c| c.to_string()),
    );
    let mut content = std::collections::HashMap::new();
    content.insert(
        default.clone(),
        (
            form.title.clone(),
            form.description.clone().unwrap_or_default(),
        ),
    );
    for code in &show[1..] {
        content.insert(
            code.clone(),
            (
                form_title_for(form, code).unwrap_or("").to_string(),
                form_desc_for(form, code).unwrap_or("").to_string(),
            ),
        );
    }
    lang_form_context(&default, &show, &content)
}

/// Whether an event type follows its owner's default schedule.
pub(super) async fn follows_default_availability(pool: &SqlitePool, et_id: &str) -> bool {
    sqlx::query_scalar::<_, i64>("SELECT follow_default_availability FROM event_types WHERE id = ?")
        .bind(et_id)
        .fetch_optional(pool)
        .await
        .ok()
        .flatten()
        .is_some_and(|v| v != 0)
}

/// The translated title and description of an event type in `lang`, each
/// `None` when not translated.
pub(super) async fn et_translation(
    pool: &SqlitePool,
    et_id: &str,
    lang: &str,
) -> (Option<String>, Option<String>) {
    let row: Option<(Option<String>, Option<String>)> = sqlx::query_as(
        "SELECT title, description FROM event_type_translations
         WHERE event_type_id = ? AND lang = ?",
    )
    .bind(et_id)
    .bind(content_lang(lang))
    .fetch_optional(pool)
    .await
    .unwrap_or(None);
    let (t, d) = row.unwrap_or_default();
    let keep = |s: Option<String>| s.filter(|s| !s.trim().is_empty());
    (keep(t), keep(d))
}

/// An event type's title in `lang`, else `base`.
pub(super) async fn localized_et_title(
    pool: &SqlitePool,
    et_id: &str,
    lang: &str,
    base: String,
) -> String {
    et_translation(pool, et_id, lang).await.0.unwrap_or(base)
}

/// Replaces `title` and `description` by their `lang` translation where one
/// exists. The description falls back on its own: a translated title with no
/// translated description keeps the default description.
pub(super) async fn localize_et(
    pool: &SqlitePool,
    et_id: &str,
    lang: &str,
    title: &mut String,
    description: &mut Option<String>,
) {
    let (t, d) = et_translation(pool, et_id, lang).await;
    if let Some(t) = t {
        *title = t;
    }
    if let Some(d) = d {
        *description = Some(d);
    }
}

/// The translations of several event types in one language, by id.
pub(super) async fn et_translations_for(
    pool: &SqlitePool,
    ids: &[&String],
    lang: &str,
) -> std::collections::HashMap<String, (Option<String>, Option<String>)> {
    if ids.is_empty() {
        return Default::default();
    }
    let Ok(ids_json) = serde_json::to_string(ids) else {
        return Default::default();
    };
    let rows: Vec<(String, Option<String>, Option<String>)> = sqlx::query_as(
        "SELECT event_type_id, NULLIF(TRIM(title), ''), NULLIF(TRIM(description), '')
         FROM event_type_translations
         WHERE lang = ? AND event_type_id IN (SELECT value FROM json_each(?))",
    )
    .bind(content_lang(lang))
    .bind(&ids_json)
    .fetch_all(pool)
    .await
    .unwrap_or_default();
    rows.into_iter().map(|(id, t, d)| (id, (t, d))).collect()
}

// --- Profile bio ---

/// The bio the settings form posted for a non-default language.
pub(super) fn form_bio_for<'a>(form: &'a SettingsForm, lang: &str) -> Option<&'a str> {
    field(match lang {
        "en" => form.bio_en.as_deref(),
        "pt" => form.bio_pt.as_deref(),
        "es" => form.bio_es.as_deref(),
        "fr" => form.bio_fr.as_deref(),
        "de" => form.bio_de.as_deref(),
        "it" => form.bio_it.as_deref(),
        "nl" => form.bio_nl.as_deref(),
        _ => None,
    })
}

/// The settings form's content-language fields: the default language and the
/// active ones (the default always included), as `users.active_languages`
/// stores them. `None` when the form did not carry them.
pub(super) fn posted_content_langs(form: &SettingsForm) -> Option<(String, String)> {
    let default = form
        .default_language
        .as_deref()
        .map(str::trim)
        .filter(|s| CONTENT_LANGS.contains(s))?
        .to_string();
    let flags = [
        ("en", &form.active_lang_en),
        ("pt", &form.active_lang_pt),
        ("es", &form.active_lang_es),
        ("fr", &form.active_lang_fr),
        ("de", &form.active_lang_de),
        ("it", &form.active_lang_it),
        ("nl", &form.active_lang_nl),
    ];
    let active = flags
        .iter()
        .filter(|(code, on)| *code == default || on.as_deref() == Some("on"))
        .map(|(code, _)| *code)
        .collect::<Vec<_>>()
        .join(",");
    Some((default, active))
}

/// Upserts the bio of every non-default active language (`users.bio` holds
/// the default one); a blank or inactive language loses its row.
pub(super) async fn save_user_bio_translations(
    pool: &SqlitePool,
    user_id: &str,
    default_lang: &str,
    active: &[String],
    form: &SettingsForm,
) {
    for lang in CONTENT_LANGS {
        if lang == default_lang {
            continue;
        }
        let bio = form_bio_for(form, lang).filter(|_| active.iter().any(|l| l == lang));
        match bio {
            Some(bio) => {
                let _ = sqlx::query(
                    "INSERT INTO user_translations (user_id, lang, bio) VALUES (?, ?, ?)
                     ON CONFLICT(user_id, lang) DO UPDATE SET bio = excluded.bio",
                )
                .bind(user_id)
                .bind(lang)
                .bind(bio)
                .execute(pool)
                .await;
            }
            None => {
                let _ = sqlx::query("DELETE FROM user_translations WHERE user_id = ? AND lang = ?")
                    .bind(user_id)
                    .bind(lang)
                    .execute(pool)
                    .await;
            }
        }
    }
}

/// The settings page's language context: `language_options`
/// (`[{code, label, is_default, is_active}]`), `bio_languages` (the tabs) and
/// `form_bios` (each tab's text). `posted` carries what a rejected form
/// posted, so an error does not discard the edits.
pub(super) async fn settings_lang_context(
    pool: &SqlitePool,
    user: &crate::models::User,
    base_bio: &str,
    posted: Option<&SettingsForm>,
) -> (
    Vec<minijinja::Value>,
    Vec<minijinja::Value>,
    std::collections::HashMap<String, String>,
) {
    let (default, active) = match posted.and_then(posted_content_langs) {
        Some((default, active)) => {
            let langs = content_langs(Some(&default), Some(&active));
            (default, langs)
        }
        None => user_content_langs(user),
    };
    let language_options = CONTENT_LANGS
        .iter()
        .map(|code| {
            context! {
                code => code,
                label => language_label(code),
                is_default => *code == default,
                is_active => active.iter().any(|l| l == code),
            }
        })
        .collect();
    let rows: Vec<(String, Option<String>)> =
        sqlx::query_as("SELECT lang, bio FROM user_translations WHERE user_id = ?")
            .bind(&user.id)
            .fetch_all(pool)
            .await
            .unwrap_or_default();
    let mut bios: std::collections::HashMap<String, String> = rows
        .into_iter()
        .map(|(lang, bio)| (lang, bio.unwrap_or_default()))
        .collect();
    bios.insert(default.clone(), base_bio.to_string());
    if let Some(form) = posted {
        for code in &active[1..] {
            bios.insert(
                code.clone(),
                form_bio_for(form, code).unwrap_or("").to_string(),
            );
        }
    }
    let tabs = active
        .iter()
        .map(|code| {
            context! {
                code => code,
                label => language_label(code),
                is_default => *code == default,
            }
        })
        .collect();
    let texts = active
        .iter()
        .map(|c| (c.clone(), bios.get(c).cloned().unwrap_or_default()))
        .collect();
    (language_options, tabs, texts)
}

/// A user's bio in `lang`, else `base`.
pub(super) async fn localized_bio(
    pool: &SqlitePool,
    user_id: &str,
    lang: &str,
    base: Option<String>,
) -> Option<String> {
    let translated: Option<String> = sqlx::query_scalar(
        "SELECT NULLIF(TRIM(bio), '') FROM user_translations WHERE user_id = ? AND lang = ?",
    )
    .bind(user_id)
    .bind(content_lang(lang))
    .fetch_optional(pool)
    .await
    .ok()
    .flatten()
    .flatten();
    translated.or(base)
}

// --- Teams ---

/// The team name the team settings form posted for a non-default language.
fn form_team_name_for<'a>(form: &'a GroupSettingsForm, lang: &str) -> Option<&'a str> {
    field(match lang {
        "en" => form.name_en.as_deref(),
        "pt" => form.name_pt.as_deref(),
        "es" => form.name_es.as_deref(),
        "fr" => form.name_fr.as_deref(),
        "de" => form.name_de.as_deref(),
        "it" => form.name_it.as_deref(),
        "nl" => form.name_nl.as_deref(),
        _ => None,
    })
}

/// The team description the form posted for a non-default language.
fn form_team_desc_for<'a>(form: &'a GroupSettingsForm, lang: &str) -> Option<&'a str> {
    field(match lang {
        "en" => form.description_en.as_deref(),
        "pt" => form.description_pt.as_deref(),
        "es" => form.description_es.as_deref(),
        "fr" => form.description_fr.as_deref(),
        "de" => form.description_de.as_deref(),
        "it" => form.description_it.as_deref(),
        "nl" => form.description_nl.as_deref(),
        _ => None,
    })
}

/// Upserts a team's name and description in every non-default language of
/// the editing user (the team's base columns hold the default language).
pub(super) async fn save_team_translations(
    pool: &SqlitePool,
    team_id: &str,
    editor: &crate::models::User,
    form: &GroupSettingsForm,
) {
    let (default, active) = user_content_langs(editor);
    for lang in CONTENT_LANGS {
        if lang == default {
            continue;
        }
        let keep = active.iter().any(|l| l == lang);
        let name = form_team_name_for(form, lang).filter(|_| keep);
        let desc = form_team_desc_for(form, lang).filter(|_| keep);
        if name.is_none() && desc.is_none() {
            let _ = sqlx::query("DELETE FROM team_translations WHERE team_id = ? AND lang = ?")
                .bind(team_id)
                .bind(lang)
                .execute(pool)
                .await;
        } else {
            let _ = sqlx::query(
                "INSERT INTO team_translations (team_id, lang, name, description) VALUES (?, ?, ?, ?)
                 ON CONFLICT(team_id, lang) DO UPDATE
                 SET name = excluded.name, description = excluded.description",
            )
            .bind(team_id)
            .bind(lang)
            .bind(name)
            .bind(desc)
            .execute(pool)
            .await;
        }
    }
}

/// The team settings page's language context: the tabs (the editor's
/// languages) and the name and description of each tab.
pub(super) async fn team_lang_context(
    pool: &SqlitePool,
    team_id: &str,
    editor: &crate::models::User,
    base_name: &str,
    base_desc: Option<&str>,
) -> (
    Vec<minijinja::Value>,
    std::collections::HashMap<String, String>,
    std::collections::HashMap<String, String>,
) {
    let (default, active) = user_content_langs(editor);
    let rows: Vec<(String, Option<String>, Option<String>)> =
        sqlx::query_as("SELECT lang, name, description FROM team_translations WHERE team_id = ?")
            .bind(team_id)
            .fetch_all(pool)
            .await
            .unwrap_or_default();
    let mut names = std::collections::HashMap::new();
    let mut descs = std::collections::HashMap::new();
    for (lang, n, d) in rows {
        names.insert(lang.clone(), n.unwrap_or_default());
        descs.insert(lang, d.unwrap_or_default());
    }
    names.insert(default.clone(), base_name.to_string());
    descs.insert(default.clone(), base_desc.unwrap_or_default().to_string());
    let tabs = active
        .iter()
        .map(|code| {
            context! {
                code => code,
                label => language_label(code),
                is_default => *code == default,
            }
        })
        .collect();
    let pick = |m: &std::collections::HashMap<String, String>| {
        active
            .iter()
            .map(|c| (c.clone(), m.get(c).cloned().unwrap_or_default()))
            .collect::<std::collections::HashMap<_, _>>()
    };
    (tabs, pick(&names), pick(&descs))
}

/// A team's name in `lang`, else `base`.
pub(super) async fn localized_team_name(
    pool: &SqlitePool,
    team_id: &str,
    lang: &str,
    base: String,
) -> String {
    let translated: Option<String> = sqlx::query_scalar(
        "SELECT NULLIF(TRIM(name), '') FROM team_translations WHERE team_id = ? AND lang = ?",
    )
    .bind(team_id)
    .bind(content_lang(lang))
    .fetch_optional(pool)
    .await
    .ok()
    .flatten()
    .flatten();
    translated.unwrap_or(base)
}

/// A team's description in `lang`, else `base`.
pub(super) async fn localized_team_description(
    pool: &SqlitePool,
    team_id: &str,
    lang: &str,
    base: Option<String>,
) -> Option<String> {
    let translated: Option<String> = sqlx::query_scalar(
        "SELECT NULLIF(TRIM(description), '') FROM team_translations
         WHERE team_id = ? AND lang = ?",
    )
    .bind(team_id)
    .bind(content_lang(lang))
    .fetch_optional(pool)
    .await
    .ok()
    .flatten()
    .flatten();
    translated.or(base)
}

/// The other public teams, `[{name, slug}]` with names in `lang`, for the
/// "not about this? book with…" line of a team page.
pub(super) async fn other_public_teams(
    pool: &SqlitePool,
    team_id: &str,
    lang: &str,
) -> Vec<minijinja::Value> {
    let rows: Vec<(String, String)> = sqlx::query_as(
        "SELECT COALESCE((SELECT NULLIF(TRIM(tt.name), '') FROM team_translations tt
                          WHERE tt.team_id = t.id AND tt.lang = ?), t.name),
                t.slug
         FROM teams t
         WHERE t.visibility = 'public' AND t.id != ? AND t.slug IS NOT NULL
         ORDER BY 1 COLLATE NOCASE",
    )
    .bind(content_lang(lang))
    .bind(team_id)
    .fetch_all(pool)
    .await
    .unwrap_or_default();
    rows.into_iter()
        .map(|(name, slug)| context! { name => name, slug => slug })
        .collect()
}

/// The event type form's Agendas.pt context, spread at the end of its
/// `context!`: the language tabs and the "follow my default schedule" box.
pub(super) fn et_form_extras(tabs: LangFormContext, follow_default: bool) -> minijinja::Value {
    let (form_languages, form_titles, form_descriptions) = tabs;
    context! {
        form_languages => form_languages,
        form_titles => form_titles,
        form_descriptions => form_descriptions,
        form_follow_default_availability => follow_default,
    }
}
