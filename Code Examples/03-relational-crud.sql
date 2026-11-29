CREATE TABLE activities (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    seats INTEGER DEFAULT 30
);

CREATE TABLE registrations (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_name TEXT NOT NULL,
    activity_id INTEGER NOT NULL,
    FOREIGN KEY (activity_id) REFERENCES
    activities(id)
);

INSERT INTO activities (title, seats)
VALUES ('REST API Workshop', 25);

INSERT INTO registrations (student_name, activity_id) 
VALUES ('Omar Khaled', 1);

SELECT id, title, seats FROM activities WHERE seats > 0;

UPDATE activities SET seats = 24 WHERE id = 1;

DELETE FROM registrations WHERE id = 1;