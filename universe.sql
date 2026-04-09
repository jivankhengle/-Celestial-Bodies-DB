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
    galaxy_type character varying(50) NOT NULL,
    description text,
    has_life boolean NOT NULL,
    number_of_stars integer NOT NULL,
    age_in_billions numeric(6,2) NOT NULL
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(100) NOT NULL,
    planet_id integer NOT NULL,
    radius_km numeric(10,2) NOT NULL,
    has_atmosphere boolean NOT NULL,
    surface_description text NOT NULL,
    orbital_period_days integer NOT NULL
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: nebula; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.nebula (
    nebula_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    nebula_type character varying(50) NOT NULL,
    is_visible boolean NOT NULL,
    distance_light_years numeric(12,2) NOT NULL,
    notes text
);


ALTER TABLE public.nebula OWNER TO freecodecamp;

--
-- Name: nebula_nebula_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.nebula_nebula_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.nebula_nebula_id_seq OWNER TO freecodecamp;

--
-- Name: nebula_nebula_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.nebula_nebula_id_seq OWNED BY public.nebula.nebula_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    planet_type character varying(50) NOT NULL,
    distance_from_earth numeric(12,2) NOT NULL,
    is_habitable boolean NOT NULL,
    population integer NOT NULL
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    spectral_type character varying(20) NOT NULL,
    mass numeric(8,4) NOT NULL,
    has_planets boolean NOT NULL,
    age_millions integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: nebula nebula_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula ALTER COLUMN nebula_id SET DEFAULT nextval('public.nebula_nebula_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 'Our home galaxy with a barred spiral structure.', true, 250000000, 13.51);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 'A nearby spiral galaxy on a collision course with the Milky Way.', false, 1000000000, 10.34);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 'A smaller spiral galaxy in the Local Group.', false, 40000000, 12.00);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Spiral', 'A galaxy with a very bright nucleus and a prominent dust lane.', false, 80000000, 9.85);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 'A classic spiral galaxy with strong arms and active star formation.', false, 160000000, 12.70);
INSERT INTO public.galaxy VALUES (6, 'Cartwheel', 'Ring', 'A ring galaxy formed by a collision with a companion.', false, 100000000, 0.50);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', 1, 1737.10, true, 'Earth''s only natural satellite.', 27);
INSERT INTO public.moon VALUES (2, 'Phobos', 2, 11.27, false, 'Small, irregular moon of Mars.', 0);
INSERT INTO public.moon VALUES (3, 'Deimos', 2, 6.20, false, 'Mars'' outer moon with a smooth surface.', 1);
INSERT INTO public.moon VALUES (4, 'Charon', 8, 606.00, false, 'Large moon orbiting a dwarf planet in the outer system.', 6);
INSERT INTO public.moon VALUES (5, 'Nix', 8, 49.80, false, 'Small icy moon with a dark surface.', 25);
INSERT INTO public.moon VALUES (6, 'Kerberos', 8, 12.00, false, 'Tiny fragment-like moon.', 32);
INSERT INTO public.moon VALUES (7, 'Styx', 8, 5.00, false, 'Minute resonant moon.', 20);
INSERT INTO public.moon VALUES (8, 'Europa', 1, 1560.80, true, 'Icy moon with subsurface oceans.', 3);
INSERT INTO public.moon VALUES (9, 'Ganymede', 1, 2634.10, true, 'Largest moon in the solar system.', 7);
INSERT INTO public.moon VALUES (10, 'Callisto', 1, 2410.30, false, 'Heavily cratered outer moon.', 17);
INSERT INTO public.moon VALUES (11, 'Titan', 1, 2576.00, true, 'Thick nitrogen atmosphere and methane lakes.', 16);
INSERT INTO public.moon VALUES (12, 'Enceladus', 1, 252.10, false, 'Ice geysers erupting from the surface.', 33);
INSERT INTO public.moon VALUES (13, 'Io', 1, 1821.60, false, 'Volcanically active moon of Jupiter.', 1);
INSERT INTO public.moon VALUES (14, 'Phobetor', 4, 1900.00, false, 'Rocky exomoon orbiting a nearby world.', 12);
INSERT INTO public.moon VALUES (15, 'Aurora', 4, 2100.00, true, 'Blue-tinged atmosphere with auroras.', 24);
INSERT INTO public.moon VALUES (16, 'Tethys', 3, 1066.00, false, 'Icy moon orbiting a giant star world.', 45);
INSERT INTO public.moon VALUES (17, 'Dione', 3, 1123.00, false, 'Smooth, cratered ancient surface.', 35);
INSERT INTO public.moon VALUES (18, 'Rhea', 3, 1527.00, false, 'Saturn-like moon with wispy rings.', 45);
INSERT INTO public.moon VALUES (19, 'Mimas', 3, 198.00, false, 'Small moon with a giant impact crater.', 23);
INSERT INTO public.moon VALUES (20, 'Hyperion', 3, 270.00, false, 'Odd, sponge-like surface structure.', 21);


