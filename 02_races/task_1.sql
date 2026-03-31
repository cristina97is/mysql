-- Задача 1
-- Для каждого класса найти автомобиль с наименьшей средней позицией в гонках
WITH car_stats AS (
    SELECT 
        c.name AS car_name,
        c.class AS car_class,
        AVG(r.position * 1.0) AS average_position,
        COUNT(*) AS race_count
    FROM Cars c
    JOIN Results r ON r.car = c.name
    GROUP BY c.name, c.class
),
ranked AS (
    SELECT *,
           RANK() OVER (PARTITION BY car_class ORDER BY average_position ASC) AS rnk
    FROM car_stats
)
SELECT 
    car_name,
    car_class,
    ROUND(average_position, 4) AS average_position,
    race_count
FROM ranked
WHERE rnk = 1
ORDER BY average_position ASC, car_name ASC;
