-- V1: core cinema-booking tables (3NF).

-- Lookup table so a genre name is stored once and referenced everywhere.
CREATE TABLE genres (
    genre_id SERIAL PRIMARY KEY,
    name     VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE movies (
    movie_id     SERIAL PRIMARY KEY,
    title        VARCHAR(150) NOT NULL,
    duration_min INT NOT NULL CHECK (duration_min > 0),
    rating       VARCHAR(10) NOT NULL
                 CHECK (rating IN ('G', 'PG', 'PG-13', 'R', 'NC-17')),
    release_year INT NOT NULL CHECK (release_year >= 1888)
);

-- Junction resolving the many-to-many between movies and genres.
CREATE TABLE movie_genres (
    movie_id INT NOT NULL REFERENCES movies(movie_id),
    genre_id INT NOT NULL REFERENCES genres(genre_id),
    PRIMARY KEY (movie_id, genre_id)
);

CREATE TABLE auditoriums (
    auditorium_id SERIAL PRIMARY KEY,
    name          VARCHAR(50) NOT NULL UNIQUE,
    capacity      INT NOT NULL CHECK (capacity > 0)
);

-- Every seat belongs to exactly one auditorium; the row/number pair is unique per hall.
CREATE TABLE seats (
    seat_id       SERIAL PRIMARY KEY,
    auditorium_id INT NOT NULL REFERENCES auditoriums(auditorium_id),
    row_label     VARCHAR(5) NOT NULL,
    seat_number   INT NOT NULL CHECK (seat_number > 0),
    UNIQUE (auditorium_id, row_label, seat_number)
);

-- A screening is a specific movie shown in a specific auditorium at a given time.
CREATE TABLE screenings (
    screening_id  SERIAL PRIMARY KEY,
    movie_id      INT NOT NULL REFERENCES movies(movie_id),
    auditorium_id INT NOT NULL REFERENCES auditoriums(auditorium_id),
    starts_at     TIMESTAMP NOT NULL,
    base_price    NUMERIC(10, 2) NOT NULL CHECK (base_price >= 0)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name  VARCHAR(50) NOT NULL,
    last_name   VARCHAR(50) NOT NULL,
    email       VARCHAR(120) NOT NULL UNIQUE
);

CREATE TABLE bookings (
    booking_id   SERIAL PRIMARY KEY,
    customer_id  INT NOT NULL REFERENCES customers(customer_id),
    screening_id INT NOT NULL REFERENCES screenings(screening_id),
    booked_at    TIMESTAMP NOT NULL DEFAULT now(),
    status       VARCHAR(20) NOT NULL DEFAULT 'reserved'
                 CHECK (status IN ('reserved', 'paid', 'cancelled'))
);

-- Junction resolving the many-to-many between bookings and seats.
-- price is captured at booking time (it may differ from the screening's base_price).
CREATE TABLE booking_seats (
    booking_id INT NOT NULL REFERENCES bookings(booking_id),
    seat_id    INT NOT NULL REFERENCES seats(seat_id),
    price      NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    PRIMARY KEY (booking_id, seat_id)
);

CREATE INDEX idx_seats_auditorium ON seats(auditorium_id);
CREATE INDEX idx_screenings_movie ON screenings(movie_id);
CREATE INDEX idx_screenings_auditorium ON screenings(auditorium_id);
CREATE INDEX idx_bookings_customer ON bookings(customer_id);
CREATE INDEX idx_bookings_screening ON bookings(screening_id);