--
-- Data for Name: nebula; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.nebula VALUES (1, 'Orion Nebula', 1, 'Diffuse', true, 1344.00, 'Bright nebula in the Milky Way visible to the naked eye.');
INSERT INTO public.nebula VALUES (2, 'Eagle Nebula', 1, 'Emission', true, 7000.00, 'Well-known for its Pillars of Creation.');
INSERT INTO public.nebula VALUES (3, 'Cartwheel Cloud', 6, 'Ring', false, 5000000.00, 'Dusty ring structure from a past collision.');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 1, 'Terrestrial', 0.00, true, 800000000);
INSERT INTO public.planet VALUES (2, 'Mars', 1, 'Terrestrial', 0.00, false, 0);
INSERT INTO public.planet VALUES (3, 'Venus', 1, 'Terrestrial', 0.00, false, 0);
INSERT INTO public.planet VALUES (4, 'Proxima b', 2, 'Terrestrial', 4.24, false, 0);
INSERT INTO public.planet VALUES (5, 'Kepler-22b', 4, 'Super-Earth', 620.00, false, 0);
INSERT INTO public.planet VALUES (6, 'Rigel-2b', 3, 'Gas Giant', 860.00, false, 0);
INSERT INTO public.planet VALUES (7, 'Sirius-1b', 6, 'Ice Giant', 8.60, false, 0);
INSERT INTO public.planet VALUES (8, 'Vega-3', 4, 'Desert', 25.04, false, 0);
INSERT INTO public.planet VALUES (9, 'Andromeda Prime', 2, 'Terrestrial', 2500000.00, false, 0);
INSERT INTO public.planet VALUES (10, 'Sombrero IX', 5, 'Gas Giant', 3000000.00, false, 0);
INSERT INTO public.planet VALUES (11, 'Whirlpool IV', 6, 'Habitable', 2300000.00, false, 0);
INSERT INTO public.planet VALUES (12, 'Cartwheel One', 6, 'Rocky', 5000000.00, false, 0);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G2V', 1.0000, true, 4600);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 1, 'M5V', 0.1221, true, 4500);
INSERT INTO public.star VALUES (3, 'Rigel', 2, 'B8Ia', 21.0000, true, 8000);
INSERT INTO public.star VALUES (4, 'Vega', 3, 'A0V', 2.1350, true, 455);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 4, 'M2Iab', 18.0000, false, 10000);
INSERT INTO public.star VALUES (6, 'Sirius', 5, 'A1V', 2.0630, true, 242);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: nebula_nebula_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.nebula_nebula_id_seq', 3, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: nebula nebula_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula
    ADD CONSTRAINT nebula_name_key UNIQUE (name);


--
-- Name: nebula nebula_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula
    ADD CONSTRAINT nebula_pkey PRIMARY KEY (nebula_id);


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
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: nebula nebula_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.nebula
    ADD CONSTRAINT nebula_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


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

