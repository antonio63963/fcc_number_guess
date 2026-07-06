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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: games; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.games (
    game_id integer NOT NULL,
    user_id integer,
    guesses integer NOT NULL
);


ALTER TABLE public.games OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.games_game_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.games_game_id_seq OWNER TO freecodecamp;

--
-- Name: games_game_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.games_game_id_seq OWNED BY public.games.game_id;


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
-- Name: games game_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games ALTER COLUMN game_id SET DEFAULT nextval('public.games_game_id_seq'::regclass);


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: games; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.games (game_id, user_id, guesses) FROM stdin;
1	11	0
2	11	0
3	12	0
4	12	0
5	11	0
6	11	0
7	11	0
8	13	0
9	13	0
10	14	0
11	14	0
12	13	0
13	13	0
14	13	0
15	15	0
16	15	0
17	16	0
18	16	0
19	15	0
20	15	0
21	15	0
22	18	813
23	18	822
24	19	17
25	19	452
26	18	804
27	18	377
28	18	884
29	17	11
30	20	970
31	20	611
32	21	1
33	21	573
34	20	588
35	20	940
36	20	198
37	22	150
38	22	754
39	23	456
40	23	507
41	22	778
42	22	852
43	22	390
44	17	8
45	24	636
46	24	547
47	25	217
48	25	41
49	24	176
50	24	147
51	24	999
52	26	967
53	26	89
54	27	361
55	27	147
56	26	34
57	26	557
58	26	272
59	28	336
60	28	216
61	29	982
62	29	503
63	28	124
64	28	711
65	28	642
66	30	254
67	30	577
68	31	888
69	31	51
70	30	460
71	30	852
72	30	496
73	32	567
74	32	763
75	33	165
76	33	535
77	32	975
78	32	666
79	32	469
80	34	335
81	34	827
82	35	29
83	35	768
84	34	588
85	34	535
86	34	804
87	36	1001
88	36	954
89	37	229
90	37	161
91	36	115
92	36	113
93	36	798
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.users (user_id, username) FROM stdin;
1	user_1783326613835
2	user_1783326613834
3	user_1783327638526
4	user_1783327638525
5	user_1783330900310
6	user_1783330900309
7	user_1783330967934
8	user_1783330967933
9	user_1783331282908
10	user_1783331282907
11	user_1783333091571
12	user_1783333091570
13	user_1783333300868
14	user_1783333300867
15	user_1783333363323
16	user_1783333363322
17	Anton
18	user_1783333603456
19	user_1783333603455
20	user_1783333730574
21	user_1783333730573
22	user_1783333804514
23	user_1783333804513
24	user_1783333938672
25	user_1783333938671
26	user_1783334271458
27	user_1783334271457
28	user_1783334341500
29	user_1783334341499
30	user_1783334374063
31	user_1783334374062
32	user_1783334614972
33	user_1783334614971
34	user_1783334799845
35	user_1783334799844
36	user_1783334838489
37	user_1783334838488
\.


--
-- Name: games_game_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.games_game_id_seq', 93, true);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 37, true);


--
-- Name: games games_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_pkey PRIMARY KEY (game_id);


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
-- Name: games games_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.games
    ADD CONSTRAINT games_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(user_id);


--
-- PostgreSQL database dump complete
--

