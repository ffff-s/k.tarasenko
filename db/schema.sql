-- 0. Расширение для EXCLUDE 
CREATE EXTENSION IF NOT EXISTS btree_gist;

-- 1. Таблицы

-- Владельцы 
CREATE TABLE owners (
    owner_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL,
    phone TEXT NOT NULL UNIQUE,
    email TEXT,
    address TEXT,
    CONSTRAINT ck_owners_email CHECK (email ~ '^[^@]+@[^@]+$')
);

-- Врачи 
CREATE TABLE vets (
    vet_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name TEXT NOT NULL,
    phone TEXT NOT NULL UNIQUE,
    specialization TEXT,
    experience_years INTEGER CHECK (experience_years >= 0)
);

-- Вакцины 
CREATE TABLE vaccines (
    vaccine_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title TEXT NOT NULL UNIQUE,
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0),
    manufacturer TEXT
);

-- Питомцы 
CREATE TABLE pets (
    pet_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    owner_id BIGINT NOT NULL REFERENCES owners(owner_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    name TEXT NOT NULL,
    species TEXT NOT NULL,
    breed TEXT,
    gender TEXT NOT NULL CHECK (gender IN ('M', 'F'))
);

-- Визиты 
CREATE TABLE visits (
    visit_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    pet_id BIGINT NOT NULL REFERENCES pets(pet_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    vet_id BIGINT NOT NULL REFERENCES vets(vet_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    visit_period TSTZRANGE NOT NULL, 
    notes TEXT,
	CONSTRAINT ck_visits_period CHECK ( NOT isempty(visit_period) AND lower_inc(visit_period) AND NOT upper_inc(visit_period) ),
	
    CONSTRAINT ex_vet_no_overlap EXCLUDE USING gist (
        vet_id WITH =, 
        visit_period WITH &&
    )
);

-- Таблица-связка 
CREATE TABLE vaccination_records (
    record_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    visit_id BIGINT NOT NULL REFERENCES visits(visit_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    vaccine_id BIGINT NOT NULL REFERENCES vaccines(vaccine_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT uq_visit_vaccine UNIQUE (visit_id, vaccine_id)
);

-- 2. Индексы на внешние ключи 
CREATE INDEX ix_pets_owner_id ON pets(owner_id);
CREATE INDEX ix_visits_pet_id ON visits(pet_id);
CREATE INDEX ix_visits_vet_id ON visits(vet_id);
CREATE INDEX ix_records_visit_id ON vaccination_records(visit_id);
CREATE INDEX ix_records_vaccine_id ON vaccination_records(vaccine_id);

-- 3. Представление 
CREATE VIEW v_pet_vaccinations AS
SELECT p.name AS pet_name,
       p.species,
       p.gender,
       o.full_name AS owner_name,
       va.title AS vaccine_title,
       v.full_name AS vet_name,
       lower(vis.visit_period)::date AS vaccinated_date, 
       vis.notes
FROM vaccination_records vr
JOIN visits vis ON vr.visit_id = vis.visit_id
JOIN pets p ON vis.pet_id = p.pet_id
JOIN owners o ON p.owner_id = o.owner_id
JOIN vaccines va ON vr.vaccine_id = va.vaccine_id
JOIN vets v ON vis.vet_id = v.vet_id;
