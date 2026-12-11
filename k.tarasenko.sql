--
-- PostgreSQL database dump
--



-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-12 01:37:43

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE IF EXISTS "k.tarasenko";
--
-- TOC entry 5376 (class 1262 OID 19049)
-- Name: k.tarasenko; Type: DATABASE; Schema: -; Owner: -
--

CREATE DATABASE "k.tarasenko" WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'C';



\connect "k.tarasenko"


SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 2 (class 3079 OID 19050)
-- Name: btree_gist; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS btree_gist WITH SCHEMA public;


--
-- TOC entry 5377 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION btree_gist; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION btree_gist IS 'support for indexing common datatypes in GiST';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 221 (class 1259 OID 19777)
-- Name: owners; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.owners (
    owner_id bigint NOT NULL,
    full_name text NOT NULL,
    phone text NOT NULL,
    email text,
    address text,
    CONSTRAINT ck_owners_email CHECK ((email ~ '^[^@]+@[^@]+$'::text))
);


--
-- TOC entry 220 (class 1259 OID 19776)
-- Name: owners_owner_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.owners ALTER COLUMN owner_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.owners_owner_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 227 (class 1259 OID 19819)
-- Name: pets; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pets (
    pet_id bigint NOT NULL,
    owner_id bigint NOT NULL,
    name text NOT NULL,
    species text NOT NULL,
    breed text,
    gender text NOT NULL,
    CONSTRAINT pets_gender_check CHECK ((gender = ANY (ARRAY['M'::text, 'F'::text])))
);


--
-- TOC entry 226 (class 1259 OID 19818)
-- Name: pets_pet_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.pets ALTER COLUMN pet_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.pets_pet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 231 (class 1259 OID 19863)
-- Name: vaccination_records; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.vaccination_records (
    record_id bigint NOT NULL,
    visit_id bigint NOT NULL,
    vaccine_id bigint NOT NULL
);


--
-- TOC entry 225 (class 1259 OID 19805)
-- Name: vaccines; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.vaccines (
    vaccine_id bigint NOT NULL,
    title text NOT NULL,
    price numeric(10,2) NOT NULL,
    manufacturer text,
    CONSTRAINT vaccines_price_check CHECK ((price >= (0)::numeric))
);


--
-- TOC entry 223 (class 1259 OID 19791)
-- Name: vets; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.vets (
    vet_id bigint NOT NULL,
    full_name text NOT NULL,
    phone text NOT NULL,
    specialization text,
    experience_years integer,
    CONSTRAINT vets_experience_years_check CHECK ((experience_years >= 0))
);


--
-- TOC entry 229 (class 1259 OID 19838)
-- Name: visits; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.visits (
    visit_id bigint NOT NULL,
    pet_id bigint NOT NULL,
    vet_id bigint NOT NULL,
    visit_period tstzrange NOT NULL,
    notes text,
    CONSTRAINT ck_visits_period CHECK (((NOT isempty(visit_period)) AND lower_inc(visit_period) AND (NOT upper_inc(visit_period))))
);


--
-- TOC entry 232 (class 1259 OID 19888)
-- Name: v_pet_vaccinations; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_pet_vaccinations AS
 SELECT p.name AS pet_name,
    p.species,
    p.gender,
    o.full_name AS owner_name,
    va.title AS vaccine_title,
    v.full_name AS vet_name,
    (lower(vis.visit_period))::date AS vaccinated_date,
    vis.notes
   FROM (((((public.vaccination_records vr
     JOIN public.visits vis ON ((vr.visit_id = vis.visit_id)))
     JOIN public.pets p ON ((vis.pet_id = p.pet_id)))
     JOIN public.owners o ON ((p.owner_id = o.owner_id)))
     JOIN public.vaccines va ON ((vr.vaccine_id = va.vaccine_id)))
     JOIN public.vets v ON ((vis.vet_id = v.vet_id)));


