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
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    username character varying(22),
    games_played integer,
    best_game integer,
    user_id integer NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

ALTER TABLE public.users ALTER COLUMN user_id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.users_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('nicolaspalarcon', 5, 10, 1);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('pedrito', NULL, NULL, 2);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('juancito', NULL, NULL, 3);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781812714517', NULL, NULL, 4);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781812714516', NULL, NULL, 5);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781812739716', NULL, NULL, 6);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781812739715', NULL, NULL, 7);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781812868221', NULL, NULL, 8);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781812868220', NULL, NULL, 9);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781812923164', NULL, NULL, 10);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781812923163', NULL, NULL, 11);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781813000493', NULL, NULL, 12);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781813000492', NULL, NULL, 13);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781813057163', NULL, NULL, 14);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781813057162', NULL, NULL, 15);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781813067406', NULL, NULL, 16);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781813067405', NULL, NULL, 17);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781813081698', NULL, NULL, 18);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781813081697', NULL, NULL, 19);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781813108714', NULL, NULL, 20);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781813108713', NULL, NULL, 21);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781813228307', NULL, NULL, 22);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781813228306', NULL, NULL, 23);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781813256811', NULL, NULL, 24);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781813256810', NULL, NULL, 25);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('robertito', NULL, NULL, 26);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781823077988', NULL, NULL, 27);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781823077987', NULL, NULL, 28);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781823308852', 2, 718, 30);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781823308853', 5, 65, 29);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781823337551', 2, 676, 32);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781823337552', 5, 351, 31);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781823368227', 2, 321, 34);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781823368228', 5, 105, 33);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781823428093', 2, 389, 36);
INSERT INTO public.users OVERRIDING SYSTEM VALUE VALUES ('user_1781823428094', 5, 158, 35);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 36, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- PostgreSQL database dump complete
--

