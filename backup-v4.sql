--
-- PostgreSQL database dump
--

\restrict WqFhw9aVL9zUzCoLhGgJLTq3xKV95uTY02tj6x8jQlWt5kICvck6mE9NMlL23ST

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-05-18 23:54:49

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
-- TOC entry 2 (class 3079 OID 16459)
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;


--
-- TOC entry 5071 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 222 (class 1259 OID 16512)
-- Name: tblmenu; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tblmenu (
    id uuid DEFAULT gen_random_uuid(),
    idcuahang uuid,
    tenmonan character varying(200),
    giatien numeric(12,2),
    nguyenlieuchinh text,
    mota text,
    ngaytao timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    hinhanh character varying(1000),
    image_public_id character varying(255)
);


ALTER TABLE public.tblmenu OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16504)
-- Name: tblquanan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tblquanan (
    id uuid DEFAULT gen_random_uuid(),
    tenquanan character varying(200),
    diachi text,
    mota text,
    giomocua time without time zone,
    loaicuahang character varying(100),
    loaikinhdoanh character varying(100),
    giodongcua time without time zone,
    ngaytao timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    ngaysua timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    hinhanh character varying(1000),
    image_public_id character varying(255),
    latitude double precision,
    longitude double precision
);


ALTER TABLE public.tblquanan OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16497)
-- Name: tbltaikhoan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tbltaikhoan (
    id uuid DEFAULT gen_random_uuid(),
    bietdanh character varying(100),
    email character varying(150),
    matkhau character varying(255),
    phanquyen character varying(20),
    ngaytao timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.tbltaikhoan OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16519)
