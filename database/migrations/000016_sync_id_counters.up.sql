-- 000007 (events) and 000008 (liturgies) also inserted explicit ids without advancing the id counters.
-- Without this, the next insert that relies on a generated id fails with a duplicate key error.
SELECT setval(pg_get_serial_sequence('deacons.events', 'id'), (SELECT MAX(id) FROM deacons.events));
SELECT setval(pg_get_serial_sequence('deacons.liturgies', 'id'), (SELECT MAX(id) FROM deacons.liturgies));
