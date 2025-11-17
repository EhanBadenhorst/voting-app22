--
-- PostgreSQL database dump
--

\restrict 2eMI1IQDYHNKINh5nTi108acikeoHxmQ7iZ7bCUKoPK9TbmzhFulNwES4DJx7Lg

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

-- Started on 2025-11-12 15:09:07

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 221 (class 1259 OID 16574)
-- Name: lecturers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.lecturers (
    id character varying(13) NOT NULL,
    first_name character varying(50),
    gender character(1),
    initials character varying(10),
    middle_name character varying(50),
    nationality character varying(50) DEFAULT 'RSA'::character varying,
    password character varying(100),
    employee_no character varying(20),
    surname character varying(50),
    cell_no character varying(20),
    subject character varying(100),
    department character varying(100),
    email character varying(100)
);


ALTER TABLE public.lecturers OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16502)
-- Name: students; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.students (
    id character varying(255) NOT NULL,
    first_name character varying(255) NOT NULL,
    gender character varying(255),
    initials character varying(255),
    middle_name character varying(255),
    nationality character varying(255),
    password character varying(255) NOT NULL,
    student_no character varying(255) NOT NULL,
    surname character varying(255) NOT NULL,
    cell_no character varying,
    subject character varying(100)
);


ALTER TABLE public.students OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16501)
-- Name: students_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.students_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.students_id_seq OWNER TO postgres;

--
-- TOC entry 5023 (class 0 OID 0)
-- Dependencies: 219
-- Name: students_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.students_id_seq OWNED BY public.students.id;


--
-- TOC entry 4860 (class 2604 OID 16517)
-- Name: students id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students ALTER COLUMN id SET DEFAULT nextval('public.students_id_seq'::regclass);


