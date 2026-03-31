-- Задача 4
-- Найти автомобили, чья средняя позиция лучше средней позиции по их классу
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
class_avg AS (
    SELECT 
        car_class,
        AVG(average_position) AS class_average_position,
        COUNT(*) AS car_count
    FROM car_stats
    GROUP BY car_class
)
SELECT 
    cs.car_name,
    cs.car_class,
    ROUND(cs.average_position, 4) AS average_position,
    cs.race_count,
    cl.country AS car_country
FROM car_stats cs
JOIN class_avg ca ON ca.car_class = cs.car_class
JOIN Classes cl ON cl.class = cs.car_class
WHERE ca.car_count >= 2
  AND cs.average_position < ca.class_average_position
ORDER BY cs.car_class ASC, cs.average_position ASC;
