--
-- PostgreSQL database dump
--



-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-12 08:40:21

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
-- TOC entry 5376 (class 1262 OID 20737)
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
-- TOC entry 2 (class 3079 OID 20738)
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
-- TOC entry 221 (class 1259 OID 21465)
-- Name: owner; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.owner (
    owner_id bigint NOT NULL,
    full_name text NOT NULL,
    phone text NOT NULL,
    email text,
    address text,
    CONSTRAINT ck_owner_email CHECK ((email ~ '^[^@]+@[^@]+$'::text))
);


--
-- TOC entry 220 (class 1259 OID 21464)
-- Name: owner_owner_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.owner ALTER COLUMN owner_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.owner_owner_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 227 (class 1259 OID 21507)
-- Name: pet; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pet (
    pet_id bigint NOT NULL,
    owner_id bigint NOT NULL,
    name text NOT NULL,
    species text NOT NULL,
    breed text,
    gender text NOT NULL,
    CONSTRAINT ck_pet_gender CHECK ((gender = ANY (ARRAY['M'::text, 'F'::text])))
);


--
-- TOC entry 226 (class 1259 OID 21506)
-- Name: pet_pet_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.pet ALTER COLUMN pet_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.pet_pet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 231 (class 1259 OID 21551)
-- Name: vaccination_record; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.vaccination_record (
    record_id bigint NOT NULL,
    visit_id bigint NOT NULL,
    vaccine_id bigint NOT NULL
);


--
-- TOC entry 225 (class 1259 OID 21493)
-- Name: vaccine; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.vaccine (
    vaccine_id bigint NOT NULL,
    title text NOT NULL,
    price numeric(10,2) NOT NULL,
    manufacturer text,
    CONSTRAINT ck_vaccine_price CHECK ((price >= (0)::numeric))
);


--
-- TOC entry 223 (class 1259 OID 21479)
-- Name: vet; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.vet (
    vet_id bigint NOT NULL,
    full_name text NOT NULL,
    phone text NOT NULL,
    specialization text,
    experience_years integer,
    CONSTRAINT ck_vet_experience CHECK ((experience_years >= 0))
);


--
-- TOC entry 229 (class 1259 OID 21526)
-- Name: visit; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.visit (
    visit_id bigint NOT NULL,
    pet_id bigint NOT NULL,
    vet_id bigint NOT NULL,
    visit_period tstzrange NOT NULL,
    notes text,
    CONSTRAINT ck_visit_period CHECK (((NOT isempty(visit_period)) AND lower_inc(visit_period) AND (NOT upper_inc(visit_period))))
);


--
-- TOC entry 232 (class 1259 OID 21576)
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
   FROM (((((public.vaccination_record vr
     JOIN public.visit vis ON ((vr.visit_id = vis.visit_id)))
     JOIN public.pet p ON ((vis.pet_id = p.pet_id)))
     JOIN public.owner o ON ((p.owner_id = o.owner_id)))
     JOIN public.vaccine va ON ((vr.vaccine_id = va.vaccine_id)))
     JOIN public.vet v ON ((vis.vet_id = v.vet_id)));


--
-- TOC entry 230 (class 1259 OID 21550)
-- Name: vaccination_record_record_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.vaccination_record ALTER COLUMN record_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.vaccination_record_record_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 224 (class 1259 OID 21492)
-- Name: vaccine_vaccine_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.vaccine ALTER COLUMN vaccine_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.vaccine_vaccine_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 222 (class 1259 OID 21478)
-- Name: vet_vet_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.vet ALTER COLUMN vet_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.vet_vet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 228 (class 1259 OID 21525)
-- Name: visit_visit_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.visit ALTER COLUMN visit_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.visit_visit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 5360 (class 0 OID 21465)
-- Dependencies: 221
-- Data for Name: owner; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.owner (owner_id, full_name, phone, email, address) FROM stdin;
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
-- TOC entry 5366 (class 0 OID 21507)
-- Dependencies: 227
-- Data for Name: pet; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.pet (pet_id, owner_id, name, species, breed, gender) FROM stdin;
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
-- TOC entry 5370 (class 0 OID 21551)
-- Dependencies: 231
-- Data for Name: vaccination_record; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.vaccination_record (record_id, visit_id, vaccine_id) FROM stdin;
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
-- TOC entry 5364 (class 0 OID 21493)
-- Dependencies: 225
-- Data for Name: vaccine; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.vaccine (vaccine_id, title, price, manufacturer) FROM stdin;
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
-- TOC entry 5362 (class 0 OID 21479)
-- Dependencies: 223
-- Data for Name: vet; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.vet (vet_id, full_name, phone, specialization, experience_years) FROM stdin;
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
-- TOC entry 5368 (class 0 OID 21526)
-- Dependencies: 229
-- Data for Name: visit; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.visit (visit_id, pet_id, vet_id, visit_period, notes) FROM stdin;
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
-- Name: owner_owner_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.owner_owner_id_seq', 10, true);


--
-- TOC entry 5379 (class 0 OID 0)
-- Dependencies: 226
-- Name: pet_pet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.pet_pet_id_seq', 15, true);


