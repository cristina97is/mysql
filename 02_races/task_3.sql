-- Задача 3
-- Найти классы с минимальной средней позицией и вывести автомобили из этих классов
WITH class_stats AS (
    SELECT 
        c.class AS car_class,
        AVG(r.position * 1.0) AS class_avg_position,
        COUNT(*) AS total_races
    FROM Cars c
    JOIN Results r ON r.car = c.name
    GROUP BY c.class
),
best_classes AS (
    SELECT car_class, class_avg_position, total_races
    FROM class_stats
    WHERE class_avg_position = (SELECT MIN(class_avg_position) FROM class_stats)
),
car_stats AS (
    SELECT 
        c.name AS car_name,
        c.class AS car_class,
        AVG(r.position * 1.0) AS average_position,
        COUNT(*) AS race_count,
        cl.country AS car_country
    FROM Cars c
    JOIN Results r ON r.car = c.name
    JOIN Classes cl ON cl.class = c.class
    GROUP BY c.name, c.class, cl.country
)
SELECT 
    cs.car_name,
    cs.car_class,
    ROUND(cs.average_position, 4) AS average_position,
    cs.race_count,
    cs.car_country,
    bc.total_races
FROM car_stats cs
JOIN best_classes bc ON bc.car_class = cs.car_class
ORDER BY cs.car_name ASC;
