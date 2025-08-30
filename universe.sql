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
    name character varying,
    galaxy_type text NOT NULL,
    description text,
    distance_from_earth numeric(10,0) NOT NULL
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
    name character varying NOT NULL,
    description text,
    is_spherical boolean,
    age_in_millions_of_years integer,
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
    name character varying,
    planet_type text NOT NULL,
    description text,
    has_life boolean,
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
    name character varying,
    description text,
    age_in_millions_of_years integer,
    distance_from_earth numeric(10,0) NOT NULL,
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star_galaxy (
    star_id integer NOT NULL,
    galaxy_id integer NOT NULL,
    role character varying,
    star_galaxy_id integer NOT NULL,
    name character varying
);


ALTER TABLE public.star_galaxy OWNER TO freecodecamp;

--
-- Name: star_galaxy_star_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_galaxy_star_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_galaxy_star_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: star_galaxy_star_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_galaxy_star_galaxy_id_seq OWNED BY public.star_galaxy.star_galaxy_id;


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
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Name: star_galaxy star_galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_galaxy ALTER COLUMN star_galaxy_id SET DEFAULT nextval('public.star_galaxy_star_galaxy_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 'Our home galaxy, containing the Solar System', 0);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 'Nearest major galaxy to the Milky Way', 2537000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 'Small spiral galaxy in the Local Group', 3000000);
INSERT INTO public.galaxy VALUES (4, 'Sombrero', 'Elliptical', 'Bright central bulge with a dust lane', 29000000);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 'Interacting grand-design spiral galaxy', 23000000);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 'Irregular', 'Satellite galaxy of the Milky Way', 163000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 'Earth’s only natural satellite', true, 4500, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', 'One of Mars’ moons', false, 4500, 2);
INSERT INTO public.moon VALUES (3, 'Deimos', 'Smaller moon of Mars', false, 4500, 2);
INSERT INTO public.moon VALUES (4, 'Io', 'Most volcanic moon of Jupiter', true, 4500, 3);
INSERT INTO public.moon VALUES (5, 'Europa', 'Icy moon with subsurface ocean', true, 4500, 3);
INSERT INTO public.moon VALUES (6, 'Ganymede', 'Largest moon in Solar System', true, 4500, 3);
INSERT INTO public.moon VALUES (7, 'Callisto', 'Heavily cratered moon of Jupiter', true, 4500, 3);
INSERT INTO public.moon VALUES (8, 'Titan', 'Largest moon of Saturn, has thick atmosphere', true, 4500, 4);
INSERT INTO public.moon VALUES (9, 'Enceladus', 'Icy moon with water geysers', true, 4500, 4);
INSERT INTO public.moon VALUES (10, 'Mimas', 'Known as the “Death Star moon”', true, 4500, 4);
INSERT INTO public.moon VALUES (11, 'Triton', 'Largest moon of Neptune, retrograde orbit', true, 4500, 11);
INSERT INTO public.moon VALUES (12, 'Oberon', 'One of Uranus’ largest moons', true, 4500, 12);
INSERT INTO public.moon VALUES (13, 'Titania', 'Largest moon of Uranus', true, 4500, 12);
INSERT INTO public.moon VALUES (14, 'Miranda', 'Uranus moon with unusual surface', true, 4500, 12);
INSERT INTO public.moon VALUES (15, 'Charon', 'Pluto’s largest moon', true, 4500, 2);
INSERT INTO public.moon VALUES (16, 'Kepler-22b I', 'Hypothetical moon of Kepler-22b', false, 2000, 6);
INSERT INTO public.moon VALUES (17, 'Proxima b I', 'Hypothetical exomoon of Proxima b', false, 2000, 5);
INSERT INTO public.moon VALUES (18, 'Gliese 581g I', 'Possible exomoon of Gliese 581g', false, 2000, 7);
INSERT INTO public.moon VALUES (19, 'HD 209458 b I', 'Exomoon orbiting HD 209458 b', false, 1000, 8);
INSERT INTO public.moon VALUES (20, '55 Cancri e I', 'Exomoon orbiting 55 Cancri e', false, 1000, 9);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'Terrestrial', 'Our home planet', true, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 'Terrestrial', 'Known as the Red Planet', false, 1);
INSERT INTO public.planet VALUES (3, 'Jupiter', 'Gas Giant', 'Largest planet in Solar System', false, 1);
INSERT INTO public.planet VALUES (4, 'Saturn', 'Gas Giant', 'Famous for its rings', false, 1);
INSERT INTO public.planet VALUES (5, 'Proxima b', 'Exoplanet', 'Orbits Proxima Centauri', false, 5);
INSERT INTO public.planet VALUES (6, 'Kepler-22b', 'Exoplanet', 'First known transiting planet in habitable zone', true, 5);
INSERT INTO public.planet VALUES (7, 'Gliese 581g', 'Exoplanet', 'Candidate potentially habitable planet', true, 5);
INSERT INTO public.planet VALUES (8, 'HD 209458 b', 'Gas Giant', 'First transiting exoplanet discovered', false, 6);
INSERT INTO public.planet VALUES (9, '55 Cancri e', 'Super-Earth', 'Carbon-rich exoplanet', false, 6);
INSERT INTO public.planet VALUES (10, 'Kepler-442b', 'Exoplanet', 'Potentially habitable exoplanet', true, 6);
INSERT INTO public.planet VALUES (11, 'Neptune', 'Ice Giant', 'Furthest known planet in Solar System', false, 1);
INSERT INTO public.planet VALUES (12, 'Uranus', 'Ice Giant', 'Rotates on its side', false, 1);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'The central star of the Solar System', 4600, 0, 1);
INSERT INTO public.star VALUES (2, 'Sirius', 'The brightest star in the night sky', 242, 9, 2);
INSERT INTO public.star VALUES (3, 'Betelgeuse', 'A red supergiant star in Orion', 10, 642, 3);
INSERT INTO public.star VALUES (4, 'Rigel', 'A blue supergiant in Orion constellation', 8, 860, 3);
INSERT INTO public.star VALUES (5, 'Proxima Centauri', 'Closest known star to the Sun', 4500, 4, 2);
INSERT INTO public.star VALUES (6, 'Vega', 'Bright star in the Lyra constellation', 455, 25, 4);


