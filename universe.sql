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
    name character varying(16) NOT NULL,
    star_id integer,
    category character varying(16),
    diameter_in_km integer,
    orbit_in_year integer,
    description text
);


ALTER TABLE public.comet OWNER TO freecodecamp;

--
-- Name: comets_comet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.comets_comet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.comets_comet_id_seq OWNER TO freecodecamp;

--
-- Name: comets_comet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.comets_comet_id_seq OWNED BY public.comet.comet_id;


--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(30) NOT NULL,
    type character varying(13),
    diameter_in_thousand_light_year integer,
    is_active boolean NOT NULL,
    description text,
    age_in_billion_years numeric(3,1),
    has_disk boolean,
    has_bulge boolean,
    has_halo boolean,
    CONSTRAINT galaxies_type_check CHECK (((type)::text = ANY ((ARRAY['Spiral'::character varying, 'Elliptical'::character varying, 'Barred Spiral'::character varying, 'Irregular'::character varying])::text[])))
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxies_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxies_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxies_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxies_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxies_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(16) NOT NULL,
    planet_id integer,
    category character varying(16),
    diameter_in_k_km numeric(4,2),
    mass_relative_to_moon numeric(4,2),
    distance_to_planet_in_k_km integer,
    description text
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moons_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moons_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moons_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moons_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moons_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(20) NOT NULL,
    star_id integer,
    category character varying(20),
    diameter_in_k_km integer,
    mass_in_earth_mass numeric(6,2),
    distance_from_star_in_au numeric(4,1),
    description text
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planets_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planets_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planets_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planets_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planets_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(20) NOT NULL,
    galaxy_id integer,
    spectral_type character varying(8),
    luminosity_class character varying(16),
    mass_in_solar_mass numeric(3,1),
    age_stage character varying(12),
    description text NOT NULL,
    distance_from_sun_in_light_year integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: stars_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.stars_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.stars_star_id_seq OWNER TO freecodecamp;

--
-- Name: stars_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.stars_star_id_seq OWNED BY public.star.star_id;


--
-- Name: comet comet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet ALTER COLUMN comet_id SET DEFAULT nextval('public.comets_comet_id_seq'::regclass);


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxies_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moons_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planets_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.stars_star_id_seq'::regclass);


