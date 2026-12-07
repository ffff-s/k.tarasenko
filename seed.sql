INSERT INTO owners (full_name, phone) VALUES
('Anna Smirnova', '+79001110001'),
('Petr Ivanov', '+79001110002'),
('Elena Volkova', '+79001110003'),
('Dmitry Sokolov', '+79001110004'),
('Olga Morozova', '+79001110005'),
('Sergey Lebedev', '+79001110006'),
('Maria Kozlova', '+79001110007'),
('Alexey Novikov', '+79001110008'),
('Irina Fedorova', '+79001110009');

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

INSERT INTO vets (full_name, phone) VALUES
('Dr. Ivan Orlov', '+79002220001'),
('Dr. Sofia Pavlova', '+79002220002'),
('Dr. Mikhail Romanov', '+79002220003'),
('Dr. Ekaterina Belova', '+79002220004'),
('Dr. Anton Vlasov', '+79002220005'),
('Dr. Natalia Kiseleva', '+79002220006'),
('Dr. Denis Makarov', '+79002220007'),
('Dr. Polina Zakharova', '+79002220008'),
('Dr. Artem Grigoriev', '+79002220009');

INSERT INTO vaccines (title, price) VALUES
('Rabisin', 1200.00),
('Nobivac DHPPi', 1800.00),
('Purevax RCP', 2100.00),
('Rabdomun', 950.00),
('Eurican LR', 2500.00),
('Felocell CVR', 1500.00),
('Leptorabisin', 1100.00),
('Biocan R', 800.00),
('Versiguard Rabies', 0.00);

INSERT INTO vaccinations (pet_id, vaccine_id, vet_id, vaccinated_date) VALUES
(1, 3, 1, '2026-01-15'),
(1, 1, 1, '2026-02-10'),
(2, 3, 2, '2026-01-20'),
(3, 2, 1, '2026-02-01'),
(3, 5, 3, '2026-02-15'),
(4, 2, 2, '2026-03-05'),
(5, 6, 4, '2026-03-12'),
(6, 4, 3, '2026-03-18'),
(8, 3, 1, '2026-04-02'),
(9, 6, 5, '2026-04-10'),
(10, 2, 4, '2026-04-22'),
(12, 5, 2, '2026-05-01'),
(13, 2, 1, '2026-05-14'),
(15, 3, 6, '2026-05-20'),
(3, 1, 2, '2026-06-01');