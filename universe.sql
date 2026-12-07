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
    name character varying(50) NOT NULL,
    description text,
    is_periodic boolean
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
    name character varying(50) NOT NULL,
    description text,
    age_in_millions_of_years integer,
    galaxy_types text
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
    name character varying(50) NOT NULL,
    description text,
    is_spherical boolean,
    distance_from_earth numeric,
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
    name character varying(50) NOT NULL,
    description text,
    has_life boolean,
    is_spherical boolean,
    age_in_millions_of_years integer,
    planet_types text,
    distance_from_earth numeric,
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
    name character varying(50) NOT NULL,
    description text,
    is_spherical boolean,
    age_in_millions_of_years integer,
    distance_from_earth numeric,
    galaxy_id integer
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

INSERT INTO public.comet VALUES (1, 'Halley', 'Famous short-period comet, visible from Earth every 75–76 years', true);
INSERT INTO public.comet VALUES (2, 'Hale-Bopp', 'Long-period comet with a very bright appearance', true);
INSERT INTO public.comet VALUES (3, 'NEOWISE', 'Long-period comet discovered by NEOWISE mission', true);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Our home galaxy', 13600, 'Spiral');
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Large nearby spiral galaxy', 10000, 'Spiral');
INSERT INTO public.galaxy VALUES (3, 'NGC 6744', 'Large spiral galaxy', 11000, 'Spiral');
INSERT INTO public.galaxy VALUES (4, 'M82', 'Starburst irregular galaxy', 6000, 'Irregular');
INSERT INTO public.galaxy VALUES (5, 'M81', 'Bright spiral galaxy', 10500, 'Spiral');
INSERT INTO public.galaxy VALUES (6, 'NGC 5846', 'Giant elliptical galaxy', 13000, 'Elliptical');


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth’s only natural satellite, covered with craters', true, 0.000000384, 1);
INSERT INTO public.moon VALUES (2, 'Io', 'Jupiter’s volcanic moon with active lava flows', true, 628.3, 5);
INSERT INTO public.moon VALUES (3, 'Europa', 'Jupiter’s icy moon with a subsurface ocean', true, 628.3, 5);
INSERT INTO public.moon VALUES (4, 'Ganymede', 'Largest moon in the solar system, belongs to Jupiter', true, 628.3, 5);
INSERT INTO public.moon VALUES (5, 'Callisto', 'Heavily cratered Galilean moon of Jupiter', true, 628.3, 5);
INSERT INTO public.moon VALUES (6, 'Titan', 'Saturn’s largest moon with dense atmosphere and methane lakes', true, 1270, 6);
INSERT INTO public.moon VALUES (7, 'Enceladus', 'Saturn’s small icy moon with water plumes', true, 1270, 6);
INSERT INTO public.moon VALUES (8, 'Mimas', 'Saturn’s moon with a large Herschel crater', true, 1270, 6);
INSERT INTO public.moon VALUES (9, 'Rhea', 'Second largest moon of Saturn', true, 1270, 6);
INSERT INTO public.moon VALUES (10, 'Dione', 'Saturn’s icy moon with bright linear cliffs', true, 1270, 6);
INSERT INTO public.moon VALUES (11, 'Tethys', 'Saturn’s moon with a huge valley system', true, 1270, 6);
INSERT INTO public.moon VALUES (12, 'Iapetus', 'Saturn’s two-tone colored moon', true, 1270, 6);
INSERT INTO public.moon VALUES (13, 'Oberon', 'Uranus’s second largest moon with dark surface', true, 2720, 7);
INSERT INTO public.moon VALUES (14, 'Titania', 'Largest moon of Uranus', true, 2720, 7);
INSERT INTO public.moon VALUES (15, 'Umbriel', 'Dark and heavily cratered moon of Uranus', true, 2720, 7);
INSERT INTO public.moon VALUES (16, 'Ariel', 'Uranus’s bright icy moon with geological activity', true, 2720, 7);
INSERT INTO public.moon VALUES (17, 'Miranda', 'Uranus’s small moon with extreme terrain', true, 2720, 7);
INSERT INTO public.moon VALUES (18, 'Triton', 'Neptune’s largest retrograde orbiting moon with geysers', true, 4350, 8);
INSERT INTO public.moon VALUES (19, 'Proteus', 'Neptune’s large irregular shaped inner moon', false, 4350, 8);
INSERT INTO public.moon VALUES (20, 'Nereid', 'Neptune’s distant moon with highly eccentric orbit', false, 4350, 8);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'The only known planet with life', true, true, 4540, 'Terrestrial', 0.0000000158, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 'Red planet with thin atmosphere', false, true, 4600, 'Terrestrial', 0.0000228, 1);
INSERT INTO public.planet VALUES (3, 'Venus', 'Hottest planet in the solar system', false, true, 4600, 'Terrestrial', 0.0000108, 1);
INSERT INTO public.planet VALUES (4, 'Mercury', 'Smallest terrestrial planet', false, true, 4600, 'Terrestrial', 0.0000058, 1);
INSERT INTO public.planet VALUES (5, 'Jupiter', 'Largest gas giant', false, true, 4570, 'Gas giant', 0.000778, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Planet with prominent rings', false, true, 4570, 'Gas giant', 0.00143, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice giant with tilted axis', false, true, 4570, 'Ice giant', 0.00287, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Farthest solar system planet', false, true, 4570, 'Ice giant', 0.0045, 1);
INSERT INTO public.planet VALUES (9, 'Proxima b', 'Exoplanet orbiting Proxima Centauri', false, true, 4850, 'Terrestrial', 4.24, 5);
INSERT INTO public.planet VALUES (10, 'Alpha Centauri Bb', 'Rocky exoplanet near Alpha Centauri', false, true, 4800, 'Terrestrial', 4.37, 3);
INSERT INTO public.planet VALUES (11, '51 Pegasi b', 'First discovered hot Jupiter', false, true, 6000, 'Gas giant', 50.6, 3);
INSERT INTO public.planet VALUES (12, 'Kepler-22b', 'Potentially habitable super-Earth', false, true, 4000, 'Super-Earth', 620, 3);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'Yellow dwarf star in the Milky Way', true, 4600, 0.0000158, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'Brightest star in Earth sky', true, 240, 8.6, 1);
INSERT INTO public.star VALUES (3, 'Vega', 'Bright blue-white main-sequence star', true, 455, 25, 1);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'Red supergiant in Orion', true, 8, 640, 1);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 'Closest star to the Sun', true, 4850, 4.24, 1);
INSERT INTO public.star VALUES (6, 'Rigel', 'Blue supergiant in Orion', true, 8, 860, 1);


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

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: comet comet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_name_unique UNIQUE (name);


--
-- Name: comet comet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comet_pkey PRIMARY KEY (comet_id);


--
-- Name: galaxy galaxy_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_unique UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_unique UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_unique UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_unique UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star fk_star_galaxy; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT fk_star_galaxy FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: moon moon_planet_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_fk FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_fk; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_fk FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

