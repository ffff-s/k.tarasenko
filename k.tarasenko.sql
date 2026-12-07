--
-- PostgreSQL database dump
--

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

-- Started on 2026-12-07 22:57:07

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 220 (class 1259 OID 16811)
-- Name: owners; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.owners (
    owner_id integer NOT NULL,
    full_name text NOT NULL,
    phone text NOT NULL
);


ALTER TABLE public.owners OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16810)
-- Name: owners_owner_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.owners_owner_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.owners_owner_id_seq OWNER TO postgres;

--
-- TOC entry 5076 (class 0 OID 0)
-- Dependencies: 219
-- Name: owners_owner_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.owners_owner_id_seq OWNED BY public.owners.owner_id;


--
-- TOC entry 222 (class 1259 OID 16825)
-- Name: pets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pets (
    pet_id integer NOT NULL,
    owner_id integer NOT NULL,
    name text NOT NULL,
    species text NOT NULL,
    breed text,
    gender text NOT NULL,
    CONSTRAINT pets_gender_check CHECK ((gender = ANY (ARRAY['M'::text, 'F'::text])))
);


ALTER TABLE public.pets OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16824)
-- Name: pets_pet_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pets_pet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pets_pet_id_seq OWNER TO postgres;

--
-- TOC entry 5077 (class 0 OID 0)
-- Dependencies: 221
-- Name: pets_pet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pets_pet_id_seq OWNED BY public.pets.pet_id;


--
-- TOC entry 228 (class 1259 OID 16874)
-- Name: vaccinations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vaccinations (
    vaccination_id integer NOT NULL,
    pet_id integer NOT NULL,
    vaccine_id integer NOT NULL,
    vet_id integer NOT NULL,
    vaccinated_date date NOT NULL
);


ALTER TABLE public.vaccinations OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 16859)
-- Name: vaccines; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vaccines (
    vaccine_id integer NOT NULL,
    title text NOT NULL,
    price numeric(10,2) NOT NULL,
    CONSTRAINT vaccines_price_check CHECK ((price >= (0)::numeric))
);


ALTER TABLE public.vaccines OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 16845)
-- Name: vets; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.vets (
    vet_id integer NOT NULL,
    full_name text NOT NULL,
    phone text NOT NULL
);


ALTER TABLE public.vets OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 16906)
-- Name: v_pet_vaccinations; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.v_pet_vaccinations AS
 SELECT p.name AS pet_name,
    p.species,
    p.gender,
    o.full_name AS owner_name,
    va.title AS vaccine_title,
    v.full_name AS vet_name,
    vc.vaccinated_date
   FROM ((((public.vaccinations vc
     JOIN public.pets p ON ((vc.pet_id = p.pet_id)))
     JOIN public.owners o ON ((p.owner_id = o.owner_id)))
     JOIN public.vaccines va ON ((vc.vaccine_id = va.vaccine_id)))
     JOIN public.vets v ON ((vc.vet_id = v.vet_id)));


ALTER VIEW public.v_pet_vaccinations OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16873)
-- Name: vaccinations_vaccination_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vaccinations_vaccination_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vaccinations_vaccination_id_seq OWNER TO postgres;

--
-- TOC entry 5078 (class 0 OID 0)
-- Dependencies: 227
-- Name: vaccinations_vaccination_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vaccinations_vaccination_id_seq OWNED BY public.vaccinations.vaccination_id;


--
-- TOC entry 225 (class 1259 OID 16858)
-- Name: vaccines_vaccine_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vaccines_vaccine_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vaccines_vaccine_id_seq OWNER TO postgres;

--
-- TOC entry 5079 (class 0 OID 0)
-- Dependencies: 225
-- Name: vaccines_vaccine_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vaccines_vaccine_id_seq OWNED BY public.vaccines.vaccine_id;


--
-- TOC entry 223 (class 1259 OID 16844)
-- Name: vets_vet_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.vets_vet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.vets_vet_id_seq OWNER TO postgres;

--
-- TOC entry 5080 (class 0 OID 0)
-- Dependencies: 223
-- Name: vets_vet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.vets_vet_id_seq OWNED BY public.vets.vet_id;


--
-- TOC entry 4880 (class 2604 OID 16814)
-- Name: owners owner_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.owners ALTER COLUMN owner_id SET DEFAULT nextval('public.owners_owner_id_seq'::regclass);


--
-- TOC entry 4881 (class 2604 OID 16828)
-- Name: pets pet_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pets ALTER COLUMN pet_id SET DEFAULT nextval('public.pets_pet_id_seq'::regclass);


--
-- TOC entry 4884 (class 2604 OID 16877)
-- Name: vaccinations vaccination_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vaccinations ALTER COLUMN vaccination_id SET DEFAULT nextval('public.vaccinations_vaccination_id_seq'::regclass);


