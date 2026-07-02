-- V3: seed sample data.

INSERT INTO genres (name) VALUES
    ('Action'),
    ('Sci-Fi'),
    ('Drama'),
    ('Comedy');

INSERT INTO movies (title, duration_min, rating, release_year) VALUES
    ('Interstellar Dawn',  148, 'PG-13', 2024),
    ('The Last Algorithm', 132, 'R',     2025),
    ('Laugh Track',         98, 'PG',    2023);

INSERT INTO movie_genres (movie_id, genre_id) VALUES
    (1, 1),   -- Interstellar Dawn  -> Action
    (1, 2),   -- Interstellar Dawn  -> Sci-Fi
    (2, 2),   -- The Last Algorithm -> Sci-Fi
    (2, 3),   -- The Last Algorithm -> Drama
    (3, 4);   -- Laugh Track        -> Comedy

INSERT INTO auditoriums (name, capacity) VALUES
    ('Hall A', 4),
    ('Hall B', 6);

INSERT INTO seats (auditorium_id, row_label, seat_number) VALUES
    (1, 'A', 1), (1, 'A', 2), (1, 'A', 3), (1, 'A', 4),                       -- Hall A -> seat_id 1..4
    (2, 'A', 1), (2, 'A', 2), (2, 'A', 3), (2, 'B', 1), (2, 'B', 2), (2, 'B', 3); -- Hall B -> seat_id 5..10

INSERT INTO screenings (movie_id, auditorium_id, starts_at, base_price) VALUES
    (1, 1, '2026-07-05 19:00', 12.00),
    (2, 2, '2026-07-05 21:30', 14.00),
    (3, 1, '2026-07-06 17:00', 10.00);

INSERT INTO customers (first_name, last_name, email) VALUES
    ('Nicat', 'Mansimov',  'nicat.mansimov@example.com'),
    ('Abbas', 'Rzazade', 'abbas.rzazade@example.com');

INSERT INTO bookings (customer_id, screening_id, booked_at, status) VALUES
    (1, 1, '2026-07-01 10:00', 'paid'),
    (2, 1, '2026-07-01 12:30', 'reserved'),
    (2, 2, '2026-07-02 09:15', 'paid');

INSERT INTO booking_seats (booking_id, seat_id, price) VALUES
    (1, 1, 12.00),   -- booking 1: Hall A seats A1, A2
    (1, 2, 12.00),
    (2, 3, 12.00),   -- booking 2: Hall A seat A3
    (3, 5, 14.00),   -- booking 3: Hall B seats A1, A2
    (3, 6, 14.00);

INSERT INTO reviews (customer_id, movie_id, rating, comment) VALUES
    (1, 1, 5, 'Mind-bending visuals.'),
    (2, 2, 4, 'Tense and clever.');
