-- Mini-Task — Part B: SQL Warm-Up
-- Run in sqliteonline.com, dbfiddle.uk (SQLite), or VS Code SQLite

CREATE TABLE registrations (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  student_name TEXT NOT NULL,
  event_title TEXT NOT NULL,
  status TEXT DEFAULT 'confirmed'
);

INSERT INTO registrations (student_name, event_title, status)
VALUES
  ('Sara Ahmed', 'Web Track Lab', 'confirmed'),
  ('Omar Khaled', 'FCAI Hackathon', 'confirmed');

SELECT id, student_name, event_title
FROM registrations
WHERE status = 'confirmed';
