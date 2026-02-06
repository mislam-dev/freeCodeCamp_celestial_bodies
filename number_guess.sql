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

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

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
-- Name: games_played; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games_played (
    game_played_id integer NOT NULL,
    user_id integer NOT NULL,
    count integer NOT NULL
);


ALTER TABLE public.games_played OWNER TO freecodecamp;

--
-- Name: games_played_game_played_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_played_game_played_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_played_game_played_id_seq OWNER TO freecodecamp;

--
-- Name: games_played_game_played_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_played_game_played_id_seq OWNED BY public.games_played.game_played_id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: games_played game_played_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games_played ALTER COLUMN game_played_id SET DEFAULT nextval('public.games_played_game_played_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games_played; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.games_played VALUES (19, 17, 11912);
INSERT INTO public.games_played VALUES (20, 17, 27929);
INSERT INTO public.games_played VALUES (21, 17, 18026);
INSERT INTO public.games_played VALUES (22, 17, 15884);
INSERT INTO public.games_played VALUES (23, 17, 7382);
INSERT INTO public.games_played VALUES (24, 20, 1868);
INSERT INTO public.games_played VALUES (25, 21, 10420);
INSERT INTO public.games_played VALUES (26, 21, 3953);
INSERT INTO public.games_played VALUES (27, 20, 25984);
INSERT INTO public.games_played VALUES (28, 22, 4);
INSERT INTO public.games_played VALUES (29, 24, 16274);
INSERT INTO public.games_played VALUES (30, 24, 13160);
INSERT INTO public.games_played VALUES (31, 25, 2738);
INSERT INTO public.games_played VALUES (32, 25, 3947);
INSERT INTO public.games_played VALUES (33, 24, 22029);
INSERT INTO public.games_played VALUES (34, 24, 6256);
INSERT INTO public.games_played VALUES (35, 24, 25430);
INSERT INTO public.games_played VALUES (36, 26, 24);
INSERT INTO public.games_played VALUES (37, 26, 682);
INSERT INTO public.games_played VALUES (38, 27, 549);
INSERT INTO public.games_played VALUES (39, 27, 654);
INSERT INTO public.games_played VALUES (40, 26, 203);
INSERT INTO public.games_played VALUES (41, 26, 421);
INSERT INTO public.games_played VALUES (42, 26, 548);
INSERT INTO public.games_played VALUES (43, 28, 980);
INSERT INTO public.games_played VALUES (44, 28, 600);
INSERT INTO public.games_played VALUES (45, 29, 956);
INSERT INTO public.games_played VALUES (46, 29, 586);
INSERT INTO public.games_played VALUES (47, 28, 617);
INSERT INTO public.games_played VALUES (48, 28, 931);
INSERT INTO public.games_played VALUES (49, 28, 146);
INSERT INTO public.games_played VALUES (50, 30, 1);
INSERT INTO public.games_played VALUES (51, 30, 1);
INSERT INTO public.games_played VALUES (52, 31, 1);
INSERT INTO public.games_played VALUES (53, 31, 1);
INSERT INTO public.games_played VALUES (54, 30, 1);
INSERT INTO public.games_played VALUES (55, 30, 1);
INSERT INTO public.games_played VALUES (56, 30, 1);
INSERT INTO public.games_played VALUES (57, 36, 26);
INSERT INTO public.games_played VALUES (58, 36, 526);
INSERT INTO public.games_played VALUES (59, 37, 910);
INSERT INTO public.games_played VALUES (60, 37, 531);
INSERT INTO public.games_played VALUES (61, 36, 192);
INSERT INTO public.games_played VALUES (62, 36, 755);
INSERT INTO public.games_played VALUES (63, 36, 833);
INSERT INTO public.games_played VALUES (64, 38, 593);
INSERT INTO public.games_played VALUES (65, 38, 217);
INSERT INTO public.games_played VALUES (66, 39, 428);
INSERT INTO public.games_played VALUES (67, 39, 749);
INSERT INTO public.games_played VALUES (68, 38, 809);
INSERT INTO public.games_played VALUES (69, 38, 705);
INSERT INTO public.games_played VALUES (70, 38, 35);
INSERT INTO public.games_played VALUES (71, 40, 440);
INSERT INTO public.games_played VALUES (72, 40, 515);
INSERT INTO public.games_played VALUES (73, 41, 737);
INSERT INTO public.games_played VALUES (74, 41, 799);
INSERT INTO public.games_played VALUES (75, 40, 976);
INSERT INTO public.games_played VALUES (76, 40, 790);
INSERT INTO public.games_played VALUES (77, 40, 730);
INSERT INTO public.games_played VALUES (78, 42, 411);
INSERT INTO public.games_played VALUES (79, 42, 735);
INSERT INTO public.games_played VALUES (80, 43, 324);
INSERT INTO public.games_played VALUES (81, 43, 679);
INSERT INTO public.games_played VALUES (82, 42, 28);
INSERT INTO public.games_played VALUES (83, 42, 327);
INSERT INTO public.games_played VALUES (84, 42, 905);
INSERT INTO public.games_played VALUES (85, 44, 199);
INSERT INTO public.games_played VALUES (86, 44, 623);
INSERT INTO public.games_played VALUES (87, 45, 864);
INSERT INTO public.games_played VALUES (88, 45, 258);
INSERT INTO public.games_played VALUES (89, 44, 385);
INSERT INTO public.games_played VALUES (90, 44, 85);
INSERT INTO public.games_played VALUES (91, 44, 410);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (17, 'user_1770388987954');
INSERT INTO public.users VALUES (18, 'user_1770388987953');
INSERT INTO public.users VALUES (19, 'test');
INSERT INTO public.users VALUES (20, 'user_1770389155665');
INSERT INTO public.users VALUES (21, 'user_1770389155664');
INSERT INTO public.users VALUES (22, 'tern');
INSERT INTO public.users VALUES (23, 'teste');
INSERT INTO public.users VALUES (24, 'user_1770389829007');
INSERT INTO public.users VALUES (25, 'user_1770389829006');
INSERT INTO public.users VALUES (26, 'user_1770390134369');
INSERT INTO public.users VALUES (27, 'user_1770390134368');
INSERT INTO public.users VALUES (28, 'user_1770390240232');
INSERT INTO public.users VALUES (29, 'user_1770390240231');
INSERT INTO public.users VALUES (30, 'user_1770390445031');
INSERT INTO public.users VALUES (31, 'user_1770390445030');
INSERT INTO public.users VALUES (32, 'user_1770390488958');
INSERT INTO public.users VALUES (33, 'user_1770390488957');
INSERT INTO public.users VALUES (34, 'user_1770390500111');
INSERT INTO public.users VALUES (35, 'user_1770390500110');
INSERT INTO public.users VALUES (36, 'user_1770390517062');
INSERT INTO public.users VALUES (37, 'user_1770390517061');
INSERT INTO public.users VALUES (38, 'user_1770390552013');
INSERT INTO public.users VALUES (39, 'user_1770390552012');
INSERT INTO public.users VALUES (40, 'user_1770390662139');
INSERT INTO public.users VALUES (41, 'user_1770390662138');
INSERT INTO public.users VALUES (42, 'user_1770390713548');
INSERT INTO public.users VALUES (43, 'user_1770390713547');
INSERT INTO public.users VALUES (44, 'user_1770390729050');
INSERT INTO public.users VALUES (45, 'user_1770390729049');


--
-- Name: games_played_game_played_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_played_game_played_id_seq', 91, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 45, true);


--
-- Name: games_played games_played_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games_played
    ADD CONSTRAINT games_played_pkey PRIMARY KEY (game_played_id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- Name: games_played games_played_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games_played
    ADD CONSTRAINT games_played_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

