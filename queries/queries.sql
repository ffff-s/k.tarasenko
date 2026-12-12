
-- Запрос 1. Найти всех питомцев, кличка которых начинается на «Ba».
-- Применение: Позволяет быстро найти карточку животного по началу клички, когда точное имя или ID неизвестны.
SELECT pet_id, name, species, breed
FROM pet
WHERE name LIKE 'Ba%'
ORDER BY name, pet_id;

-- Запрос 2. Вывести вакцины с ценой от 1000 до 2500 включительно.
-- Применение: Помогает подобрать вакцину под заданный бюджет владельца в указанном ценовом диапазоне.
SELECT vaccine_id, title, price
FROM vaccine
WHERE price BETWEEN 1000 AND 2500
ORDER BY price, title;

-- Запрос 3. Получить список видов животных (species) без повторений, отсортированный по алфавиту.
-- Применение: Нужен для формирования списка видов животных в интерфейсе и справочниках без дублей.
SELECT DISTINCT species
FROM pet
ORDER BY species;

-- Запрос 4. Вывести 3 самые дорогие вакцины.
-- Применение: Позволяет выделить самые дорогие препараты в прайсе клиники.
SELECT title, price
FROM vaccine
ORDER BY price DESC, title
LIMIT 3;


-- Запрос 5. Вывести кличку питомца, вид, породу и ФИО владельца для кошек, отсортировав по кличке и идентификатору.
-- Применение: Нужен администратору или врачу, чтобы быстро получить список кошек и сразу увидеть данные их владельцев.
SELECT p.name AS pet_name,
       p.species,
       p.breed,
       o.full_name AS owner_name
FROM pet p
JOIN owner o ON p.owner_id = o.owner_id
WHERE p.species = 'cat'
ORDER BY p.name, p.pet_id;

-- Запрос 6. Посчитать количество питомцев у каждого владельца (включая владельцев без питомцев) и отсортировать по убыванию.
-- Применение: Позволяет проанализировать клиентскую базу: увидеть постоянных клиентов с несколькими животными и владельцев, у которых пока не зарегистрировано ни одного питомца.
SELECT o.full_name AS owner_name,
       COUNT(p.pet_id) AS pets_count
FROM owner o
LEFT JOIN pet p ON o.owner_id = p.owner_id
GROUP BY o.owner_id, o.full_name
ORDER BY pets_count DESC, o.full_name;

-- Запрос 7. Посчитать количество вакцин и их среднюю стоимость по каждому производителю, оставив только тех производителей, у которых в прайсе больше одной вакцины.
-- Применение: Помогает руководителю и закупщику клиники проанализировать ассортимент препаратов по производителям и оценить среднюю закупочную стоимость позиций у основных поставщиков.
SELECT manufacturer,
       COUNT(vaccine_id) AS vaccines_count,
       ROUND(AVG(price), 2) AS avg_price
FROM vaccine
WHERE manufacturer IS NOT NULL
GROUP BY manufacturer
HAVING COUNT(vaccine_id) > 1
ORDER BY vaccines_count DESC, manufacturer;


-- Запрос 8. Посчитать количество питомцев, у которых ещё нет ни одной записи о прививке.
-- Применение: Показывает, сколько животных в базе ещё не вакцинированы и требуют плановой прививки.
SELECT COUNT(DISTINCT p.pet_id) AS pets_without_vaccinations
FROM pet p
LEFT JOIN visit vis ON p.pet_id = vis.pet_id
LEFT JOIN vaccination_record vr ON vis.visit_id = vr.visit_id
WHERE vr.record_id IS NULL;

-- Запрос 9. Вывести названия и цены вакцин, стоимость которых выше средней цены всех вакцин, а также указать общую среднюю цену и отклонение от неё.
-- Применение: Помогает выявить препараты выше среднего ценового сегмента клиники для анализа прайса.
WITH vaccine_prices AS (
    SELECT title,
           price,
           ROUND(AVG(price) OVER (), 2) AS avg_price
    FROM vaccine
)
SELECT title,
       price,
       avg_price,
       price - avg_price AS diff_from_avg
FROM vaccine_prices
WHERE price > avg_price
ORDER BY price DESC, title;

-- Запрос 10. Составить рейтинг вакцин по количеству применений среди препаратов, которые использовались более 2 раз (при равном количестве применений вакцины делят одно место).
-- Применение: Выявляет наиболее востребованные вакцины с присвоением места в рейтинге для контроля закупок и популярности препаратов.
WITH usage_stats AS (
    SELECT va.title,
           COUNT(vr.record_id) AS usage_count
    FROM vaccine va
    JOIN vaccination_record vr ON va.vaccine_id = vr.vaccine_id
    GROUP BY va.vaccine_id, va.title
    HAVING COUNT(vr.record_id) > 2
)
SELECT title,
       usage_count,
       RANK() OVER (ORDER BY usage_count DESC) AS place
FROM usage_stats
ORDER BY place, title;