--
-- TOC entry 230 (class 1259 OID 19862)
-- Name: vaccination_records_record_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.vaccination_records ALTER COLUMN record_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.vaccination_records_record_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 224 (class 1259 OID 19804)
-- Name: vaccines_vaccine_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.vaccines ALTER COLUMN vaccine_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.vaccines_vaccine_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 222 (class 1259 OID 19790)
-- Name: vets_vet_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.vets ALTER COLUMN vet_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.vets_vet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 228 (class 1259 OID 19837)
-- Name: visits_visit_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.visits ALTER COLUMN visit_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.visits_visit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 5360 (class 0 OID 19777)
-- Dependencies: 221
-- Data for Name: owners; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.owners (owner_id, full_name, phone, email, address) FROM stdin;
1	Anna Smirnova	+79001110001	anna@mail.ru	ул. Ленина, д. 1
2	Petr Ivanov	+79001110002	petr@mail.ru	ул. Мира, д. 2
3	Elena Volkova	+79001110003	elena@mail.ru	ул. Пушкина, д. 3
4	Dmitry Sokolov	+79001110004	dmitry@mail.ru	ул. Гоголя, д. 4
5	Olga Morozova	+79001110005	olga@mail.ru	ул. Чехова, д. 5
6	Sergey Lebedev	+79001110006	sergey@mail.ru	ул. Толстого, д. 6
7	Maria Kozlova	+79001110007	maria@mail.ru	ул. Некрасова, д. 7
8	Alexey Novikov	+79001110008	alexey@mail.ru	ул. Есенина, д. 8
9	Irina Fedorova	+79001110009	irina@mail.ru	ул. Блока, д. 9
10	Viktor Petrov	+79001110010	viktor@mail.ru	ул. Маяковского, д. 10
\.


--
-- TOC entry 5366 (class 0 OID 19819)
-- Dependencies: 227
-- Data for Name: pets; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.pets (pet_id, owner_id, name, species, breed, gender) FROM stdin;
1	1	Barsik	cat	British Shorthair	M
2	1	Murka	cat	\N	F
3	2	Rex	dog	German Shepherd	M
4	2	Chappi	dog	Labrador	M
5	3	Snezhok	cat	Sphynx	F
6	3	Pushok	rabbit	Dwarf	M
7	4	Buddy	dog	\N	M
8	4	Lola	cat	Maine Coon	F
9	5	Simba	cat	Bengal	M
10	5	Max	dog	Beagle	M
11	6	Kiki	cat	\N	F
12	7	Rocky	dog	Boxer	M
13	7	Bella	dog	Poodle	F
14	8	Tuzik	dog	\N	M
15	9	Misha	cat	Scottish Fold	M
\.


--
-- TOC entry 5370 (class 0 OID 19863)
-- Dependencies: 231
-- Data for Name: vaccination_records; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.vaccination_records (record_id, visit_id, vaccine_id) FROM stdin;
1	1	3
2	2	1
3	3	3
4	4	2
5	5	5
6	6	2
7	7	6
8	8	4
9	9	3
10	10	6
11	11	2
12	12	5
13	13	2
14	14	3
15	15	1
\.


--
-- TOC entry 5364 (class 0 OID 19805)
-- Dependencies: 225
-- Data for Name: vaccines; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.vaccines (vaccine_id, title, price, manufacturer) FROM stdin;
1	Rabisin	1200.00	Boehringer
2	Nobivac DHPPi	1800.00	MSD
3	Purevax RCP	2100.00	Boehringer
4	Rabdomun	950.00	Zoetis
5	Eurican LR	2500.00	Boehringer
6	Felocell CVR	1500.00	Zoetis
7	Leptorabisin	1100.00	Boehringer
8	Biocan R	800.00	Bioveta
9	Versiguard Rabies	0.00	Zoetis
10	Nobivac Rabies	1300.00	MSD
\.


