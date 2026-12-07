DROP DATABASE IF EXISTS "k.tarasenko";
CREATE DATABASE "k.tarasenko" ENCODING 'UTF8' TEMPLATE template0;
\connect "k.tarasenko"

CREATE TABLE owners (
    owner_id SERIAL PRIMARY KEY,
    full_name TEXT NOT NULL,
    phone TEXT NOT NULL UNIQUE
);

CREATE TABLE pets (
    pet_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES owners(owner_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    name TEXT NOT NULL,
    species TEXT NOT NULL,
    breed TEXT,
    gender TEXT NOT NULL CHECK (gender IN ('M', 'F'))
);

CREATE TABLE vets (
    vet_id SERIAL PRIMARY KEY,
    full_name TEXT NOT NULL,
    phone TEXT NOT NULL UNIQUE
);

CREATE TABLE vaccines (
    vaccine_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL UNIQUE,
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0)
);

CREATE TABLE vaccinations (
    vaccination_id SERIAL PRIMARY KEY,
    pet_id INTEGER NOT NULL REFERENCES pets(pet_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    vaccine_id INTEGER NOT NULL REFERENCES vaccines(vaccine_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    vet_id INTEGER NOT NULL REFERENCES vets(vet_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    vaccinated_date DATE NOT NULL,
    CONSTRAINT uq_pet_vaccine_date UNIQUE (pet_id, vaccine_id, vaccinated_date)
);

CREATE INDEX idx_pets_owner_id ON pets(owner_id);
CREATE INDEX idx_vaccinations_pet_id ON vaccinations(pet_id);
CREATE INDEX idx_vaccinations_vaccine_id ON vaccinations(vaccine_id);
CREATE INDEX idx_vaccinations_vet_id ON vaccinations(vet_id);

CREATE VIEW v_pet_vaccinations AS
SELECT p.name AS pet_name,
       p.species,
       p.gender,
       o.full_name AS owner_name,
       va.title AS vaccine_title,
       v.full_name AS vet_name,
       vc.vaccinated_date
FROM vaccinations vc
JOIN pets p ON vc.pet_id = p.pet_id
JOIN owners o ON p.owner_id = o.owner_id
JOIN vaccines va ON vc.vaccine_id = va.vaccine_id
JOIN vets v ON vc.vet_id = v.vet_id;