--
-- TOC entry 4883 (class 2604 OID 16862)
-- Name: vaccines vaccine_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vaccines ALTER COLUMN vaccine_id SET DEFAULT nextval('public.vaccines_vaccine_id_seq'::regclass);


--
-- TOC entry 4882 (class 2604 OID 16848)
-- Name: vets vet_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vets ALTER COLUMN vet_id SET DEFAULT nextval('public.vets_vet_id_seq'::regclass);


--
-- TOC entry 5062 (class 0 OID 16811)
-- Dependencies: 220
-- Data for Name: owners; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.owners (owner_id, full_name, phone) VALUES (1, 'Anna Smirnova', '+79001110001');
INSERT INTO public.owners (owner_id, full_name, phone) VALUES (2, 'Petr Ivanov', '+79001110002');
INSERT INTO public.owners (owner_id, full_name, phone) VALUES (3, 'Elena Volkova', '+79001110003');
INSERT INTO public.owners (owner_id, full_name, phone) VALUES (4, 'Dmitry Sokolov', '+79001110004');
INSERT INTO public.owners (owner_id, full_name, phone) VALUES (5, 'Olga Morozova', '+79001110005');
INSERT INTO public.owners (owner_id, full_name, phone) VALUES (6, 'Sergey Lebedev', '+79001110006');
INSERT INTO public.owners (owner_id, full_name, phone) VALUES (7, 'Maria Kozlova', '+79001110007');
INSERT INTO public.owners (owner_id, full_name, phone) VALUES (8, 'Alexey Novikov', '+79001110008');
INSERT INTO public.owners (owner_id, full_name, phone) VALUES (9, 'Irina Fedorova', '+79001110009');


--
-- TOC entry 5064 (class 0 OID 16825)
-- Dependencies: 222
-- Data for Name: pets; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.pets (pet_id, owner_id, name, species, breed, gender) VALUES (1, 1, 'Barsik', 'cat', 'British Shorthair', 'M');
INSERT INTO public.pets (pet_id, owner_id, name, species, breed, gender) VALUES (2, 1, 'Murka', 'cat', NULL, 'F');
INSERT INTO public.pets (pet_id, owner_id, name, species, breed, gender) VALUES (3, 2, 'Rex', 'dog', 'German Shepherd', 'M');
INSERT INTO public.pets (pet_id, owner_id, name, species, breed, gender) VALUES (4, 2, 'Chappi', 'dog', 'Labrador', 'M');
INSERT INTO public.pets (pet_id, owner_id, name, species, breed, gender) VALUES (5, 3, 'Snezhok', 'cat', 'Sphynx', 'F');
INSERT INTO public.pets (pet_id, owner_id, name, species, breed, gender) VALUES (6, 3, 'Pushok', 'rabbit', 'Dwarf', 'M');
INSERT INTO public.pets (pet_id, owner_id, name, species, breed, gender) VALUES (7, 4, 'Buddy', 'dog', NULL, 'M');
INSERT INTO public.pets (pet_id, owner_id, name, species, breed, gender) VALUES (8, 4, 'Lola', 'cat', 'Maine Coon', 'F');
INSERT INTO public.pets (pet_id, owner_id, name, species, breed, gender) VALUES (9, 5, 'Simba', 'cat', 'Bengal', 'M');
INSERT INTO public.pets (pet_id, owner_id, name, species, breed, gender) VALUES (10, 5, 'Max', 'dog', 'Beagle', 'M');
INSERT INTO public.pets (pet_id, owner_id, name, species, breed, gender) VALUES (11, 6, 'Kiki', 'cat', NULL, 'F');
INSERT INTO public.pets (pet_id, owner_id, name, species, breed, gender) VALUES (12, 7, 'Rocky', 'dog', 'Boxer', 'M');
INSERT INTO public.pets (pet_id, owner_id, name, species, breed, gender) VALUES (13, 7, 'Bella', 'dog', 'Poodle', 'F');
INSERT INTO public.pets (pet_id, owner_id, name, species, breed, gender) VALUES (14, 8, 'Tuzik', 'dog', NULL, 'M');
INSERT INTO public.pets (pet_id, owner_id, name, species, breed, gender) VALUES (15, 9, 'Misha', 'cat', 'Scottish Fold', 'M');


