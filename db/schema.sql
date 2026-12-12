-- 0. Расширение для EXCLUDE 
CREATE EXTENSION IF NOT EXISTS btree_gist;

-- 1. Таблицы

-- Владельцы 
CREATE TABLE owner (
    owner_id BIGINT GENERATED ALWAYS AS IDENTITY,
    full_name TEXT NOT NULL,
    phone TEXT NOT NULL,
    email TEXT,
    address TEXT,
    CONSTRAINT pk_owner PRIMARY KEY (owner_id),
    CONSTRAINT uq_owner_phone UNIQUE (phone),
    CONSTRAINT ck_owner_email CHECK (email ~ '^[^@]+@[^@]+$')
);

-- Врачи 
CREATE TABLE vet (
    vet_id BIGINT GENERATED ALWAYS AS IDENTITY,
    full_name TEXT NOT NULL,
    phone TEXT NOT NULL,
    specialization TEXT,
    experience_years INTEGER,
    CONSTRAINT pk_vet PRIMARY KEY (vet_id),
    CONSTRAINT uq_vet_phone UNIQUE (phone),
    CONSTRAINT ck_vet_experience CHECK (experience_years >= 0)
);

-- Вакцины 
CREATE TABLE vaccine (
    vaccine_id BIGINT GENERATED ALWAYS AS IDENTITY,
    title TEXT NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    manufacturer TEXT,
    CONSTRAINT pk_vaccine PRIMARY KEY (vaccine_id),
    CONSTRAINT uq_vaccine_title UNIQUE (title),
    CONSTRAINT ck_vaccine_price CHECK (price >= 0)
);

-- Питомцы 
CREATE TABLE pet (
    pet_id BIGINT GENERATED ALWAYS AS IDENTITY,
    owner_id BIGINT NOT NULL,
    name TEXT NOT NULL,
    species TEXT NOT NULL,
    breed TEXT,
    gender TEXT NOT NULL,
    CONSTRAINT pk_pet PRIMARY KEY (pet_id),
    CONSTRAINT ck_pet_gender CHECK (gender IN ('M', 'F')),
    CONSTRAINT fk_pet_owner FOREIGN KEY (owner_id) 
        REFERENCES owner(owner_id) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Визиты 
CREATE TABLE visit (
    visit_id BIGINT GENERATED ALWAYS AS IDENTITY,
    pet_id BIGINT NOT NULL,
    vet_id BIGINT NOT NULL,
    visit_period TSTZRANGE NOT NULL, 
    notes TEXT,
    CONSTRAINT pk_visit PRIMARY KEY (visit_id),
    CONSTRAINT ck_visit_period CHECK (
        NOT isempty(visit_period) 
        AND lower_inc(visit_period) 
        AND NOT upper_inc(visit_period)
    ),
    CONSTRAINT fk_visit_pet FOREIGN KEY (pet_id) 
        REFERENCES pet(pet_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_visit_vet FOREIGN KEY (vet_id) 
        REFERENCES vet(vet_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT ex_vet_no_overlap EXCLUDE USING gist (
        vet_id WITH =, 
        visit_period WITH &&
    )
);

-- Таблица-связка 
CREATE TABLE vaccination_record (
    record_id BIGINT GENERATED ALWAYS AS IDENTITY,
    visit_id BIGINT NOT NULL,
    vaccine_id BIGINT NOT NULL,
    CONSTRAINT pk_vaccination_record PRIMARY KEY (record_id),
    CONSTRAINT uq_visit_vaccine UNIQUE (visit_id, vaccine_id),
    CONSTRAINT fk_record_visit FOREIGN KEY (visit_id) 
        REFERENCES visit(visit_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_record_vaccine FOREIGN KEY (vaccine_id) 
        REFERENCES vaccine(vaccine_id) ON DELETE RESTRICT ON UPDATE CASCADE
);

-- 2. Индексы на внешние ключи 
CREATE INDEX ix_pet_owner_id ON pet(owner_id);
CREATE INDEX ix_visit_pet_id ON visit(pet_id);
CREATE INDEX ix_visit_vet_id ON visit(vet_id);
CREATE INDEX ix_record_visit_id ON vaccination_record(visit_id);
CREATE INDEX ix_record_vaccine_id ON vaccination_record(vaccine_id);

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
FROM vaccination_record vr
JOIN visit vis ON vr.visit_id = vis.visit_id
JOIN pet p ON vis.pet_id = p.pet_id
JOIN owner o ON p.owner_id = o.owner_id
JOIN vaccine va ON vr.vaccine_id = va.vaccine_id
JOIN vet v ON vis.vet_id = v.vet_id;