--
-- TOC entry 5362 (class 0 OID 19791)
-- Dependencies: 223
-- Data for Name: vets; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.vets (vet_id, full_name, phone, specialization, experience_years) FROM stdin;
1	Dr. Ivan Orlov	+79002220001	Терапевт	10
2	Dr. Sofia Pavlova	+79002220002	Хирург	5
3	Dr. Mikhail Romanov	+79002220003	Дерматолог	8
4	Dr. Ekaterina Belova	+79002220004	Офтальмолог	12
5	Dr. Anton Vlasov	+79002220005	Стоматолог	3
6	Dr. Natalia Kiseleva	+79002220006	Терапевт	15
7	Dr. Denis Makarov	+79002220007	Хирург	7
8	Dr. Polina Zakharova	+79002220008	Педиатр	4
9	Dr. Artem Grigoriev	+79002220009	Онколог	9
10	Dr. Oleg Sokolov	+79002220010	Травматолог	11
\.


--
-- TOC entry 5368 (class 0 OID 19838)
-- Dependencies: 229
-- Data for Name: visits; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.visits (visit_id, pet_id, vet_id, visit_period, notes) FROM stdin;
1	1	1	["2026-01-15 10:00:00+03","2026-01-15 10:30:00+03")	Плановая вакцинация
2	1	1	["2026-02-10 11:00:00+03","2026-02-10 11:20:00+03")	Ревакцинация
3	2	2	["2026-01-20 14:00:00+03","2026-01-20 14:45:00+03")	Плановая вакцинация
4	3	1	["2026-02-01 09:00:00+03","2026-02-01 09:30:00+03")	Вакцинация от чумы
5	3	3	["2026-02-15 16:00:00+03","2026-02-15 17:00:00+03")	Комплексная прививка
6	4	2	["2026-03-05 10:15:00+03","2026-03-05 10:45:00+03")	Плановая вакцинация
7	5	4	["2026-03-12 12:00:00+03","2026-03-12 12:30:00+03")	Осмотр и прививка
8	6	3	["2026-03-18 15:00:00+03","2026-03-18 15:40:00+03")	Вакцинация кролика
9	8	1	["2026-04-02 09:30:00+03","2026-04-02 10:00:00+03")	Плановая вакцинация
10	9	5	["2026-04-10 13:00:00+03","2026-04-10 13:20:00+03")	Вакцинация котенка
11	10	4	["2026-04-22 11:00:00+03","2026-04-22 11:45:00+03")	Ревакцинация
12	12	2	["2026-05-01 10:00:00+03","2026-05-01 10:30:00+03")	Вакцинация от бешенства
13	13	1	["2026-05-14 14:00:00+03","2026-05-14 14:20:00+03")	Плановая вакцинация
14	15	6	["2026-05-20 16:30:00+03","2026-05-20 17:15:00+03")	Комплексная прививка
15	3	2	["2026-06-01 09:00:00+03","2026-06-01 09:30:00+03")	Ревакцинация
\.


--
-- TOC entry 5378 (class 0 OID 0)
-- Dependencies: 220
-- Name: owners_owner_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.owners_owner_id_seq', 10, true);


--
-- TOC entry 5379 (class 0 OID 0)
-- Dependencies: 226
-- Name: pets_pet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.pets_pet_id_seq', 15, true);


--
-- TOC entry 5380 (class 0 OID 0)
-- Dependencies: 230
-- Name: vaccination_records_record_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.vaccination_records_record_id_seq', 15, true);


--
-- TOC entry 5381 (class 0 OID 0)
-- Dependencies: 224
-- Name: vaccines_vaccine_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.vaccines_vaccine_id_seq', 10, true);


--
-- TOC entry 5382 (class 0 OID 0)
-- Dependencies: 222
-- Name: vets_vet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.vets_vet_id_seq', 10, true);


--
-- TOC entry 5383 (class 0 OID 0)
-- Dependencies: 228
-- Name: visits_visit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.visits_visit_id_seq', 15, true);


--
-- TOC entry 5195 (class 2606 OID 19851)
-- Name: visits ex_vet_no_overlap; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.visits
    ADD CONSTRAINT ex_vet_no_overlap EXCLUDE USING gist (vet_id WITH =, visit_period WITH &&);


--
-- TOC entry 5180 (class 2606 OID 19789)
-- Name: owners owners_phone_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.owners
    ADD CONSTRAINT owners_phone_key UNIQUE (phone);


