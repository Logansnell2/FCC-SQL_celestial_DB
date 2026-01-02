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
    name character varying(30) NOT NULL,
    description text,
    type character varying(30),
    galaxy_size_in_light_years numeric(10,1),
    distance_from_earth_in_light_years integer,
    age_in_millions_of_years integer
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
    name character varying(30) NOT NULL,
    is_spherical boolean,
    has_water boolean,
    description text,
    distance_from_earth numeric(10,1),
    distance_from_home_planet integer,
    size integer,
    planet_id integer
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
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(30) NOT NULL,
    in_habitable_zone boolean,
    is_spherical boolean,
    description text,
    distance_from_earth numeric(10,1),
    distance_from_home_star_in_millions_of_km integer,
    size_in_millions_of_km integer,
    star_id integer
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
-- Name: rover; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.rover (
    rover_id integer NOT NULL,
    name character varying(30) NOT NULL,
    planet_id integer,
    agency_in_charge character varying(30),
    what_its_doing text
);


ALTER TABLE public.rover OWNER TO freecodecamp;

--
-- Name: rover_rover_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.rover_rover_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rover_rover_id_seq OWNER TO freecodecamp;

--
-- Name: rover_rover_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.rover_rover_id_seq OWNED BY public.rover.rover_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30) NOT NULL,
    galaxy_id integer,
    color text NOT NULL,
    distance_from_earth_in_light_years numeric(10,1),
    size_in_millions_of_km integer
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
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: rover rover_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rover ALTER COLUMN rover_id SET DEFAULT nextval('public.rover_rover_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Messier 87', 'Massive galaxy at the center of Virgo Cluster', 'Giant Elliptical', 240000.0, 53500000, 13200);
INSERT INTO public.galaxy VALUES (2, 'Sombrero Galaxy', 'Bright galaxy with promenent dust lane resembling a Sombrero hat', 'lenticular', 50000.0, 31000000, 13000);
INSERT INTO public.galaxy VALUES (3, 'Large Magellanic Cloud', 'Satellite Galaxy of the Milky Way', 'Irregular Dwarf', 14000.0, 163000, 13000);
INSERT INTO public.galaxy VALUES (4, 'Triangulum Galaxy', 'Third largest member of the local group galaxys', 'Spiral', 60000.0, 2730000, 13000);
INSERT INTO public.galaxy VALUES (5, 'Andromeda Galaxy', 'Nearest large galaxy to the Milky Way', 'Spiral', 220000.0, 2540000, 13500);
INSERT INTO public.galaxy VALUES (6, 'Milky Way', 'Our home galaxy containing our Solar System', 'Barred Spiral', 110000.0, 0, 13600);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (2, 'Moon', true, true, 'Earths only natual satellite', 0.0, 0, 0, 2);
INSERT INTO public.moon VALUES (3, 'Phobos', false, false, 'Mars tiny inner moon with irregular shape', 0.0, 0, 0, 3);
INSERT INTO public.moon VALUES (4, 'Deimos', false, false, 'Mars small outer moon', 0.0, 0, 0, 3);
INSERT INTO public.moon VALUES (5, 'Io', true, false, 'Jupiters volcanic moon', 0.0, 0, 0, 14);
INSERT INTO public.moon VALUES (6, 'Europa', true, true, 'Jupiters icy moon, high habitility intrest', 0.0, 1, 0, 14);
INSERT INTO public.moon VALUES (7, 'Ganymede', true, true, 'Largest moon in the solar system', 0.0, 1, 0, 14);
INSERT INTO public.moon VALUES (8, 'Callisto', true, true, 'jupiters heavily cratered moon', 0.0, 2, 0, 14);
INSERT INTO public.moon VALUES (11, 'Proxima centauri b-1', true, true, 'Candidate exomoon of Proxima Centauri b', 4.2, 0, 0, 11);
INSERT INTO public.moon VALUES (12, 'Proxima centauri b-2', true, false, 'Small rocky exomoon', 4.2, 0, 0, 11);
INSERT INTO public.moon VALUES (13, 'TRAPPIST-1 e-1', true, true, 'moon around TRAPPIST-1 e', 39.6, 0, 0, 6);
INSERT INTO public.moon VALUES (14, 'TRAPPIST-1 f-1', true, false, 'moon around TRAPPIST-1 f', 39.6, 0, 0, 7);
INSERT INTO public.moon VALUES (15, 'TRAPPIST-1 g-1', true, true, 'moon around TRAPPIST-1 g', 39.6, 0, 0, 8);
INSERT INTO public.moon VALUES (16, 'TRAPPIST-1 d-1', true, true, 'moon around TRAPPIST-1 d', 39.6, 0, 0, 10);
INSERT INTO public.moon VALUES (17, 'Kepler-186 f-1', true, true, 'moon around Kepler-186 f', 580.0, 0, 0, 9);
INSERT INTO public.moon VALUES (18, 'Kepler-186 f-2', true, false, 'Rocky moon around Kepler-186 f', 580.0, 0, 0, 9);
INSERT INTO public.moon VALUES (19, 'Kepler-186 f-3', true, true, 'Icy moon around Kepler-186 f', 580.0, 0, 0, 9);
INSERT INTO public.moon VALUES (20, 'Kepler-186 f-4', true, true, 'Small rocky moon around Kepler-186 f', 580.0, 0, 0, 9);
INSERT INTO public.moon VALUES (1, 'Titan', true, true, 'Saturns large nitrogen rich moon', 0.0, 1, 0, 15);
INSERT INTO public.moon VALUES (9, 'Enceladus', true, true, 'Small icy Saturn moon', 0.0, 0, 0, 15);
INSERT INTO public.moon VALUES (10, 'Triton', true, true, 'Neptunes retrograde moon', 0.0, 0, 0, 16);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (2, 'Earth', true, true, 'Rocky terrestrial planet with liquid water and life', 0.0, 150, 0, 4);
INSERT INTO public.planet VALUES (3, 'Mars', false, true, 'Cold desert planet, once had liquid water ', 0.0, 228, 0, 4);
INSERT INTO public.planet VALUES (4, 'Venus', false, true, 'Hot, rocky planet with thick CO2 atmosphere', 0.0, 108, 0, 4);
INSERT INTO public.planet VALUES (5, 'Proxima Centauri b', true, true, 'Rocky exoplanet in habitable zone', 4.2, 8, 0, 5);
INSERT INTO public.planet VALUES (6, 'Trappist-1 e', true, true, 'Earth-sized rocky planet, strong habitability candidate', 39.6, 5, 0, 6);
INSERT INTO public.planet VALUES (7, 'Trappist-1 f', true, true, 'Cold rocky planet, may support water', 39.6, 6, 0, 6);
INSERT INTO public.planet VALUES (8, 'Trappist-1 g', true, true, 'Large rocky planet with dense atmosphere', 39.6, 7, 0, 6);
INSERT INTO public.planet VALUES (9, 'Kepler-186 f', true, true, 'First earth sized planet found in habitable zone', 580.0, 52, 0, 7);
INSERT INTO public.planet VALUES (10, 'Trappist-1 d', true, true, 'Rocky planet near habitable zone', 39.6, 3, 0, 6);
INSERT INTO public.planet VALUES (11, 'Proxima centuri b', true, true, 'Rocky planet in habitable zone, earth sized', 4.2, 8, 0, 5);
INSERT INTO public.planet VALUES (12, 'Proxima centuri d', false, true, 'Super-Earth farther out', 4.2, 1480, 0, 5);
INSERT INTO public.planet VALUES (13, 'Mercury', false, true, 'Smallest innermost planet, very hot during the day', 0.0, 58, 0, 4);
INSERT INTO public.planet VALUES (14, 'Jupiter', false, true, 'Gas giant, largest planet in solar system', 0.0, 779, 0, 4);
INSERT INTO public.planet VALUES (15, 'Saturn', false, true, 'Gas giant, Famous for its rings', 1500.0, 1433, 0, 4);
INSERT INTO public.planet VALUES (16, 'Neptune', false, true, 'Ice giant, deep blue in color', 4500.0, 4503, 0, 4);


