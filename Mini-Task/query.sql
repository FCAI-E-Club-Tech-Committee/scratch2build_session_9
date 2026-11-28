-- TODO 1: Create the `registrations` table
CREATE TABLE registrations (
  id           INTEGER PRIMARY KEY AUTOINCREMENT,
  student_name TEXT NOT NULL,
  event_title  TEXT NOT NULL,
  status       TEXT DEFAULT 'confirmed'
);

-- TODO 2: Insert 2 sample registrations into `registrations`
INSERT INTO registrations (student_name, event_title)
VALUES
  ('Youssef', 'Web'),
  ('Ali', 'Machine Learning');

-- TODO 3: Select id, student_name, and event_title where status is 'confirmed'
SELECT id, student_name, event_title
FROM registrations
WHERE status = 'confirmed';