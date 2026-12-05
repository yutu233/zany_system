--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    diameter_km numeric(9,2),
    weight_t integer,
    is_observed boolean
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_primary_key_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_primary_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_primary_key_seq OWNER TO freecodecamp;

--
-- Name: galaxy_primary_key_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_primary_key_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    diameter_km numeric(9,2),
    weight_t integer,
    is_observed boolean,
    planet_id integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_primary_key_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_primary_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_primary_key_seq OWNER TO freecodecamp;

--
-- Name: moon_primary_key_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_primary_key_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    diameter_km numeric(9,2),
    weight_t integer,
    is_observed boolean,
    star_id integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_primary_key_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_primary_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_primary_key_seq OWNER TO freecodecamp;

--
-- Name: planet_primary_key_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_primary_key_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    diameter_km numeric(9,2),
    weight_t integer,
    is_observed boolean,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_primary_key_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_primary_key_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_primary_key_seq OWNER TO freecodecamp;

--
-- Name: star_primary_key_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_primary_key_seq OWNED BY public.star.star_id;


--
-- Name: universes; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.universes (
    universes_id integer NOT NULL,
    name character varying(100) NOT NULL,
    is_exist boolean DEFAULT false,
    description text DEFAULT 'none'::text
);


ALTER TABLE public.universes OWNER TO freecodecamp;

--
-- Name: universes_universe_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.universes_universe_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.universes_universe_id_seq OWNER TO freecodecamp;

--
-- Name: universes_universe_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.universes_universe_id_seq OWNED BY public.universes.universes_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_primary_key_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_primary_key_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_primary_key_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_primary_key_seq'::regclass);


--
-- Name: universes universes_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.universes ALTER COLUMN universes_id SET DEFAULT nextval('public.universes_universe_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Solar System', 5876954.44, 10000, true);
INSERT INTO public.galaxy VALUES (2, 'galaxy_1', 1234567.89, 123, false);
INSERT INTO public.galaxy VALUES (3, 'galaxy_2', 1234567.89, 234, false);
INSERT INTO public.galaxy VALUES (4, 'galaxy_3', 1234567.89, 123, false);
INSERT INTO public.galaxy VALUES (5, 'galaxy_4', 1234567.89, 234, false);
INSERT INTO public.galaxy VALUES (6, 'galaxy_6', 1234567.89, 123, false);
INSERT INTO public.galaxy VALUES (7, 'galaxy_5', 1234567.89, 234, false);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'moon', 1234567.89, 100000, true, 1);
INSERT INTO public.moon VALUES (2, 'moon_1', 1234567.89, 123, false, 1);
INSERT INTO public.moon VALUES (3, 'moon_2', 1234567.89, 234, false, 1);
INSERT INTO public.moon VALUES (4, 'moon_3', 1234567.89, 123, false, 1);
INSERT INTO public.moon VALUES (5, 'moon_4', 1234567.89, 234, false, 1);
INSERT INTO public.moon VALUES (6, 'moon_5', 1234567.89, 234, false, 1);
INSERT INTO public.moon VALUES (7, 'moon_6', 1234567.89, 234, false, 1);
INSERT INTO public.moon VALUES (8, 'moon_7', 1234567.89, 234, false, 1);
INSERT INTO public.moon VALUES (9, 'moon_8', 1234567.89, 234, false, 1);
INSERT INTO public.moon VALUES (10, 'moon_9', 1234567.89, 234, false, 1);
INSERT INTO public.moon VALUES (11, 'moon_10', 1234567.89, 234, false, 1);
INSERT INTO public.moon VALUES (12, 'moon_11', 1234567.89, 234, false, 1);
INSERT INTO public.moon VALUES (13, 'moon_12', 1234567.89, 234, false, 1);
INSERT INTO public.moon VALUES (14, 'moon_13', 1234567.89, 234, false, 1);
INSERT INTO public.moon VALUES (15, 'moon_14', 1234567.89, 234, false, 1);
INSERT INTO public.moon VALUES (16, 'moon_15', 1234567.89, 234, false, 1);
INSERT INTO public.moon VALUES (17, 'moon_16', 1234567.89, 234, false, 1);
INSERT INTO public.moon VALUES (18, 'moon_17', 1234567.89, 234, false, 1);
INSERT INTO public.moon VALUES (19, 'moon_18', 1234567.89, 234, false, 1);
INSERT INTO public.moon VALUES (20, 'moon_19', 1234567.89, 234, false, 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'earth', 1234567.89, 100000, true, 1);
INSERT INTO public.planet VALUES (2, 'planet_1', 1234567.89, 123, false, 1);
INSERT INTO public.planet VALUES (3, 'planet_2', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (4, 'planet_3', 1234567.89, 123, false, 1);
INSERT INTO public.planet VALUES (5, 'planet_4', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (6, 'planet_5', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (7, 'planet_6', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (8, 'planet_7', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (9, 'planet_8', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (10, 'planet_9', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (11, 'planet_10', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (12, 'planet_11', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (13, 'moon_3', 1234567.89, 123, false, 1);
INSERT INTO public.planet VALUES (14, 'moon_4', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (15, 'moon_5', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (16, 'moon_6', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (17, 'moon_7', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (18, 'moon_8', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (19, 'moon_9', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (20, 'moon_10', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (21, 'moon_11', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (22, 'moon_12', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (23, 'moon_13', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (24, 'moon_14', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (25, 'moon_15', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (26, 'moon_16', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (27, 'moon_17', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (28, 'moon_18', 1234567.89, 234, false, 1);
INSERT INTO public.planet VALUES (29, 'moon_19', 1234567.89, 234, false, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'sun', 1234567.89, 100000, true, 1);
INSERT INTO public.star VALUES (2, 'star_1', 1234567.89, 123, false, 1);
INSERT INTO public.star VALUES (3, 'star_2', 1234567.89, 234, false, 1);
INSERT INTO public.star VALUES (4, 'star_3', 1234567.89, 123, false, 1);
INSERT INTO public.star VALUES (5, 'star_4', 1234567.89, 234, false, 1);
INSERT INTO public.star VALUES (6, 'star_6', 1234567.89, 123, false, 1);
INSERT INTO public.star VALUES (7, 'star_5', 1234567.89, 234, false, 1);


--
-- Data for Name: universes; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.universes VALUES (1, 'galaxy_1', false, 'none');
INSERT INTO public.universes VALUES (2, 'universe_2', false, 'none');
INSERT INTO public.universes VALUES (3, 'universe_1', false, 'none');


--
-- Name: galaxy_primary_key_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_primary_key_seq', 7, true);


--
-- Name: moon_primary_key_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_primary_key_seq', 20, true);


--
-- Name: planet_primary_key_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_primary_key_seq', 29, true);


--
-- Name: star_primary_key_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_primary_key_seq', 7, true);


--
-- Name: universes_universe_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.universes_universe_id_seq', 3, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: universes universes_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.universes
    ADD CONSTRAINT universes_name_key UNIQUE (name);


--
-- Name: universes universes_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.universes
    ADD CONSTRAINT universes_pkey PRIMARY KEY (universes_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

