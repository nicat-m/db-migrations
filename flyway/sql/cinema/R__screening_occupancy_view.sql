-- Repeatable migration (R__): occupancy per screening, derived from bookings.
-- Re-applied by Flyway whenever this file's checksum changes.
-- Cancelled bookings are excluded so they don't count against occupancy.

CREATE OR REPLACE VIEW screening_occupancy AS
SELECT s.screening_id,
       m.title,
       a.name AS auditorium,
       s.starts_at,
       a.capacity,
       COUNT(bs.seat_id) AS seats_booked,
       ROUND(100.0 * COUNT(bs.seat_id) / a.capacity, 1) AS occupancy_pct
FROM screenings s
JOIN movies      m  ON m.movie_id      = s.movie_id
JOIN auditoriums a  ON a.auditorium_id = s.auditorium_id
LEFT JOIN bookings      b  ON b.screening_id = s.screening_id
                          AND b.status <> 'cancelled'
LEFT JOIN booking_seats bs ON bs.booking_id  = b.booking_id
GROUP BY s.screening_id, m.title, a.name, s.starts_at, a.capacity
ORDER BY s.screening_id;
