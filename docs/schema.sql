PRAGMA foreign_keys = ON;
BEGIN;
CREATE TABLE cars (
    id INTEGER PRIMARY KEY,
    model TEXT NOT NULL CHECK (length(trim(model)) > 0),
    odometer_km INTEGER NOT NULL CHECK (odometer_km >= 0)
);

CREATE TABLE entries (
    id INTEGER PRIMARY KEY,
    car_id INTEGER NOT NULL REFERENCES cars(id),
    event_date TEXT NOT NULL,
    kind TEXT NOT NULL CHECK (kind IN ('fuel', 'service', 'other')),
    amount_kopecks INTEGER NOT NULL CHECK (typeof(amount_kopecks) = 'integer' AND amount_kopecks >= 0),
    fuel_ml INTEGER,
    odometer_km INTEGER CHECK (odometer_km >= 0),
    note TEXT,
    CHECK ((kind = 'fuel' AND fuel_ml IS NOT NULL AND fuel_ml > 0)
        OR (kind <> 'fuel' AND fuel_ml IS NULL))
);
CREATE INDEX entries_car_date ON entries(car_id, event_date);

CREATE TABLE reminders (
    id INTEGER PRIMARY KEY,
    car_id INTEGER NOT NULL REFERENCES cars(id),
    task TEXT NOT NULL CHECK (length(trim(task)) > 0),
    due_date TEXT,
    due_km INTEGER CHECK (due_km >= 0),
    done INTEGER NOT NULL DEFAULT 0 CHECK (done IN (0, 1)),
    CHECK (due_date IS NOT NULL OR due_km IS NOT NULL)
);
COMMIT;