--
-- TOC entry 5070 (class 0 OID 16874)
-- Dependencies: 228
-- Data for Name: vaccinations; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.vaccinations (vaccination_id, pet_id, vaccine_id, vet_id, vaccinated_date) VALUES (1, 1, 3, 1, '2026-01-15');
INSERT INTO public.vaccinations (vaccination_id, pet_id, vaccine_id, vet_id, vaccinated_date) VALUES (2, 1, 1, 1, '2026-02-10');
INSERT INTO public.vaccinations (vaccination_id, pet_id, vaccine_id, vet_id, vaccinated_date) VALUES (3, 2, 3, 2, '2026-01-20');
INSERT INTO public.vaccinations (vaccination_id, pet_id, vaccine_id, vet_id, vaccinated_date) VALUES (4, 3, 2, 1, '2026-02-01');
INSERT INTO public.vaccinations (vaccination_id, pet_id, vaccine_id, vet_id, vaccinated_date) VALUES (5, 3, 5, 3, '2026-02-15');
INSERT INTO public.vaccinations (vaccination_id, pet_id, vaccine_id, vet_id, vaccinated_date) VALUES (6, 4, 2, 2, '2026-03-05');
INSERT INTO public.vaccinations (vaccination_id, pet_id, vaccine_id, vet_id, vaccinated_date) VALUES (7, 5, 6, 4, '2026-03-12');
INSERT INTO public.vaccinations (vaccination_id, pet_id, vaccine_id, vet_id, vaccinated_date) VALUES (8, 6, 4, 3, '2026-03-18');
INSERT INTO public.vaccinations (vaccination_id, pet_id, vaccine_id, vet_id, vaccinated_date) VALUES (9, 8, 3, 1, '2026-04-02');
INSERT INTO public.vaccinations (vaccination_id, pet_id, vaccine_id, vet_id, vaccinated_date) VALUES (10, 9, 6, 5, '2026-04-10');
INSERT INTO public.vaccinations (vaccination_id, pet_id, vaccine_id, vet_id, vaccinated_date) VALUES (11, 10, 2, 4, '2026-04-22');
INSERT INTO public.vaccinations (vaccination_id, pet_id, vaccine_id, vet_id, vaccinated_date) VALUES (12, 12, 5, 2, '2026-05-01');
INSERT INTO public.vaccinations (vaccination_id, pet_id, vaccine_id, vet_id, vaccinated_date) VALUES (13, 13, 2, 1, '2026-05-14');
INSERT INTO public.vaccinations (vaccination_id, pet_id, vaccine_id, vet_id, vaccinated_date) VALUES (14, 15, 3, 6, '2026-05-20');
INSERT INTO public.vaccinations (vaccination_id, pet_id, vaccine_id, vet_id, vaccinated_date) VALUES (15, 3, 1, 2, '2026-06-01');


--
-- TOC entry 5068 (class 0 OID 16859)
-- Dependencies: 226
-- Data for Name: vaccines; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.vaccines (vaccine_id, title, price) VALUES (1, 'Rabisin', 1200.00);
INSERT INTO public.vaccines (vaccine_id, title, price) VALUES (2, 'Nobivac DHPPi', 1800.00);
INSERT INTO public.vaccines (vaccine_id, title, price) VALUES (3, 'Purevax RCP', 2100.00);
INSERT INTO public.vaccines (vaccine_id, title, price) VALUES (4, 'Rabdomun', 950.00);
INSERT INTO public.vaccines (vaccine_id, title, price) VALUES (5, 'Eurican LR', 2500.00);
INSERT INTO public.vaccines (vaccine_id, title, price) VALUES (6, 'Felocell CVR', 1500.00);
INSERT INTO public.vaccines (vaccine_id, title, price) VALUES (7, 'Leptorabisin', 1100.00);
INSERT INTO public.vaccines (vaccine_id, title, price) VALUES (8, 'Biocan R', 800.00);
INSERT INTO public.vaccines (vaccine_id, title, price) VALUES (9, 'Versiguard Rabies', 0.00);


--
-- TOC entry 5066 (class 0 OID 16845)
-- Dependencies: 224
-- Data for Name: vets; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.vets (vet_id, full_name, phone) VALUES (1, 'Dr. Ivan Orlov', '+79002220001');
INSERT INTO public.vets (vet_id, full_name, phone) VALUES (2, 'Dr. Sofia Pavlova', '+79002220002');
INSERT INTO public.vets (vet_id, full_name, phone) VALUES (3, 'Dr. Mikhail Romanov', '+79002220003');
INSERT INTO public.vets (vet_id, full_name, phone) VALUES (4, 'Dr. Ekaterina Belova', '+79002220004');
INSERT INTO public.vets (vet_id, full_name, phone) VALUES (5, 'Dr. Anton Vlasov', '+79002220005');
INSERT INTO public.vets (vet_id, full_name, phone) VALUES (6, 'Dr. Natalia Kiseleva', '+79002220006');
INSERT INTO public.vets (vet_id, full_name, phone) VALUES (7, 'Dr. Denis Makarov', '+79002220007');
INSERT INTO public.vets (vet_id, full_name, phone) VALUES (8, 'Dr. Polina Zakharova', '+79002220008');
INSERT INTO public.vets (vet_id, full_name, phone) VALUES (9, 'Dr. Artem Grigoriev', '+79002220009');