--
-- Data for Name: comet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.comet VALUES (1, 'Halley', 1, 'Periodic', 11, 76, 'Most famous comet, visible to the naked eye every 75 to 76 years');
INSERT INTO public.comet VALUES (2, 'Encke', 1, 'Periodic', 5, 3, 'Shortest orbital period of any known comet');
INSERT INTO public.comet VALUES (3, 'Hale-Bopp', 1, 'Non-periodic', 74, 2500, 'Extremely bright Great Comet of 1997');
INSERT INTO public.comet VALUES (4, 'Swift-Tuttle', 1, 'Periodic', 26, 133, 'Parent body of the Perseid meteor shower');


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Barred Spiral', 110, true, 'Our home galaxy, containing the sun', 13.6, true, true, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Barred Spiral', 186, true, 'Nearest large spiral, colliding with Milky way', 11.0, true, true, true);
INSERT INTO public.galaxy VALUES (3, 'Large Magellanic Cloud', 'Irregular', 32, true, 'Nearest satellite galaxy, rich in gas', 13.5, false, false, true);
INSERT INTO public.galaxy VALUES (4, 'Triangulum', 'Spiral', 60, true, 'Faint spiral, visible to naked eye', 11.5, true, false, false);
INSERT INTO public.galaxy VALUES (5, 'Whirlpool', 'Spiral', 88, true, 'Famous for interacting with companion NGC 5195', 11.0, true, true, true);
INSERT INTO public.galaxy VALUES (6, 'Sombrero', 'Spiral', 75, true, 'Prototype of Sa galaxies; bright core', 1.0, true, true, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Moon', 3, 'Rocky', 3.47, 1.00, 384, 'Only natural satellite of Earth, heavily cratered, moderates Earth s wobble');
INSERT INTO public.moon VALUES (2, 'Phobos', 4, 'Rubble Pile', 0.02, 0.00, 9, 'Closest moon to its planet in the solar system, orbit is decaying');
INSERT INTO public.moon VALUES (3, 'Deimos', 4, 'Rubble Pile', 0.01, 0.00, 23, 'Small, dark, outer moon of Mars');
INSERT INTO public.moon VALUES (4, 'Io', 5, 'Volcanic', 3.64, 1.21, 422, 'Most geologically active body in solar system, extreme volcanic activity');
INSERT INTO public.moon VALUES (5, 'Europa', 5, 'Icy Ocean', 3.12, 0.65, 671, 'Smoothest surface in solar system, holds a subsurface liquid water ocean');
INSERT INTO public.moon VALUES (6, 'Ganymede', 5, 'Icy', 5.26, 2.01, 1070, 'Largest moon in solar system -larger than Mercury- posses a magnetosphere');
INSERT INTO public.moon VALUES (7, 'Callisto', 5, 'Icy', 4.82, 1.46, 1883, 'Heavily cratered, old and icy surface, likely has subsurface ocean');
INSERT INTO public.moon VALUES (8, 'Amalthea', 5, 'Inner/Irreg', 0.17, 0.00, 181, 'Reddest object in solar system; orbits inside Io s orbit');
INSERT INTO public.moon VALUES (9, 'Mimas', 6, 'Icy', 0.40, 0.00, 185, 'Smallest known spherical moon, features massive Hershcel crater');
INSERT INTO public.moon VALUES (10, 'Enceladus', 6, 'Icy/Ocean', 0.50, 0.00, 238, 'Active cryovolcanism (geysers) shooting water ice from subsurface ocean');
INSERT INTO public.moon VALUES (11, 'Tethys', 6, 'Icy', 1.06, 0.01, 295, 'Features a large canyon, Ithaca Chasma, and huge impact basin');
INSERT INTO public.moon VALUES (12, 'Dione', 6, 'Icy', 1.12, 0.02, 377, 'Dense, icy moon, potential subsurface ocean, shows wispy terrain');
INSERT INTO public.moon VALUES (13, 'Rhea', 6, 'Icy', 1.53, 0.03, 527, 'Second largest Saturn Moon, heavily cratered with some bright streaks');
INSERT INTO public.moon VALUES (14, 'Titan', 6, 'Icy/Atmos', 5.15, 1.83, 1222, 'Only moon with thick atmosphere (nitrogen); surface seas of liquid methane');
INSERT INTO public.moon VALUES (15, 'Iapetus', 6, 'Icy/Two-Tone', 1.47, 0.03, 3561, 'Yin-yang moon, one side very dark, other very bright, has equatorial ridge');
INSERT INTO public.moon VALUES (16, 'Miranda', 7, 'Icy', 0.47, 0.00, 130, 'Features some of the highest cliffs in the solar system, chaotic terrain');
INSERT INTO public.moon VALUES (17, 'Ariel', 7, 'Icy', 1.16, 0.02, 191, 'Brightest surface of Uranus moons, heavily faulted and cratered');
INSERT INTO public.moon VALUES (18, 'Umbiel', 7, 'Icy', 1.17, 0.02, 266, 'Dark, cratered icy moon, second least dense major Uranian moon');
INSERT INTO public.moon VALUES (19, 'Titania', 7, 'Icy', 1.58, 0.05, 436, 'Largest moon of Uranus, large faults and deep valleys on surface');
INSERT INTO public.moon VALUES (20, 'Tiron', 8, 'Icy/Capture', 2.71, 0.29, 355, 'Largest moon of Neptune, orbits backwords, active geysers');


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', 1, 'Terrestrial', 5, 0.06, 0.4, 'Smallest planet, heavily cratered, no atmosphere');
INSERT INTO public.planet VALUES (2, 'Venus', 1, 'Terrestrial', 12, 0.80, 0.7, 'Similar size to Earth, scorching, thick toxic atmosphere');
INSERT INTO public.planet VALUES (3, 'Earth', 1, 'Terrestrial', 13, 1.00, 1.0, 'Rocky planet with liquid water, supporting life');
INSERT INTO public.planet VALUES (4, 'Mars', 1, 'Terrestrial', 7, 0.10, 1.5, 'Red Planet, cold, thin atmosphere, rocky surface');
INSERT INTO public.planet VALUES (5, 'Jupiter', 1, 'Gas Giant', 140, 317.80, 5.2, 'Largest planet in solar system, mostly hydrogen and helium, has rings');
INSERT INTO public.planet VALUES (6, 'Saturn', 1, 'Gas Giant', 116, 95.20, 9.5, 'Known for spectacular icy rings, second largest planet');
INSERT INTO public.planet VALUES (7, 'Uranis', 1, 'Ice Giant', 51, 14.50, 19.2, 'Rotates on its side, cold and icy, third largest');
INSERT INTO public.planet VALUES (8, 'Neptune', 1, 'Ice Giant', 49, 17.10, 30.0, 'Farthest planet, dark, cold, and whipped by supersonic winds');
INSERT INTO public.planet VALUES (9, 'Proxima Centauri b', 8, 'Super-Earth', 1, 1.07, 0.0, 'Closest exoplanet to Earth, potential for a rocky surface');
INSERT INTO public.planet VALUES (10, 'Trappist-1e', 9, 'Terrestrial', 1, 0.69, 0.0, 'Rocky, Earth-sized world in the habitable zone of its star');
INSERT INTO public.planet VALUES (11, 'WASP-12b', 10, 'Hot Jupiter', 2, 1.40, 0.0, 'Ultra-hot, puff gas giant in a death spiral, distroted into an egg shape');
INSERT INTO public.planet VALUES (12, 'KELT-9b', 11, 'Hot Jupiter', 2, 2.88, 0.0, 'Hottest known exoplanet, hotter than many stars');
INSERT INTO public.planet VALUES (13, '51 Pegasi b', 12, 'Hot Jupiter', 1, 0.47, 0.1, 'First exoplanet discovered around a main-sequence star');
INSERT INTO public.planet VALUES (14, 'Gliese 436 b', 13, 'Hot Neptune', 4, 22.20, 0.0, 'A warm Neptune like planet with a large extended hydrogen/helium stmosphere');
INSERT INTO public.planet VALUES (15, 'Kepler-10c', 14, 'Mega-Earth', 2, 7.37, 0.2, 'A rocky planet with a mass much highter than typical super-Earths');
INSERT INTO public.planet VALUES (16, 'HD 189733b', 15, 'Hot Jupiter', 1, 1.13, 0.0, 'Famous for its deep blue color, caused by silicate rain in its atmosphere');
INSERT INTO public.planet VALUES (17, 'Kepler-16b', 16, 'Circumbinary', 1, 105.00, 0.7, 'Tatooine planet orbiting two stars');
INSERT INTO public.planet VALUES (18, 'GJ1214b', 17, 'Mini-Neptune', 3, 6.55, 0.0, 'Super Earth/Mini Neptune with a thick steamy atmosphere');


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 1, 'G2', 'Main-Sequence', 1.0, 'Middle-aged', 'The closest star, a yellow dwarf essential for life on Earth', 0);
INSERT INTO public.star VALUES (2, 'Sirius A', 1, 'A1', 'Main-Sequence', 2.0, 'Young', 'The brightest star in thenight sky, a white main-sequence star', 9);
INSERT INTO public.star VALUES (3, 'Canopus', 1, 'A9', 'Supergiant', 8.0, 'Mid/Old', 'Second brightest star, a bright white-yellow supergiant', 550);
INSERT INTO public.star VALUES (4, 'Rigel', 1, 'B8', 'Supergiant', 20.0, 'Young', 'Blue-white supergiant, part of Orion, very hot and massive', 860);
INSERT INTO public.star VALUES (5, 'Betelgeuse', 1, 'M1-M2', 'Red Supergiant', 16.0, 'Very Old', 'Massive red star in Orion nearing the end of its life', 310);
INSERT INTO public.star VALUES (6, 'Arcturus', 1, 'K1', 'Red Giant', 1.0, 'Old', 'A bright orange giant, one of the closest giants to the Sun', 4);
INSERT INTO public.star VALUES (7, 'Vega', 1, 'A0', 'Main-Sequance', 2.1, 'Young', 'A bright, white and fast-rotating star', 365);
INSERT INTO public.star VALUES (8, 'Proxima Centauri', 1, 'M5.5Ve', 'Main Sequence', 0.1, 'Old', 'Nearest star to Sun, flare star', 4);
INSERT INTO public.star VALUES (9, 'Trappist-1', 1, 'M8.0V', 'Red Dwarf', 0.1, 'Old', 'Ultracool dwarf, 7 earth-sized planets', 41);
INSERT INTO public.star VALUES (10, 'WASP-12', 1, 'G0', 'Dwarf', 1.4, 'Young', 'Yellow dwarf with a rapidly mass-losing hot jupiter', 1);
INSERT INTO public.star VALUES (11, 'Kelt-9', 1, 'A0/B9.5', 'Dwarf', 2.1, 'Young', 'Hot, massive A-type star with an ultrahot Jupiter', 676);
INSERT INTO public.star VALUES (12, '51 Pegasi', 1, 'G5V', 'SubGiant', 1.1, 'Old', 'Sun-like star, first confirmed to host an exoplanet', 51);
INSERT INTO public.star VALUES (13, 'Glease 436', 1, 'M2.5V', 'Dwarf', 0.4, 'Very Old', 'Red dwarf with a hot Neptune, burning ice planet', 32);
INSERT INTO public.star VALUES (14, 'Kepler-10', 1, 'G2V', 'Dwarf', 0.9, 'Very Old', 'G-type star, hosting the first confirmed rocky exoplanet', 607);
INSERT INTO public.star VALUES (15, 'HD 189733', 1, 'K1.5V', 'Dwarf', 0.8, 'Young', 'Orange dwarf with a deep blue hot Jupiter -silicate rain-', 65);
INSERT INTO public.star VALUES (16, 'Kepler-16', 1, 'KV+MV', 'Binary', 0.7, 'Young', 'Eclipsing binary (orange + red dwarf) with circumbinary planet', 245);
INSERT INTO public.star VALUES (17, 'GJ1214', 1, 'M4.5', 'Dwarf', 0.2, 'Old', 'Dim M-dwarf hosts a waterworld surper-Earth candidate', 48);


--
-- Name: comets_comet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.comets_comet_id_seq', 4, true);


--
-- Name: galaxies_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxies_galaxy_id_seq', 6, true);


--
-- Name: moons_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moons_moon_id_seq', 20, true);


--
-- Name: planets_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planets_planet_id_seq', 18, true);


--
-- Name: stars_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.stars_star_id_seq', 17, true);


--
-- Name: comet comets_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comets_name_key UNIQUE (name);


--
-- Name: comet comets_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comets_pkey PRIMARY KEY (comet_id);


--
-- Name: galaxy galaxies_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxies_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moons_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moons_name_key UNIQUE (name);


--
-- Name: moon moons_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moons_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planets_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planets_name_key UNIQUE (name);


--
-- Name: planet planets_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planets_pkey PRIMARY KEY (planet_id);


--
-- Name: star stars_name_unique; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT stars_name_unique UNIQUE (name);


--
-- Name: star stars_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT stars_pkey PRIMARY KEY (star_id);


--
-- Name: galaxy unique_galaxies_name; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT unique_galaxies_name UNIQUE (name);


--
-- Name: comet comets_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.comet
    ADD CONSTRAINT comets_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: moon moons_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moons_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planets_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planets_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star stars_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT stars_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