--
-- Data for Name: rover; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.rover VALUES (1, 'Mars Reconnaissance Orbiter', 3, 'NASA', 'Orbital maping of surface and climate, relays data for mars missions');
INSERT INTO public.rover VALUES (2, 'Mars Express', 3, 'ESA', 'Orbutal observations of surface and atmosphere and subsurface via radar');
INSERT INTO public.rover VALUES (3, 'ExoMars Trace Gas Orbiter', 3, 'ESA & NASA', 'Studies tarce gasses in the Martian Atmosphere ');
INSERT INTO public.rover VALUES (4, 'Perseverance Rover', 3, 'NASA', 'Rover Exploring Jezero Crater for past life signs and geology');
INSERT INTO public.rover VALUES (5, 'Curiosity Rover', 3, 'NASA', 'Ongoing surface science on gale crater');
INSERT INTO public.rover VALUES (6, 'Juno', 14, 'NASA', 'Orbiting Jupiter to study its composition, interior and rings');
INSERT INTO public.rover VALUES (7, 'BepiColombo', 13, 'ESA & JAXA', 'En route to Mercury with multiple flybysm will enter orbit in late 2026');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'S Doradus', 3, 'Blue-White', 16300.0, 260);
INSERT INTO public.star VALUES (2, 'AE Andromedae', 5, 'Blue-White', 2540000.0, 140);
INSERT INTO public.star VALUES (3, 'Romanos Star', 4, 'Blue-White', 2730000.0, 100);
INSERT INTO public.star VALUES (4, 'Sun', 6, 'Yellow', 0.0, 1);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 6, 'Red', 4.2, 0);
INSERT INTO public.star VALUES (6, 'TRAPPIST-1', 6, 'Red', 39.6, 0);
INSERT INTO public.star VALUES (7, 'Kepler-186', 6, 'Red', 580.0, 1);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 16, true);


--
-- Name: rover_rover_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.rover_rover_id_seq', 7, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 7, true);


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
-- Name: rover rover_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rover
    ADD CONSTRAINT rover_name_key UNIQUE (name);


--
-- Name: rover rover_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rover
    ADD CONSTRAINT rover_pkey PRIMARY KEY (rover_id);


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
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: rover rover_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rover
    ADD CONSTRAINT rover_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

