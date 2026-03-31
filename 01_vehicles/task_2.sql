-- Задача 2
-- Объединить подходящие автомобили, мотоциклы и велосипеды в один результат
-- и отсортировать по мощности по убыванию,
-- при этом строки с NULL в horsepower должны идти в конце

SELECT *
FROM (
    SELECT
        v.maker,
        c.model,
        c.horsepower,
        c.engine_capacity,
        'Car' AS vehicle_type
    FROM Car c
    JOIN Vehicle v ON v.model = c.model
    WHERE c.horsepower > 150
      AND c.engine_capacity < 3
      AND c.price < 35000

    UNION ALL

    SELECT
        v.maker,
        m.model,
        m.horsepower,
        m.engine_capacity,
        'Motorcycle' AS vehicle_type
    FROM Motorcycle m
    JOIN Vehicle v ON v.model = m.model
    WHERE m.horsepower > 150
      AND m.engine_capacity < 1.5
      AND m.price < 20000

    UNION ALL

    SELECT
        v.maker,
        b.model,
        NULL AS horsepower,
        NULL AS engine_capacity,
        'Bicycle' AS vehicle_type
    FROM Bicycle b
    JOIN Vehicle v ON v.model = b.model
    WHERE b.gear_count > 18
      AND b.price < 4000
) AS combined_result
ORDER BY horsepower IS NULL, horsepower DESC;