--
-- TOC entry 5017 (class 0 OID 16574)
-- Dependencies: 221
-- Data for Name: lecturers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.lecturers (id, first_name, gender, initials, middle_name, nationality, password, employee_no, surname, cell_no, subject, department, email) FROM stdin;
6702151234567	David	M	DP	P.	RSA	DataSci2024!	EMP001	Van der Merwe	082-101-2020	Data Science	School for Data Science and Computational Thinking	d.vandermerwe@university.ac.za
7205102345678	Sarah	F	SJ	J.	RSA	MedPass123!	EMP002	Johnson	083-202-3030	Medicine	Medicine and Health Sciences	s.johnson@university.ac.za
6807083456789	Michael	M	MB	B.	RSA	Eng1n33r!	EMP003	Botha	084-303-4040	Engineering	Engineering	m.botha@university.ac.za
7508124567890	Patricia	F	PC	C.	RSA	L@w2024Secure	EMP004	Clark	076-404-5050	Law	Law	p.clark@university.ac.za
7103035678901	Robert	M	RW	W.	RSA	Econ0m1cs!	EMP005	Williams	081-505-6060	Economics	Economic and Management Sciences	r.williams@university.ac.za
7306156789012	Jennifer	F	JB	B.	RSA	CompSci2024!	EMP006	Brown	072-606-7070	Computer Science	Science	j.brown@university.ac.za
6904207890123	Thomas	M	TG	G.	RSA	Psych0l0gy!	EMP007	Green	074-707-8080	Psychology	Arts and Social Sciences	t.green@university.ac.za
7409018901234	Colonel	M	CS	S.	RSA	M1l1tary2024	EMP008	Smith	079-808-9090	Military Sciences	Military Sciences	c.smith@university.ac.za
7607049012345	Elizabeth	F	ED	D.	RSA	Agr1culture!	EMP009	Davis	060-909-0101	Agriculture	AgriSciences	e.davis@university.ac.za
7802070123456	Richard	M	RM	M.	RSA	Bus1nessMgt!	EMP010	Miller	061-010-1111	Business Management	Economic and Management Sciences	r.miller@university.ac.za
7005091234567	Susan	F	SW	W.	RSA	B10t3ch2024!	EMP011	Wilson	063-111-1212	Biotechnology	Science	s.wilson@university.ac.za
7701122345678	Andrew	M	AJ	J.	RSA	MechEng2024!	EMP012	Jones	064-121-1313	Mechanical Engineering	Engineering	a.jones@university.ac.za
7208143456789	Reverend	M	RT	T.	RSA	Th30l0gy2024	EMP013	Taylor	065-131-1414	Theology	Theology	r.taylor@university.ac.za
7906174567890	Christopher	M	CL	L.	RSA	F1n@nce2024!	EMP014	Lewis	066-141-1515	Finance	Economic and Management Sciences	c.lewis@university.ac.za
7503205678901	Nancy	F	NH	H.	RSA	Ch3m1stry2024	EMP015	Harris	067-151-1616	Chemistry	Science	n.harris@university.ac.za
7304236789012	Professor	M	PW	W.	RSA	Educ@t10n2024	EMP016	White	068-161-1717	Education	Education	p.white@university.ac.za
7809267890123	Nurse	F	NC	C.	RSA	Nurs1ng2024!	EMP017	Cooper	069-171-1818	Nursing	Medicine and Health Sciences	n.cooper@university.ac.za
7401298901234	Dr	M	DM	M.	RSA	P0l1t1calSci	EMP018	Martin	070-181-1919	Political Science	Arts and Social Sciences	d.martin@university.ac.za
7608029012345	Architect	M	AK	K.	RSA	Arch1t3ct2024	EMP019	King	071-191-2020	Architecture	Arts and Social Sciences	a.king@university.ac.za
7204050123456	Engineer	M	EW	W.	RSA	El3ctr1cEng!	EMP020	Wright	073-202-2121	Electrical Engineering	Engineering	e.wright@university.ac.za
7909081234567	Vanessa	F	VA	A.	RSA	F1n3Arts2024	EMP021	Adams	075-212-2222	Fine Arts	Arts and Social Sciences	v.adams@university.ac.za
7307143456789	Dr	M	DB	B.	RSA	M@th2024!	EMP023	Baker	078-232-2424	Mathematics	Science	d.baker@university.ac.za
7705112345678	Pharmacist	M	PE	E.	RSA	Ph@rmacy2024	EMP022	Evans	077-222-2323	Pharmacy	Medicine and Health Sciences	p.evans@university.ac.za
7802174567890	Professor	M	PH	H.	RSA	Phys1cs2024!	EMP024	Hill	085-242-2525	Physics	Science	p.hill@university.ac.za
7406205678901	Dr	F	DS	S.	RSA	S0c10l0gy2024	EMP025	Scott	086-252-2626	Sociology	Arts and Social Sciences	d.scott@university.ac.za
7901236789012	IT	M	IT	T.	RSA	1T2024Secure!	EMP026	Parker	087-262-2727	Information Technology	Science	i.parker@university.ac.za
7604267890123	Dentist	F	DC	C.	RSA	D3nt1stry2024	EMP027	Collins	088-272-2828	Dentistry	Medicine and Health Sciences	d.collins@university.ac.za
7207298901234	Environmental	M	EG	G.	RSA	Env1r0n2024!	EMP028	Graham	089-282-2929	Environmental Science	AgriSciences	e.graham@university.ac.za
7801329012345	Marketing	F	MB	B.	RSA	M@rk3t1ng2024	EMP029	Bell	090-292-3030	Marketing	Economic and Management Sciences	m.bell@university.ac.za
\.


