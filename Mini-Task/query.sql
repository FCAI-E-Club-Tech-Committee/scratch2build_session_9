-- Mini-Task — Part B: SQL Warm-Up
-- Run in sqliteonline.com, dbfiddle.uk (SQLite), or VS Code SQLite

-- TODO 1: Create the `registrations` table with columns:
--   id           -> INTEGER PRIMARY KEY AUTOINCREMENT
--   student_name -> TEXT NOT NULL
--   event_title  -> TEXT NOT NULL
--   status       -> TEXT DEFAULT 'confirmed'
CREATE TABLE registrations (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  student_name TEXT NOT NULL,
  event_title TEXT NOT NULL,
  status TEXT DEFAULT 'confirmed'
);


-- TODO 2: Insert 2 sample registrations into `registrations`

INSERT INTO registrations (student_name, event_title)
VALUES ('Sohila Ahmed ', 'Web Development ');

INSERT INTO registrations (student_name, event_title, status)
VALUES ('Sara ', 'Git&Github', 'in_progress');

-- TODO 3: Select id, student_name, and event_title where status is 'confirmed'
SELECT id, student_name, event_title
FROM registrations
WHERE status = 'confirmed';