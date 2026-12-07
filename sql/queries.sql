
-- 4.1. ПРОСТЫЕ ЗАПРОСЫ


-- Запрос 1. Найти всех питомцев, кличка которых начинается на «Ba».
SELECT pet_id, name, species, breed
FROM pets
WHERE name LIKE 'Ba%';

-- Запрос 2. Вывести вакцины с ценой от 1000 до 2500 включительно.
SELECT vaccine_id, title, price
FROM vaccines
WHERE price BETWEEN 1000 AND 2500
ORDER BY price;

-- Запрос 3. Получить список видов животных (species) без повторений, отсортированный по алфавиту.
SELECT DISTINCT species
FROM pets
ORDER BY species;

-- Запрос 4. Вывести 3 самые дорогие вакцины.
SELECT title, price
FROM vaccines
ORDER BY price DESC
LIMIT 3;

-- 4.2. СРЕДНИЕ ЗАПРОСЫ 


-- Запрос 5. Вывести кличку питомца, вид, породу и ФИО владельца для кошек (cat), отсортировав по кличке.
SELECT p.name AS pet_name, p.species, p.breed, o.full_name AS owner_name
FROM pets p
JOIN owners o ON p.owner_id = o.owner_id
WHERE p.species = 'cat'
ORDER BY p.name;

EXPLAIN
SELECT p.name AS pet_name, p.species, p.breed, o.full_name AS owner_name
FROM pets p
JOIN owners o ON p.owner_id = o.owner_id
WHERE p.species = 'cat'
ORDER BY p.name;


-- Запрос 6. Посчитать, сколько прививок сделал каждый врач, и отсортировать по убыванию количества.
SELECT v.full_name AS vet_name, COUNT(vc.vaccination_id) AS vaccinations_count
FROM vets v
JOIN vaccinations vc ON v.vet_id = vc.vet_id
GROUP BY v.vet_id, v.full_name
ORDER BY vaccinations_count DESC, v.full_name;

EXPLAIN
SELECT v.full_name AS vet_name, COUNT(vc.vaccination_id) AS vaccinations_count
FROM vets v
JOIN vaccinations vc ON v.vet_id = vc.vet_id
GROUP BY v.vet_id, v.full_name
ORDER BY vaccinations_count DESC, v.full_name;


-- Запрос 7. Вывести список всех проведённых прививок с указанием питомца, вакцины и врача.
SELECT vc.vaccinated_date,
       p.name AS pet_name,
       va.title AS vaccine_title,
       v.full_name AS vet_name
FROM vaccinations vc
JOIN pets p ON vc.pet_id = p.pet_id
JOIN vaccines va ON vc.vaccine_id = va.vaccine_id
JOIN vets v ON vc.vet_id = v.vet_id
ORDER BY vc.vaccinated_date;


-- 4.3. СЛОЖНЫЕ ЗАПРОСЫ 


-- Запрос 8. Посчитать количество питомцев, у которых ещё нет ни одной записи о прививке.
SELECT COUNT(p.pet_id) AS pets_without_vaccinations
FROM pets p
LEFT JOIN vaccinations vc ON p.pet_id = vc.pet_id
WHERE vc.vaccination_id IS NULL;

EXPLAIN
SELECT COUNT(p.pet_id) AS pets_without_vaccinations
FROM pets p
LEFT JOIN vaccinations vc ON p.pet_id = vc.pet_id
WHERE vc.vaccination_id IS NULL;


-- Запрос 9. Вывести названия и цены вакцин, стоимость которых выше средней цены всех вакцин.
SELECT title, price
FROM vaccines
WHERE price > (SELECT AVG(price) FROM vaccines)
ORDER BY price DESC;

-- Запрос 10. Вывести названия вакцин, которые применялись более 2 раз, и количество их применений.
SELECT va.title, COUNT(vc.vaccination_id) AS usage_count
FROM vaccines va
JOIN vaccinations vc ON va.vaccine_id = vc.vaccine_id
GROUP BY va.vaccine_id, va.title
HAVING COUNT(vc.vaccination_id) > 2
ORDER BY usage_count DESC, va.title;

EXPLAIN
SELECT va.title, COUNT(vc.vaccination_id) AS usage_count
FROM vaccines va
JOIN vaccinations vc ON va.vaccine_id = vc.vaccine_id
GROUP BY va.vaccine_id, va.title
HAVING COUNT(vc.vaccination_id) > 2
ORDER BY usage_count DESC, va.title;