--
-- PostgreSQL database dump
--

\restrict IvoNS8zUgBQ42KmODpM4ijNxDCr3Fwjnc1GwkM29QhlU966pUOt5gnnHSl56Kzs

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-04-10 01:21:07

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
-- TOC entry 2 (class 3079 OID 16389)
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA public;


--
-- TOC entry 5058 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 224 (class 1259 OID 16447)
-- Name: cua_hang; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cua_hang (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    ten_quan_an character varying(255),
    dia_chi text,
    mo_ta text,
    gio_mo_cua time without time zone,
    gio_dong_cua time without time zone,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.cua_hang OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16421)
-- Name: danh_muc; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.danh_muc (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    ten_danh_muc character varying(255),
    mo_ta text
);


ALTER TABLE public.danh_muc OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16411)
-- Name: mon_an; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mon_an (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    cua_hang_id uuid,
    ten_mon_an character varying(255),
    gia numeric(12,2),
    huong_vi character varying(255),
    mo_ta text,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.mon_an OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16430)
-- Name: mon_an_danh_muc; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mon_an_danh_muc (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    mon_an_id uuid,
    danh_muc_id uuid
);


ALTER TABLE public.mon_an_danh_muc OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16437)
-- Name: nguoi_dung; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.nguoi_dung (
    id uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    ten character varying(255),
    email character varying(255),
    mat_khau character varying(255),
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.nguoi_dung OWNER TO postgres;

--
-- TOC entry 5052 (class 0 OID 16447)
-- Dependencies: 224
-- Data for Name: cua_hang; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cua_hang (id, ten_quan_an, dia_chi, mo_ta, gio_mo_cua, gio_dong_cua, created_at, updated_at) FROM stdin;
b2a4c09a-433c-40ef-8e90-de20aa9e07c2	Quán ăn A	Hà Nội	Quán ăn ngon	08:00:00	22:00:00	2026-04-10 00:06:04.640581	2026-04-10 00:06:04.640581
d1d59ebe-08d8-411b-b17b-3bdaabe010f4	Quán ăn B	Thanh Xuân, Hà Nội	Quán ăn về đặc trưng bò	08:00:00	22:00:00	2026-04-10 00:12:06.673973	2026-04-10 00:12:06.673973
\.


--
-- TOC entry 5049 (class 0 OID 16421)
-- Dependencies: 221
-- Data for Name: danh_muc; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.danh_muc (id, ten_danh_muc, mo_ta) FROM stdin;
\.


--
-- TOC entry 5048 (class 0 OID 16411)
-- Dependencies: 220
-- Data for Name: mon_an; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mon_an (id, cua_hang_id, ten_mon_an, gia, huong_vi, mo_ta, created_at) FROM stdin;
104895e6-504a-41b4-98ef-3c507a43a19f	e80a5c84-aab4-437e-81eb-8eac02b0830f	Phở bò	50000.00	đậm đà	\N	2026-04-09 23:55:45.325666
10678800-f908-4278-a1ed-6081a1b5cdf0	b2a4c09a-433c-40ef-8e90-de20aa9e07c2	Phở bò	50000.00	đậm đà	\N	2026-04-10 00:06:23.835296
03ccfbb6-c027-4646-a165-efae4b6a7ad1	d1d59ebe-08d8-411b-b17b-3bdaabe010f4	Lẩu bò	200000.00	đậm đà	\N	2026-04-10 00:13:02.185469
3be7282d-fd18-4b25-a82b-38319fa86fdd	d1d59ebe-08d8-411b-b17b-3bdaabe010f4	Bò nhúng mẻ	180000.00	đậm đà	\N	2026-04-10 00:13:26.339773
\.


--
-- TOC entry 5050 (class 0 OID 16430)
-- Dependencies: 222
-- Data for Name: mon_an_danh_muc; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.mon_an_danh_muc (id, mon_an_id, danh_muc_id) FROM stdin;
\.


--
-- TOC entry 5051 (class 0 OID 16437)
-- Dependencies: 223
-- Data for Name: nguoi_dung; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.nguoi_dung (id, ten, email, mat_khau, created_at) FROM stdin;
\.


--
-- TOC entry 4900 (class 2606 OID 16457)
-- Name: cua_hang cua_hang_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cua_hang
    ADD CONSTRAINT cua_hang_pkey PRIMARY KEY (id);


--
-- TOC entry 4894 (class 2606 OID 16429)
-- Name: danh_muc danh_muc_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.danh_muc
    ADD CONSTRAINT danh_muc_pkey PRIMARY KEY (id);


--
-- TOC entry 4896 (class 2606 OID 16436)
-- Name: mon_an_danh_muc mon_an_danh_muc_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mon_an_danh_muc
    ADD CONSTRAINT mon_an_danh_muc_pkey PRIMARY KEY (id);


--
-- TOC entry 4892 (class 2606 OID 16420)
-- Name: mon_an mon_an_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mon_an
    ADD CONSTRAINT mon_an_pkey PRIMARY KEY (id);


--
-- TOC entry 4898 (class 2606 OID 16446)
-- Name: nguoi_dung nguoi_dung_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.nguoi_dung
    ADD CONSTRAINT nguoi_dung_pkey PRIMARY KEY (id);


-- Completed on 2026-04-10 01:21:07

--
-- PostgreSQL database dump complete
--

\unrestrict IvoNS8zUgBQ42KmODpM4ijNxDCr3Fwjnc1GwkM29QhlU966pUOt5gnnHSl56Kzs

