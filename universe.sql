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
-- Name: comet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.comet (
    comet_id integer NOT NULL,
    name character varying(40) NOT NULL,
    orbital_period_years numeric(8,2) NOT NULL,
    last_perihelion_year integer
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comet_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comet_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comet_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comet_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(40) NOT NULL,
    is_spherical boolean,
    description text,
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
    name character varying(40) NOT NULL,
    diameter_in_kms numeric(8,2),
    planet_id integer,
    orbital_period_days numeric(8,2)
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
    name character varying(40) NOT NULL,
    has_life boolean,
    description text,
    diameter_in_kms numeric(10,2),
    day_length_hours integer,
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
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(40) NOT NULL,
    age_in_millions_of_years integer NOT NULL,
    galaxy_id integer,
    brightness_in_m numeric(6,2) NOT NULL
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
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comet_comet_id_seq'::regclass);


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
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 75.30, 1986);
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 2533.00, 1997);
INSERT INTO public.comet VALUES (3, 'Encke', 3.30, 2023);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', false, 'Barred spiral galaxy that contains the Solar System', 13600);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', false, 'Large spiral galaxy and our nearest big neighbour', 10000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', false, 'Small spiral galaxy in the Local Group', 10000);
INSERT INTO public.galaxy VALUES (4, 'Large Magellanic Cloud', false, 'Irregular dwarf galaxy that orbits the Milky Way', 13000);
INSERT INTO public.galaxy VALUES (5, 'Small Magellanic Cloud', false, 'Dwarf irregular galaxy, a Milky Way satellite', 13000);
INSERT INTO public.galaxy VALUES (6, 'IC 10', false, 'Irregular dwarf galaxy with very active star formation', 10000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3475.00, 3, 27.32);
INSERT INTO public.moon VALUES (2, 'Phobos', 22.00, 3, 0.32);
INSERT INTO public.moon VALUES (3, 'Deimos', 12.00, 4, 1.26);
INSERT INTO public.moon VALUES (4, 'Io', 3643.00, 5, 1.77);
INSERT INTO public.moon VALUES (5, 'Europa', 3122.00, 5, 3.55);
INSERT INTO public.moon VALUES (6, 'Ganymede', 5268.00, 5, 7.15);
INSERT INTO public.moon VALUES (7, 'Callisto', 4821.00, 5, 16.69);
INSERT INTO public.moon VALUES (8, 'Mimas', 396.00, 6, 0.94);
INSERT INTO public.moon VALUES (9, 'Enceladus', 504.00, 6, 1.37);
INSERT INTO public.moon VALUES (10, 'Tethys', 1062.00, 6, 1.89);
INSERT INTO public.moon VALUES (11, 'Dione', 1123.00, 6, 2.74);
INSERT INTO public.moon VALUES (12, 'Rhea', 1527.00, 6, 4.52);
INSERT INTO public.moon VALUES (13, 'Titan', 5150.00, 6, 15.95);
INSERT INTO public.moon VALUES (14, 'Iapetus', 1469.00, 6, 79.32);
INSERT INTO public.moon VALUES (15, 'Miranda', 472.00, 7, 1.41);
INSERT INTO public.moon VALUES (16, 'Ariel', 1158.00, 7, 2.52);
INSERT INTO public.moon VALUES (17, 'Umbriel', 1169.00, 7, 4.14);
INSERT INTO public.moon VALUES (18, 'Titania', 1578.00, 7, 8.71);
INSERT INTO public.moon VALUES (19, 'Oberon', 1523.00, 7, 13.46);
INSERT INTO public.moon VALUES (20, 'Triton', 2702.00, 8, 5.88);
INSERT INTO public.moon VALUES (21, 'Nereid', 340.00, 8, 360.14);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', false, 'Smallest planet, closest to the Sun', 4879.00, 1408, 1);
INSERT INTO public.planet VALUES (2, 'Venus', false, 'Hottest planet, thick CO2 atmosphere', 12104.00, 5832, 1);
INSERT INTO public.planet VALUES (3, 'Earth', true, 'The only known planet with life, our planet', 12742.00, 24, 1);
INSERT INTO public.planet VALUES (4, 'Mars', false, 'Cold red desert planet', 6779.00, 25, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', false, 'Largest planet in the solar system, a gas giant', 139820.00, 10, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', false, 'Gas giant with a large ring system', 116460.00, 11, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', false, 'Ice giant that rotates on its side', 50724.00, 17, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', false, 'Farthest planet in the solar system, windy ice giant', 49244.00, 16, 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', false, 'Rocky exoplanet in the habitable zone', 14000.00, NULL, 2);
INSERT INTO public.planet VALUES (10, 'TRAPPIST-1b', false, 'Innermost planet of the TRAPPIST-1 system', 14200.00, NULL, 3);
INSERT INTO public.planet VALUES (11, 'TRAPPIST-1e', false, 'Rocky planet in the habitable zone', 11700.00, NULL, 3);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1f', false, 'Rocky planet in the habitable zone', 13300.00, NULL, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 4600, 1, -26.74);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 4850, 1, 11.13);
INSERT INTO public.star VALUES (3, 'TRAPPIST-1', 7600, 1, 18.80);
INSERT INTO public.star VALUES (4, 'V1', 50, 2, 19.00);
INSERT INTO public.star VALUES (5, 'M33 X-7', 3, 3, 19.00);
INSERT INTO public.star VALUES (6, 'R136a1', 1, 4, 12.80);
INSERT INTO public.star VALUES (7, 'HD 5980', 3, 5, 11.30);
INSERT INTO public.star VALUES (8, 'IC 10 X-1', 5, 6, 20.00);


--
-- Name: comet_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comet_comet_id_seq', 3, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 21, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 8, true);


--
-- Name: comet comet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_key UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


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

