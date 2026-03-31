-- Задача 1
-- Вывести производителя и модель спортивных мотоциклов
-- с мощностью больше 150 л.с. и ценой меньше 20000
SELECT v.maker, m.model
FROM Motorcycle m
JOIN Vehicle v ON v.model = m.model
WHERE m.horsepower > 150
  AND m.price < 20000
  AND m.type = 'Sport'
ORDER BY m.horsepower DESC;