--
-- TOC entry 5016 (class 0 OID 16502)
-- Dependencies: 220
-- Data for Name: students; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.students (id, first_name, gender, initials, middle_name, nationality, password, student_no, surname, cell_no, subject) FROM stdin;
8801019876543	Emma	F	ER	R.	RSA	20240124	20240124	White	082-007-0001	Data Science
7705061234567	James	M	JH	H.	RSA	jamesSecurePass	20240125	Taylor	083-808-2024	Medicine
8302037984561	Sophia	F	SQL	Q.	RSA	sophiaPass2023	20240126	Lee	084-321-1234	Engineering
9507159871234	Daniel	M	DK	K.	RSA	daniel1234	20240127	Garcia	076-999-8888	Law
8104047894562	Isabella	F	IM	\N	RSA	20240128	20240128	Martinez	081-505-0505	Economics
9205056543210	Liam	M	LN	N.	RSA	20240129	20240129	Hernandez	072-246-8135	Computer Science
9908123412345	Mia	F	MO	O.	RSA	miaPass2023	20240130	Lopez	074-111-2222	Psychology
7906012345678	Noah	M	NP	P.	RSA	20240131	20240131	Wilson	079-987-6543	Military Sciences
8508089876543	Ava	F	AS	S.	RSA	20240132	20240132	Anderson	060-404-2020	Agriculture
8801056789012	Oliver	M	OT	T.	RSA	20240133	20240133	Thomas	061-777-8888	Business Management
9006101112131	Charlotte	F	CT	\N	RSA	charlotte2023	20240134	Taylor	063-123-4567	Biotechnology
8808152323234	Elijah	M	EU	U.	RSA	elijahPass!	20240135	Moore	064-232-3232	Mechanical Engineering
7807012233445	Amelia	F	AV	V.	RSA	20240136	20240136	Jackson	065-112-2334	Theology
8509185432101	Aiden	M	AW	W.	RSA	aidenPass21	20240137	White	066-543-2109	Finance
9004253611112	Harper	F	HX	X.	RSA	20240138	20240138	Lewis	067-361-1112	Chemistry
9806182345670	Lucas	M	LY	Y.	RSA	lucas2023!	20240139	Young	068-618-2345	Education
9308141234567	Evelyn	F	EZ	Z.	RSA	20240140	20240140	King	069-814-1234	Nursing
8803031112131	Jackson	M	JA	AA.	RSA	20240141	20240141	Scott	070-303-1112	Political Science
8009135432109	Gianna	F	GB	BB.	RSA	gianna2023	20240142	Green	071-913-5432	Architecture
8107028765432	Sebastian	M	SC	CC.	RSA	20240143	20240143	Adams	073-702-8765	Electrical Engineering
8406045678901	Scarlett	F	SD	DD.	RSA	scarlettPass!	20240144	Baker	075-604-5678	Fine Arts
9503089098765	Henry	M	HE	EE.	RSA	20240145	20240145	Gonzalez	077-308-9098	Pharmacy
8705064321987	Chloe	F	CF	FF.	RSA	20240146	20240146	Nelson	078-506-4321	Mathematics
9104123456789	Matthew	M	MG	GG.	RSA	20240147	20240147	Carter	085-412-3456	Physics
8009012345670	Lily	F	LH	HH.	RSA	20240148	20240148	Mitchell	086-901-2345	Sociology
7904021356789	Alexander	M	AI	II.	RSA	20240149	20240149	Perez	087-402-1356	Information Technology
9307212345678	Zoe	F	ZJ	JJ.	RSA	20240150	20240150	Roberts	088-721-2345	Dentistry
9606123456780	Ethan	M	EK	KK.	RSA	20240151	20240151	Turner	089-612-3456	Environmental Science
8505152345678	Madison	F	ML	LL.	RSA	20240152	20240152	Phillips	090-515-2345	Marketing
\.


--
-- TOC entry 5024 (class 0 OID 0)
-- Dependencies: 219
-- Name: students_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.students_id_seq', 1, false);


--
-- TOC entry 4867 (class 2606 OID 16582)
-- Name: lecturers lecturers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.lecturers
    ADD CONSTRAINT lecturers_pkey PRIMARY KEY (id);


--
-- TOC entry 4863 (class 2606 OID 16519)
-- Name: students students_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_pkey PRIMARY KEY (id);


--
-- TOC entry 4865 (class 2606 OID 16516)
-- Name: students students_student_no_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.students
    ADD CONSTRAINT students_student_no_key UNIQUE (student_no);


-- Completed on 2025-11-12 15:09:07

--
-- PostgreSQL database dump complete
--

\unrestrict 2eMI1IQDYHNKINh5nTi108acikeoHxmQ7iZ7bCUKoPK9TbmzhFulNwES4DJx7Lg