--
-- TOC entry 5182 (class 2606 OID 19787)
-- Name: owners owners_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.owners
    ADD CONSTRAINT owners_pkey PRIMARY KEY (owner_id);


--
-- TOC entry 5193 (class 2606 OID 19831)
-- Name: pets pets_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pets
    ADD CONSTRAINT pets_pkey PRIMARY KEY (pet_id);


--
-- TOC entry 5203 (class 2606 OID 19872)
-- Name: vaccination_records uq_visit_vaccine; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vaccination_records
    ADD CONSTRAINT uq_visit_vaccine UNIQUE (visit_id, vaccine_id);


--
-- TOC entry 5205 (class 2606 OID 19870)
-- Name: vaccination_records vaccination_records_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vaccination_records
    ADD CONSTRAINT vaccination_records_pkey PRIMARY KEY (record_id);


--
-- TOC entry 5188 (class 2606 OID 19815)
-- Name: vaccines vaccines_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vaccines
    ADD CONSTRAINT vaccines_pkey PRIMARY KEY (vaccine_id);


--
-- TOC entry 5190 (class 2606 OID 19817)
-- Name: vaccines vaccines_title_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vaccines
    ADD CONSTRAINT vaccines_title_key UNIQUE (title);


--
-- TOC entry 5184 (class 2606 OID 19803)
-- Name: vets vets_phone_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vets
    ADD CONSTRAINT vets_phone_key UNIQUE (phone);


--
-- TOC entry 5186 (class 2606 OID 19801)
-- Name: vets vets_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vets
    ADD CONSTRAINT vets_pkey PRIMARY KEY (vet_id);


--
-- TOC entry 5199 (class 2606 OID 19849)
-- Name: visits visits_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.visits
    ADD CONSTRAINT visits_pkey PRIMARY KEY (visit_id);


--
-- TOC entry 5191 (class 1259 OID 19883)
-- Name: ix_pets_owner_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_pets_owner_id ON public.pets USING btree (owner_id);


--
-- TOC entry 5200 (class 1259 OID 19887)
-- Name: ix_records_vaccine_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_records_vaccine_id ON public.vaccination_records USING btree (vaccine_id);


--
-- TOC entry 5201 (class 1259 OID 19886)
-- Name: ix_records_visit_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_records_visit_id ON public.vaccination_records USING btree (visit_id);


--
-- TOC entry 5196 (class 1259 OID 19884)
-- Name: ix_visits_pet_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_visits_pet_id ON public.visits USING btree (pet_id);


--
-- TOC entry 5197 (class 1259 OID 19885)
-- Name: ix_visits_vet_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_visits_vet_id ON public.visits USING btree (vet_id);


--
-- TOC entry 5206 (class 2606 OID 19832)
-- Name: pets pets_owner_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pets
    ADD CONSTRAINT pets_owner_id_fkey FOREIGN KEY (owner_id) REFERENCES public.owners(owner_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5209 (class 2606 OID 19878)
-- Name: vaccination_records vaccination_records_vaccine_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vaccination_records
    ADD CONSTRAINT vaccination_records_vaccine_id_fkey FOREIGN KEY (vaccine_id) REFERENCES public.vaccines(vaccine_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5210 (class 2606 OID 19873)
-- Name: vaccination_records vaccination_records_visit_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vaccination_records
    ADD CONSTRAINT vaccination_records_visit_id_fkey FOREIGN KEY (visit_id) REFERENCES public.visits(visit_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5207 (class 2606 OID 19852)
-- Name: visits visits_pet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.visits
    ADD CONSTRAINT visits_pet_id_fkey FOREIGN KEY (pet_id) REFERENCES public.pets(pet_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5208 (class 2606 OID 19857)
-- Name: visits visits_vet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.visits
    ADD CONSTRAINT visits_vet_id_fkey FOREIGN KEY (vet_id) REFERENCES public.vets(vet_id) ON UPDATE CASCADE ON DELETE RESTRICT;


-- Completed on 2026-12-12 01:37:44

--
-- PostgreSQL database dump complete
--



