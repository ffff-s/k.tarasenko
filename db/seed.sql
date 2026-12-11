-- 4.1 Владельцы 
INSERT INTO owners (full_name, phone, email, address) VALUES
('Anna Smirnova', '+79001110001', 'anna@mail.ru', 'ул. Ленина, д. 1'),
('Petr Ivanov', '+79001110002', 'petr@mail.ru', 'ул. Мира, д. 2'),
('Elena Volkova', '+79001110003', 'elena@mail.ru', 'ул. Пушкина, д. 3'),
('Dmitry Sokolov', '+79001110004', 'dmitry@mail.ru', 'ул. Гоголя, д. 4'),
('Olga Morozova', '+79001110005', 'olga@mail.ru', 'ул. Чехова, д. 5'),
('Sergey Lebedev', '+79001110006', 'sergey@mail.ru', 'ул. Толстого, д. 6'),
('Maria Kozlova', '+79001110007', 'maria@mail.ru', 'ул. Некрасова, д. 7'),
('Alexey Novikov', '+79001110008', 'alexey@mail.ru', 'ул. Есенина, д. 8'),
('Irina Fedorova', '+79001110009', 'irina@mail.ru', 'ул. Блока, д. 9'),
('Viktor Petrov', '+79001110010', 'viktor@mail.ru', 'ул. Маяковского, д. 10');

-- 4.2 Врачи 
INSERT INTO vets (full_name, phone, specialization, experience_years) VALUES
('Dr. Ivan Orlov', '+79002220001', 'Терапевт', 10),
('Dr. Sofia Pavlova', '+79002220002', 'Хирург', 5),
('Dr. Mikhail Romanov', '+79002220003', 'Дерматолог', 8),
('Dr. Ekaterina Belova', '+79002220004', 'Офтальмолог', 12),
('Dr. Anton Vlasov', '+79002220005', 'Стоматолог', 3),
('Dr. Natalia Kiseleva', '+79002220006', 'Терапевт', 15),
('Dr. Denis Makarov', '+79002220007', 'Хирург', 7),
('Dr. Polina Zakharova', '+79002220008', 'Педиатр', 4),
('Dr. Artem Grigoriev', '+79002220009', 'Онколог', 9),
('Dr. Oleg Sokolov', '+79002220010', 'Травматолог', 11);

-- 4.3 Вакцины 
INSERT INTO vaccines (title, price, manufacturer) VALUES
('Rabisin', 1200.00, 'Boehringer'),
('Nobivac DHPPi', 1800.00, 'MSD'),
('Purevax RCP', 2100.00, 'Boehringer'),
('Rabdomun', 950.00, 'Zoetis'),
('Eurican LR', 2500.00, 'Boehringer'),
('Felocell CVR', 1500.00, 'Zoetis'),
('Leptorabisin', 1100.00, 'Boehringer'),
('Biocan R', 800.00, 'Bioveta'),
('Versiguard Rabies', 0.00, 'Zoetis'),
('Nobivac Rabies', 1300.00, 'MSD');

-- 4.4 Питомцы 
INSERT INTO pets (owner_id, name, species, breed, gender) VALUES
(1, 'Barsik', 'cat', 'British Shorthair', 'M'),
(1, 'Murka', 'cat', NULL, 'F'),
(2, 'Rex', 'dog', 'German Shepherd', 'M'),
(2, 'Chappi', 'dog', 'Labrador', 'M'),
(3, 'Snezhok', 'cat', 'Sphynx', 'F'),
(3, 'Pushok', 'rabbit', 'Dwarf', 'M'),
(4, 'Buddy', 'dog', NULL, 'M'),
(4, 'Lola', 'cat', 'Maine Coon', 'F'),
(5, 'Simba', 'cat', 'Bengal', 'M'),
(5, 'Max', 'dog', 'Beagle', 'M'),
(6, 'Kiki', 'cat', NULL, 'F'),
(7, 'Rocky', 'dog', 'Boxer', 'M'),
(7, 'Bella', 'dog', 'Poodle', 'F'),
(8, 'Tuzik', 'dog', NULL, 'M'),
(9, 'Misha', 'cat', 'Scottish Fold', 'M');

-- 4.5 Визиты (15 штук). 
INSERT INTO visits (pet_id, vet_id, visit_period, notes) VALUES
(1, 1, '[2026-01-15 10:00:00+03, 2026-01-15 10:30:00+03)', 'Плановая вакцинация'),
(1, 1, '[2026-02-10 11:00:00+03, 2026-02-10 11:20:00+03)', 'Ревакцинация'),
(2, 2, '[2026-01-20 14:00:00+03, 2026-01-20 14:45:00+03)', 'Плановая вакцинация'),
(3, 1, '[2026-02-01 09:00:00+03, 2026-02-01 09:30:00+03)', 'Вакцинация от чумы'),
(3, 3, '[2026-02-15 16:00:00+03, 2026-02-15 17:00:00+03)', 'Комплексная прививка'),
(4, 2, '[2026-03-05 10:15:00+03, 2026-03-05 10:45:00+03)', 'Плановая вакцинация'),
(5, 4, '[2026-03-12 12:00:00+03, 2026-03-12 12:30:00+03)', 'Осмотр и прививка'),
(6, 3, '[2026-03-18 15:00:00+03, 2026-03-18 15:40:00+03)', 'Вакцинация кролика'),
(8, 1, '[2026-04-02 09:30:00+03, 2026-04-02 10:00:00+03)', 'Плановая вакцинация'),
(9, 5, '[2026-04-10 13:00:00+03, 2026-04-10 13:20:00+03)', 'Вакцинация котенка'),
(10, 4, '[2026-04-22 11:00:00+03, 2026-04-22 11:45:00+03)', 'Ревакцинация'),
(12, 2, '[2026-05-01 10:00:00+03, 2026-05-01 10:30:00+03)', 'Вакцинация от бешенства'),
(13, 1, '[2026-05-14 14:00:00+03, 2026-05-14 14:20:00+03)', 'Плановая вакцинация'),
(15, 6, '[2026-05-20 16:30:00+03, 2026-05-20 17:15:00+03)', 'Комплексная прививка'),
(3, 2, '[2026-06-01 09:00:00+03, 2026-06-01 09:30:00+03)', 'Ревакцинация');

-- 4.6 Записи о прививках
INSERT INTO vaccination_records (visit_id, vaccine_id) VALUES
(1, 3), (2, 1), (3, 3), (4, 2), (5, 5),
(6, 2), (7, 6), (8, 4), (9, 3), (10, 6),
(11, 2), (12, 5), (13, 2), (14, 3), (15, 1);
