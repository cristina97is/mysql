-- Задача 5
-- Найти классы с наибольшим количеством автомобилей,
-- у которых средняя позиция больше 3.0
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
class_totals AS (
    SELECT 
        c.class AS car_class,
        COUNT(r.race) AS total_races
    FROM Cars c
    JOIN Results r ON r.car = c.name
    GROUP BY c.class
),
low_position_classes AS (
    SELECT 
        car_class,
        COUNT(*) AS low_position_count
    FROM car_stats
    WHERE average_position > 3.0
    GROUP BY car_class
)
SELECT 
    cs.car_name,
    cs.car_class,
    ROUND(cs.average_position, 4) AS average_position,
    cs.race_count,
    cl.country AS car_country,
    ct.total_races,
    lpc.low_position_count
FROM car_stats cs
JOIN low_position_classes lpc ON lpc.car_class = cs.car_class
JOIN class_totals ct ON ct.car_class = cs.car_class
JOIN Classes cl ON cl.class = cs.car_class
WHERE cs.average_position > 3.0
ORDER BY lpc.low_position_count DESC, cs.car_name ASC;
