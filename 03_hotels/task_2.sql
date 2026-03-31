-- Задача 2
-- Найти клиентов, которые сделали больше двух бронирований,
-- были более чем в одном отеле и потратили больше 500 долларов
WITH booking_stats AS (
    SELECT
        c.ID_customer,
        c.name,
        COUNT(b.ID_booking) AS total_bookings,
        COUNT(DISTINCT h.ID_hotel) AS unique_hotels,
        SUM(DATEDIFF(b.check_out_date, b.check_in_date) * r.price) AS total_spent
    FROM Customer c
    JOIN Booking b ON b.ID_customer = c.ID_customer
    JOIN Room r ON r.ID_room = b.ID_room
    JOIN Hotel h ON h.ID_hotel = r.ID_hotel
    GROUP BY c.ID_customer, c.name
),
multi_hotel_clients AS (
    SELECT *
    FROM booking_stats
    WHERE total_bookings > 2
      AND unique_hotels > 1
),
big_spenders AS (
    SELECT *
    FROM booking_stats
    WHERE total_spent > 500
)
SELECT
    m.ID_customer,
    m.name,
    m.total_bookings,
    ROUND(m.total_spent, 2) AS total_spent,
    m.unique_hotels
FROM multi_hotel_clients m
JOIN big_spenders b ON b.ID_customer = m.ID_customer
ORDER BY total_spent ASC, name ASC;
