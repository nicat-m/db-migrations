-- V2: incremental change — customers can review movies.
-- One review per (customer, movie) pair enforced by the UNIQUE constraint.

CREATE TABLE reviews (
    review_id   SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    movie_id    INT NOT NULL REFERENCES movies(movie_id),
    rating      INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment     VARCHAR(500),
    created_at  TIMESTAMP NOT NULL DEFAULT now(),
    UNIQUE (customer_id, movie_id)
);

CREATE INDEX idx_reviews_movie ON reviews(movie_id);