--
-- TOC entry 5081 (class 0 OID 0)
-- Dependencies: 219
-- Name: owners_owner_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.owners_owner_id_seq', 9, true);


--
-- TOC entry 5082 (class 0 OID 0)
-- Dependencies: 221
-- Name: pets_pet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pets_pet_id_seq', 15, true);


--
-- TOC entry 5083 (class 0 OID 0)
-- Dependencies: 227
-- Name: vaccinations_vaccination_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vaccinations_vaccination_id_seq', 15, true);


--
-- TOC entry 5084 (class 0 OID 0)
-- Dependencies: 225
-- Name: vaccines_vaccine_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vaccines_vaccine_id_seq', 9, true);


--
-- TOC entry 5085 (class 0 OID 0)
-- Dependencies: 223
-- Name: vets_vet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.vets_vet_id_seq', 9, true);


--
-- TOC entry 4888 (class 2606 OID 16823)
-- Name: owners owners_phone_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.owners
    ADD CONSTRAINT owners_phone_key UNIQUE (phone);


--
-- TOC entry 4890 (class 2606 OID 16821)
-- Name: owners owners_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.owners
    ADD CONSTRAINT owners_pkey PRIMARY KEY (owner_id);


--
-- TOC entry 4893 (class 2606 OID 16838)
-- Name: pets pets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pets
    ADD CONSTRAINT pets_pkey PRIMARY KEY (pet_id);


--
-- TOC entry 4906 (class 2606 OID 16886)
-- Name: vaccinations uq_pet_vaccine_date; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vaccinations
    ADD CONSTRAINT uq_pet_vaccine_date UNIQUE (pet_id, vaccine_id, vaccinated_date);


--
-- TOC entry 4908 (class 2606 OID 16884)
-- Name: vaccinations vaccinations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vaccinations
    ADD CONSTRAINT vaccinations_pkey PRIMARY KEY (vaccination_id);


--
-- TOC entry 4899 (class 2606 OID 16870)
-- Name: vaccines vaccines_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vaccines
    ADD CONSTRAINT vaccines_pkey PRIMARY KEY (vaccine_id);


--
-- TOC entry 4901 (class 2606 OID 16872)
-- Name: vaccines vaccines_title_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vaccines
    ADD CONSTRAINT vaccines_title_key UNIQUE (title);


--
-- TOC entry 4895 (class 2606 OID 16857)
-- Name: vets vets_phone_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vets
    ADD CONSTRAINT vets_phone_key UNIQUE (phone);


--
-- TOC entry 4897 (class 2606 OID 16855)
-- Name: vets vets_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vets
    ADD CONSTRAINT vets_pkey PRIMARY KEY (vet_id);


--
-- TOC entry 4891 (class 1259 OID 16902)
-- Name: idx_pets_owner_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pets_owner_id ON public.pets USING btree (owner_id);


--
-- TOC entry 4902 (class 1259 OID 16903)
-- Name: idx_vaccinations_pet_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_vaccinations_pet_id ON public.vaccinations USING btree (pet_id);


--
-- TOC entry 4903 (class 1259 OID 16904)
-- Name: idx_vaccinations_vaccine_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_vaccinations_vaccine_id ON public.vaccinations USING btree (vaccine_id);


--
-- TOC entry 4904 (class 1259 OID 16905)
-- Name: idx_vaccinations_vet_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_vaccinations_vet_id ON public.vaccinations USING btree (vet_id);


--
-- TOC entry 4909 (class 2606 OID 16839)
-- Name: pets pets_owner_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pets
    ADD CONSTRAINT pets_owner_id_fkey FOREIGN KEY (owner_id) REFERENCES public.owners(owner_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4910 (class 2606 OID 16887)
-- Name: vaccinations vaccinations_pet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vaccinations
    ADD CONSTRAINT vaccinations_pet_id_fkey FOREIGN KEY (pet_id) REFERENCES public.pets(pet_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4911 (class 2606 OID 16892)
-- Name: vaccinations vaccinations_vaccine_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vaccinations
    ADD CONSTRAINT vaccinations_vaccine_id_fkey FOREIGN KEY (vaccine_id) REFERENCES public.vaccines(vaccine_id) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4912 (class 2606 OID 16897)
-- Name: vaccinations vaccinations_vet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.vaccinations
    ADD CONSTRAINT vaccinations_vet_id_fkey FOREIGN KEY (vet_id) REFERENCES public.vets(vet_id) ON UPDATE CASCADE ON DELETE RESTRICT;


-- Completed on 2026-12-07 22:57:07

--
-- PostgreSQL database dump complete
--


