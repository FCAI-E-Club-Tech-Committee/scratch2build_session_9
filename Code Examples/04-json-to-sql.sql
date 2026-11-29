-- {
--     "id": 101,
--     "title": "FCAI Hackathon",
--     "category": "Competition",
--     "maxSeats": 50,
--     "isOpen": true
-- }

CREATE TABLE activities (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    category TEXT NOT NULL,
    max_seats INTEGER NOT NULL DEFAULT 50,
    is_open BOOLEAN NOT NULL DEFAULT 1
);