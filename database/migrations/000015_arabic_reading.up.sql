-- 000006 inserted skills with explicit ids, which does not advance the id counter.
-- Move it past the existing rows so the insert below gets a free id.
SELECT setval(pg_get_serial_sequence('deacons.skills', 'id'), (SELECT MAX(id) FROM deacons.skills));

-- The skill may already have been added by hand; keep that row, deacons can reference it.
INSERT INTO deacons.skills (skill)
VALUES ('قراءة عربي')
ON CONFLICT (skill) DO NOTHING;
