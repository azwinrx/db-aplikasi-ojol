--
-- PostgreSQL database dump
--

\restrict dGVi2iiUeYgGMBGHRnjFeaqaiJdf2gXwQaYHiWAcbBXrjiECmCJ9dz0QPhAnNlX

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.1

-- Started on 2025-12-06 20:47:19

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 860 (class 1247 OID 16850)
-- Name: order_status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.order_status AS ENUM (
    'pending',
    'ongoing',
    'completed',
    'cancelled'
);


ALTER TYPE public.order_status OWNER TO postgres;

--
-- TOC entry 857 (class 1247 OID 16843)
-- Name: user_role; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.user_role AS ENUM (
    'admin',
    'customer',
    'driver'
);


ALTER TYPE public.user_role OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 222 (class 1259 OID 16877)
-- Name: orders; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.orders (
    id integer NOT NULL,
    customer_id integer NOT NULL,
    driver_id integer,
    pickup_location character varying(100) NOT NULL,
    dropoff_location character varying(100) NOT NULL,
    price numeric(10,2),
    status public.order_status DEFAULT 'pending'::public.order_status,
    order_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    completed_at timestamp without time zone
);


ALTER TABLE public.orders OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16876)
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_id_seq OWNER TO postgres;

--
-- TOC entry 5050 (class 0 OID 0)
-- Dependencies: 221
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- TOC entry 224 (class 1259 OID 16900)
-- Name: user_logs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.user_logs (
    id integer NOT NULL,
    user_id integer NOT NULL,
    action character varying(20),
    log_time timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.user_logs OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16899)
-- Name: user_logs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.user_logs_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.user_logs_id_seq OWNER TO postgres;

--
-- TOC entry 5051 (class 0 OID 0)
-- Dependencies: 223
-- Name: user_logs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.user_logs_id_seq OWNED BY public.user_logs.id;


--
-- TOC entry 220 (class 1259 OID 16860)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    password character varying(255) NOT NULL,
    role public.user_role NOT NULL,
    is_logged_in boolean DEFAULT false,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16859)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 5052 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4876 (class 2604 OID 16880)
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- TOC entry 4879 (class 2604 OID 16903)
-- Name: user_logs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_logs ALTER COLUMN id SET DEFAULT nextval('public.user_logs_id_seq'::regclass);


--
-- TOC entry 4872 (class 2604 OID 16863)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 5042 (class 0 OID 16877)
-- Dependencies: 222
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.orders (id, customer_id, driver_id, pickup_location, dropoff_location, price, status, order_time, completed_at) FROM stdin;
1	2	5	Stasiun Tebet	Kuningan	15000.00	completed	2024-01-10 08:00:00	2024-01-10 08:30:00
2	2	6	Kuningan	Stasiun Tebet	15000.00	completed	2024-01-10 17:00:00	2024-01-10 17:40:00
3	3	5	Grand Indonesia	Sudirman	12000.00	completed	2024-01-12 12:00:00	2024-01-12 12:20:00
4	3	5	Stasiun Tebet	Kokas	14000.00	completed	2024-02-05 10:00:00	2024-02-05 10:25:00
5	3	5	Kokas	Stasiun Tebet	14000.00	completed	2024-02-05 16:00:00	2024-02-05 16:30:00
6	2	7	Senayan	Blok M	18000.00	cancelled	2024-02-22 13:00:00	\N
7	4	6	Stasiun Tebet	Sudirman	15000.00	completed	2024-03-01 07:30:00	2024-03-01 08:00:00
8	2	6	Monas	Gambir	10000.00	completed	2024-03-02 09:00:00	2024-03-02 09:15:00
9	3	5	Kemang	Pejaten	15000.00	completed	2024-03-05 20:00:00	2024-03-05 20:30:00
\.


--
-- TOC entry 5044 (class 0 OID 16900)
-- Dependencies: 224
-- Data for Name: user_logs; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.user_logs (id, user_id, action, log_time) FROM stdin;
1	2	login	2024-01-10 07:55:00
2	5	login	2024-01-10 07:00:00
3	2	logout	2024-01-10 09:00:00
\.


--
-- TOC entry 5040 (class 0 OID 16860)
-- Dependencies: 220
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, name, email, password, role, is_logged_in, created_at, updated_at) FROM stdin;
1	Admin Lumo	admin@lumo.com	pass1	admin	t	2025-12-06 20:12:28.758432	2025-12-06 20:12:28.758432
2	Budi Santoso	budi@mail.com	pass2	customer	f	2025-12-06 20:12:28.758432	2025-12-06 20:12:28.758432
3	Siti Aminah	siti@mail.com	pass3	customer	t	2025-12-06 20:12:28.758432	2025-12-06 20:12:28.758432
4	Andi Wijaya	andi@mail.com	pass4	customer	f	2025-12-06 20:12:28.758432	2025-12-06 20:12:28.758432
5	Driver Asep	asep@ojek.com	pass5	driver	t	2025-12-06 20:12:28.758432	2025-12-06 20:12:28.758432
6	Driver Ujang	ujang@ojek.com	pass6	driver	t	2025-12-06 20:12:28.758432	2025-12-06 20:12:28.758432
7	Driver Joko	joko@ojek.com	pass7	driver	f	2025-12-06 20:12:28.758432	2025-12-06 20:12:28.758432
\.


--
-- TOC entry 5053 (class 0 OID 0)
-- Dependencies: 221
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.orders_id_seq', 9, true);


--
-- TOC entry 5054 (class 0 OID 0)
-- Dependencies: 223
-- Name: user_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.user_logs_id_seq', 3, true);


--
-- TOC entry 5055 (class 0 OID 0)
-- Dependencies: 219
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 7, true);


--
-- TOC entry 4886 (class 2606 OID 16888)
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- TOC entry 4888 (class 2606 OID 16908)
-- Name: user_logs user_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_logs
    ADD CONSTRAINT user_logs_pkey PRIMARY KEY (id);


--
-- TOC entry 4882 (class 2606 OID 16875)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 4884 (class 2606 OID 16873)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4889 (class 2606 OID 16889)
-- Name: orders fk_customer; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES public.users(id);


--
-- TOC entry 4890 (class 2606 OID 16894)
-- Name: orders fk_driver; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT fk_driver FOREIGN KEY (driver_id) REFERENCES public.users(id);


--
-- TOC entry 4891 (class 2606 OID 16909)
-- Name: user_logs fk_user_logs; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.user_logs
    ADD CONSTRAINT fk_user_logs FOREIGN KEY (user_id) REFERENCES public.users(id);


-- Completed on 2025-12-06 20:47:19

--
-- PostgreSQL database dump complete
--

\unrestrict dGVi2iiUeYgGMBGHRnjFeaqaiJdf2gXwQaYHiWAcbBXrjiECmCJ9dz0QPhAnNlX

