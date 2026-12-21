-- Query 1
SELECT
    bookings.id AS booking_id,
    users.name AS attendee_name,
    event_id,
    events.title AS event_title,
    tickets_booked,
    total_price,
    status
FROM
    bookings
    INNER JOIN users ON bookings.attendee_id = users.id
    INNER JOIN events ON bookings.event_id = events.id
ORDER BY
    bookings.id ASC;

-- Query 2
SELECT
    events.id AS event_id,
    title,
    category
FROM
    events
WHERE
    NOT EXISTS (
        SELECT
            *
        FROM
            bookings
        WHERE
            bookings.event_id = events.id
    )
ORDER BY
    events.id ASC;

-- Query 3
SELECT
    events.id AS event_id,
    title,
    available_seats,
    price
FROM
    events
WHERE
    category = 'tech'
    AND available_seats > 0
    AND date >= '2027-02-01 09:00:00+06'
ORDER BY
    date ASC,
    id ASC;

-- Query 4
SELECT
    events.id AS event_id,
    title,
    count(bookings.id) AS confirmed_booking,
    sum(bookings.tickets_booked) AS tickets_sold,
    sum(bookings.total_price) AS revenue
FROM
    events
    JOIN bookings ON bookings.event_id = events.id
WHERE
    bookings.status = 'confirmed'
GROUP BY
    events.id,
    title
HAVING
    count(bookings.id) > 2
ORDER BY
    revenue DESC,
    events.id ASC;