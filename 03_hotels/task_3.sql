-- Задача 3
-- Определить предпочитаемый тип отеля для каждого клиента
WITH hotel_category AS (
    SELECT
        h.ID_hotel,
        h.name AS hotel_name,
        CASE
            WHEN AVG(r.price) < 175 THEN 'Дешевый'
            WHEN AVG(r.price) BETWEEN 175 AND 300 THEN 'Средний'
            ELSE 'Дорогой'
        END AS hotel_type
    FROM Hotel h
    JOIN Room r ON r.ID_hotel = h.ID_hotel
    GROUP BY h.ID_hotel, h.name
),
customer_hotels AS (
    SELECT DISTINCT
        c.ID_customer,
        c.name,
        hc.hotel_name,
        hc.hotel_type
    FROM Customer c
    JOIN Booking b ON b.ID_customer = c.ID_customer
    JOIN Room r ON r.ID_room = b.ID_room
    JOIN hotel_category hc ON hc.ID_hotel = r.ID_hotel
),
customer_pref AS (
    SELECT
        ID_customer,
        name,
        CASE
            WHEN SUM(CASE WHEN hotel_type = 'Дорогой' THEN 1 ELSE 0 END) > 0 THEN 'Дорогой'
            WHEN SUM(CASE WHEN hotel_type = 'Средний' THEN 1 ELSE 0 END) > 0 THEN 'Средний'
            ELSE 'Дешевый'
        END AS preferred_hotel_type
    FROM customer_hotels
    GROUP BY ID_customer, name
)
SELECT
    cp.ID_customer,
    cp.name,
    cp.preferred_hotel_type,
    GROUP_CONCAT(DISTINCT ch.hotel_name ORDER BY ch.hotel_name SEPARATOR ',') AS visited_hotels
FROM customer_pref cp
JOIN customer_hotels ch ON ch.ID_customer = cp.ID_customer
GROUP BY cp.ID_customer, cp.name, cp.preferred_hotel_type
ORDER BY
    CASE cp.preferred_hotel_type
        WHEN 'Дешевый' THEN 1
        WHEN 'Средний' THEN 2
        WHEN 'Дорогой' THEN 3
    END,
    cp.ID_customer;