--
-- Data for Name: star_galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star_galaxy VALUES (1, 1, 'Native star of the Milky Way', 1, NULL);
INSERT INTO public.star_galaxy VALUES (2, 1, 'Brightest star in Milky Way sky', 2, NULL);
INSERT INTO public.star_galaxy VALUES (3, 1, 'Red supergiant in Orion, Milky Way', 3, NULL);
INSERT INTO public.star_galaxy VALUES (4, 1, 'Blue supergiant in Orion, Milky Way', 4, NULL);
INSERT INTO public.star_galaxy VALUES (5, 2, 'Closest star, part of Andromeda system', 5, NULL);
INSERT INTO public.star_galaxy VALUES (6, 3, 'Star in Triangulum Galaxy', 6, NULL);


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
-- Name: star_galaxy_star_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_galaxy_star_galaxy_id_seq', 6, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star_galaxy star_galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_galaxy
    ADD CONSTRAINT star_galaxy_pkey PRIMARY KEY (star_galaxy_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy unique_galaxy_galaxy_id; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxy_galaxy_id UNIQUE (galaxy_id);


--
-- Name: moon unique_moon_moon_id; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT unique_moon_moon_id UNIQUE (moon_id);


--
-- Name: planet unique_planet_planet_id; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT unique_planet_planet_id UNIQUE (planet_id);


--
-- Name: star_galaxy unique_star_galaxy_role; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_galaxy
    ADD CONSTRAINT unique_star_galaxy_role UNIQUE (role);


--
-- Name: star unique_star_star_id; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT unique_star_star_id UNIQUE (star_id);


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
-- Name: star_galaxy star_galaxy_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_galaxy
    ADD CONSTRAINT star_galaxy_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- Name: star_galaxy star_galaxy_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_galaxy
    ADD CONSTRAINT star_galaxy_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