--
-- TOC entry 5380 (class 0 OID 0)
-- Dependencies: 230
-- Name: vaccination_record_record_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.vaccination_record_record_id_seq', 15, true);


--
-- TOC entry 5381 (class 0 OID 0)
-- Dependencies: 224
-- Name: vaccine_vaccine_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.vaccine_vaccine_id_seq', 10, true);


--
-- TOC entry 5382 (class 0 OID 0)
-- Dependencies: 222
-- Name: vet_vet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.vet_vet_id_seq', 10, true);


--
-- TOC entry 5383 (class 0 OID 0)
-- Dependencies: 228
-- Name: visit_visit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.visit_visit_id_seq', 15, true);


--
-- TOC entry 5195 (class 2606 OID 21539)
-- Name: visit ex_vet_no_overlap; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.visit
    ADD CONSTRAINT ex_vet_no_overlap EXCLUDE USING gist (vet_id WITH =, visit_period WITH &&);


--
-- TOC entry 5180 (class 2606 OID 21475)
-- Name: owner pk_owner; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.owner
    ADD CONSTRAINT pk_owner PRIMARY KEY (owner_id);


--
-- TOC entry 5193 (class 2606 OID 21519)
-- Name: pet pk_pet; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pet
    ADD CONSTRAINT pk_pet PRIMARY KEY (pet_id);


--
-- TOC entry 5203 (class 2606 OID 21558)
-- Name: vaccination_record pk_vaccination_record; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vaccination_record
    ADD CONSTRAINT pk_vaccination_record PRIMARY KEY (record_id);


--
-- TOC entry 5188 (class 2606 OID 21503)
-- Name: vaccine pk_vaccine; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vaccine
    ADD CONSTRAINT pk_vaccine PRIMARY KEY (vaccine_id);


--
-- TOC entry 5184 (class 2606 OID 21489)
-- Name: vet pk_vet; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vet
    ADD CONSTRAINT pk_vet PRIMARY KEY (vet_id);


--
-- TOC entry 5199 (class 2606 OID 21537)
-- Name: visit pk_visit; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.visit
    ADD CONSTRAINT pk_visit PRIMARY KEY (visit_id);


--
-- TOC entry 5182 (class 2606 OID 21477)
-- Name: owner uq_owner_phone; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.owner
    ADD CONSTRAINT uq_owner_phone UNIQUE (phone);


--
-- TOC entry 5190 (class 2606 OID 21505)
-- Name: vaccine uq_vaccine_title; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vaccine
    ADD CONSTRAINT uq_vaccine_title UNIQUE (title);


--
-- TOC entry 5186 (class 2606 OID 21491)
-- Name: vet uq_vet_phone; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vet
    ADD CONSTRAINT uq_vet_phone UNIQUE (phone);


--
-- TOC entry 5205 (class 2606 OID 21560)
-- Name: vaccination_record uq_visit_vaccine; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vaccination_record
    ADD CONSTRAINT uq_visit_vaccine UNIQUE (visit_id, vaccine_id);


--
-- TOC entry 5191 (class 1259 OID 21571)
-- Name: ix_pet_owner_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_pet_owner_id ON public.pet USING btree (owner_id);


--
-- TOC entry 5200 (class 1259 OID 21575)
-- Name: ix_record_vaccine_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_record_vaccine_id ON public.vaccination_record USING btree (vaccine_id);


--
-- TOC entry 5201 (class 1259 OID 21574)
-- Name: ix_record_visit_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_record_visit_id ON public.vaccination_record USING btree (visit_id);


--
-- TOC entry 5196 (class 1259 OID 21572)
-- Name: ix_visit_pet_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_visit_pet_id ON public.visit USING btree (pet_id);


--
-- TOC entry 5197 (class 1259 OID 21573)
-- Name: ix_visit_vet_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX ix_visit_vet_id ON public.visit USING btree (vet_id);


--
-- TOC entry 5206 (class 2606 OID 21520)
-- Name: pet fk_pet_owner; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pet
    ADD CONSTRAINT fk_pet_owner FOREIGN KEY (owner_id) REFERENCES public.owner(owner_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5209 (class 2606 OID 21566)
-- Name: vaccination_record fk_record_vaccine; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vaccination_record
    ADD CONSTRAINT fk_record_vaccine FOREIGN KEY (vaccine_id) REFERENCES public.vaccine(vaccine_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5210 (class 2606 OID 21561)
-- Name: vaccination_record fk_record_visit; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.vaccination_record
    ADD CONSTRAINT fk_record_visit FOREIGN KEY (visit_id) REFERENCES public.visit(visit_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5207 (class 2606 OID 21540)
-- Name: visit fk_visit_pet; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.visit
    ADD CONSTRAINT fk_visit_pet FOREIGN KEY (pet_id) REFERENCES public.pet(pet_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 5208 (class 2606 OID 21545)
-- Name: visit fk_visit_vet; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.visit
    ADD CONSTRAINT fk_visit_vet FOREIGN KEY (vet_id) REFERENCES public.vet(vet_id) ON UPDATE CASCADE ON DELETE RESTRICT;


-- Completed on 2026-12-12 08:40:21

--
-- PostgreSQL database dump complete
--