-- Name: tblyeuthich; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tblyeuthich (
    id uuid DEFAULT gen_random_uuid(),
    idcuahang uuid,
    idtaikhoan uuid,
    ngaytao timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    ngaysua timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.tblyeuthich OWNER TO postgres;

--
-- TOC entry 5064 (class 0 OID 16512)
-- Dependencies: 222
-- Data for Name: tblmenu; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tblmenu (id, idcuahang, tenmonan, giatien, nguyenlieuchinh, mota, ngaytao, hinhanh, image_public_id) FROM stdin;
beada249-b780-4ccd-8005-5366161bebc4	2de71b20-126c-4c9a-b62d-0953ddb354a1	Gà nướng cay	120000.00	Gà, ớt, gia vị	Gà nướng vị cay nhẹ	2026-04-11 23:25:28.804646	\N	\N
fabd7a22-4277-4de7-8e0f-04d832b6e5aa	2de71b20-126c-4c9a-b62d-0953ddb354a1	Gà nướng mật ong	130000.00	Gà, mật ong	Vị ngọt nhẹ	2026-04-11 23:25:28.804646	\N	\N
a6811f1d-6d83-4492-8e65-5fa0e9ea121c	c9bc55a3-af8c-47e1-aa8c-d7ef37767708	Bún bò đặc biệt	50000.00	Bò, bún, nước lèo	Đậm vị Huế	2026-04-11 23:25:28.804646	\N	\N
40ca13a2-510d-4040-9951-754bc8db4764	c9bc55a3-af8c-47e1-aa8c-d7ef37767708	Bún bò tái	45000.00	Bò tái, bún	Ăn nhẹ	2026-04-11 23:25:28.804646	\N	\N
a78c5388-6f5d-43f3-b729-8f4ef8034662	629c5e85-5ee3-44b7-b1b8-90e1491ba95e	Lẩu ếch 2 người	180000.00	Ếch, nước dùng, rau ăn kèm	Ếch đồng tươi, nước lẩu đậm đà thơm ngon	2026-04-12 01:25:35.366713	\N	\N
e0ceec38-9d4c-4237-be42-41d5339f5603	629c5e85-5ee3-44b7-b1b8-90e1491ba95e	Mì ếch	45000.00	Ếch, mì, nước dùng	1 con ếch cùng mì và các loại rau ăn kèm, thơm ngon đậm đà	2026-04-12 01:25:35.365693	\N	\N
d8de32aa-64cd-427c-93a5-f1afc7ec9fef	629c5e85-5ee3-44b7-b1b8-90e1491ba95e	Lẩu ếch 4 người	300000.00	Ếch, nước dùng, rau ăn kèm	Ếch đồng tươi, nước dùng thơm ngon đậm đà	2026-04-12 01:25:35.365693	\N	\N
29783767-4340-48d1-ba77-2876c5fed0fb	a6ce89ca-e991-4231-bc4a-13562520b7ec	Trà sữa trân châu	35000.00	Trà, sữa, trân châu	Best seller	2026-04-11 23:25:28.804646	https://res.cloudinary.com/dmwfkj9y4/image/upload/v1779031720/food-map/ee136ip2nxfqhq1njpi8.jpg	food-map/ee136ip2nxfqhq1njpi8
ce18a0b2-5171-4b06-8f41-87f1a9f88eff	a6ce89ca-e991-4231-bc4a-13562520b7ec	Trà đào cam sả	40000.00	Đào, cam, sả	Thanh mát	2026-04-11 23:25:28.804646	https://res.cloudinary.com/dmwfkj9y4/image/upload/v1779031735/food-map/bobomza1qlbr8hnbb8hw.png	food-map/bobomza1qlbr8hnbb8hw
76626b58-819b-446d-b899-f708e185e87d	a6ce89ca-e991-4231-bc4a-13562520b7ec	Trà chanh	15000.00	Trà, nước cốt chanh	vị chua thanh mát	2026-05-17 23:07:36.957576	https://res.cloudinary.com/dmwfkj9y4/image/upload/v1779034068/food-map/klmcjkj5xcatyhgc4wgz.png	food-map/klmcjkj5xcatyhgc4wgz
9ac88e4f-8ecf-423f-8ada-6d6de1d5465a	670951d8-961c-4634-813a-041dd8b9d8df	Lẩu ếch	250000.00	Ếch, rau kèm, váng đậu, ...		2026-05-18 23:39:41.827324	\N	\N
\.


--
-- TOC entry 5063 (class 0 OID 16504)
-- Dependencies: 221
-- Data for Name: tblquanan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tblquanan (id, tenquanan, diachi, mota, giomocua, loaicuahang, loaikinhdoanh, giodongcua, ngaytao, ngaysua, hinhanh, image_public_id, latitude, longitude) FROM stdin;
c9bc55a3-af8c-47e1-aa8c-d7ef37767708	Bún Bò Huế 88	99 Lê Duẩn, Hà Nội	Chuẩn vị Huế	06:00:00	QUAN_AN	BUN_PHO	21:00:00	2026-04-11 23:22:53.739279	2026-04-11 23:22:53.739279	\N	\N	\N	\N
2de71b20-126c-4c9a-b62d-0953ddb354a1	Gà Nướng 79	123 Trần Hưng Đạo, Hà Nội	Gà nướng cay, ăn đêm	08:00:00	QUAN_AN	BUN_PHO	22:00:00	2026-04-11 23:22:53.739279	2026-04-11 23:22:53.739279	https://res.cloudinary.com/dmwfkj9y4/image/upload/v1779029415/food-map/aj6lduxcb3gjv9jbpu5t.png	food-map/aj6lduxcb3gjv9jbpu5t	\N	\N
a6ce89ca-e991-4231-bc4a-13562520b7ec	Trà Sữa Moon	83 Tân Triều, Thanh Trì, Hà Nội	Trà sữa giới trẻ	09:00:00	TRA_SUA_DO_UONG	TRA_SUA	23:00:00	2026-04-11 23:22:53.739279	2026-04-11 23:22:53.739279	https://res.cloudinary.com/dmwfkj9y4/image/upload/v1779031756/food-map/mb9aesqarorxohadclqe.jpg	food-map/mb9aesqarorxohadclqe	20.9756752	105.8071988
629c5e85-5ee3-44b7-b1b8-90e1491ba95e	Lẩu ếch 88	66 Triều Khúc, Thanh Xuân, Hà Nội	quán chuyên bán lẩu ếch	08:00:00	QUAN_AN	LAU	22:00:00	2026-04-12 01:25:35.281128	2026-04-12 01:25:35.305716	\N	\N	\N	\N
670951d8-961c-4634-813a-041dd8b9d8df	Quán nhậu anh em 	66 Triều Khúc, Thanh Xuân, Hà Nội		16:00:00	QUAN_AN	BUN_PHO	03:00:00	2026-05-18 23:39:41.675242	2026-05-18 23:39:41.745336	\N	\N	20.9983575	105.8042396
\.


--
-- TOC entry 5062 (class 0 OID 16497)
-- Dependencies: 220
-- Data for Name: tbltaikhoan; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tbltaikhoan (id, bietdanh, email, matkhau, phanquyen, ngaytao) FROM stdin;
f940e11b-1c93-4c49-b76e-9dd80389c412	NgocFood	ngoc@gmail.com	123456	khach	2026-04-11 23:12:05.04261
83b9e392-0297-47a1-b1af-d51bd7069254	AnhMap	anh@gmail.com	123456	khach	2026-04-11 23:12:05.04261
19ccffa9-5da9-4d50-b44a-169c1ddc5925	Admin01	admin@gmail.com	$2a$10$nIohCFKz0/.L7977.4P65OCYQFXvsIKGliBm5.fhEo4t37XIOje.2	admin	2026-04-11 23:12:05.04261
\.


--
-- TOC entry 5065 (class 0 OID 16519)
-- Dependencies: 223
-- Data for Name: tblyeuthich; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tblyeuthich (id, idcuahang, idtaikhoan, ngaytao, ngaysua) FROM stdin;
\.


-- Completed on 2026-05-18 23:54:49

--
-- PostgreSQL database dump complete
--

\unrestrict WqFhw9aVL9zUzCoLhGgJLTq3xKV95uTY02tj6x8jQlWt5kICvck6mE9NMlL23ST

