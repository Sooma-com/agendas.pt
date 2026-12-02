-- Agendas.pt: the weekly rules an event type really offers. An event type
-- with `follow_default_availability` (migration
-- 20260901000001_follow_default_availability) follows its owner's live
-- default schedule (`user_availability_rules`) instead of its own rows in
-- `availability_rules`, which are left untouched so switching the option off
-- brings them back.
--
-- Every reader of the weekly rules (slot grid, troubleshoot view, landing
-- page hours, overview open hours, `calrs event-type slots`, `calrs booking
-- create`) reads this view, so none of them can disagree with the booking
-- page. Writers keep writing `availability_rules`.
CREATE VIEW IF NOT EXISTS effective_availability_rules AS
SELECT ar.event_type_id, ar.day_of_week, ar.start_time, ar.end_time
FROM availability_rules ar
JOIN event_types et ON et.id = ar.event_type_id
WHERE et.follow_default_availability = 0
UNION ALL
SELECT et.id, uar.day_of_week, uar.start_time, uar.end_time
FROM event_types et
JOIN accounts a ON a.id = et.account_id
JOIN user_availability_rules uar ON uar.user_id = a.user_id
WHERE et.follow_default_availability = 1;
