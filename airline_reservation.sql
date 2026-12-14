--
-- PostgreSQL database dump
--

\restrict YCJkU0jM4PxKqEjxVSSI2BCMYdY3UfMD2bsR3o9cbxM0jrzadaedjsizSDVTMyl

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-12-14 23:54:04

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
-- TOC entry 221 (class 1259 OID 55671)
-- Name: booking; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.booking (
    bookingid integer NOT NULL,
    passengerid integer NOT NULL,
    flightid integer NOT NULL,
    seatno character varying(10) NOT NULL,
    bookingdate date NOT NULL,
    status character varying(20) NOT NULL
);


ALTER TABLE public.booking OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 55655)
-- Name: flight; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.flight (
    flightid integer NOT NULL,
    flightnumber character varying(20) NOT NULL,
    airline character varying(50) NOT NULL,
    source character varying(50) NOT NULL,
    destination character varying(50) NOT NULL,
    departure time without time zone NOT NULL,
    arrival time without time zone NOT NULL,
    price numeric(10,2) NOT NULL,
    availableseats integer NOT NULL
);


ALTER TABLE public.flight OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 55640)
-- Name: passenger; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.passenger (
    passengerid integer NOT NULL,
    name character varying(50) NOT NULL,
    age integer,
    gender character varying(10),
    passportno character varying(50) NOT NULL,
    nationality character varying(50),
    phone character varying(20),
    email character varying(100) NOT NULL,
    address text
);


ALTER TABLE public.passenger OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 55692)
-- Name: payment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment (
    paymentid integer NOT NULL,
    bookingid integer NOT NULL,
    method character varying(20) NOT NULL,
    amount numeric(10,2) NOT NULL,
    paymentdate date NOT NULL
);


ALTER TABLE public.payment OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 55709)
-- Name: ticket; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ticket (
    ticketid integer NOT NULL,
    bookingid integer NOT NULL,
    issuedate date NOT NULL,
    tickettype character varying(20) NOT NULL
);


ALTER TABLE public.ticket OWNER TO postgres;

--
-- TOC entry 4997 (class 0 OID 55671)
-- Dependencies: 221
-- Data for Name: booking; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.booking (bookingid, passengerid, flightid, seatno, bookingdate, status) FROM stdin;
301	101	201	12A	2026-07-20	Confirmed
302	102	203	08C	2026-07-20	Confirmed
303	103	202	15B	2026-07-21	Pending
304	104	205	20D	2026-07-21	Confirmed
305	105	204	05A	2026-07-22	Cancelled
306	106	201	14B	2026-07-22	Confirmed
307	107	202	16C	2026-07-22	Confirmed
308	108	203	18A	2026-07-23	Pending
309	109	205	22B	2026-07-23	Confirmed
310	110	204	09D	2026-07-23	Confirmed
311	111	201	11C	2026-07-24	Confirmed
312	112	202	03A	2026-07-24	Cancelled
313	113	203	07B	2026-07-25	Confirmed
314	114	205	19C	2026-07-25	Confirmed
315	115	204	25A	2026-07-26	Pending
\.


--
-- TOC entry 4996 (class 0 OID 55655)
-- Dependencies: 220
-- Data for Name: flight; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.flight (flightid, flightnumber, airline, source, destination, departure, arrival, price, availableseats) FROM stdin;
201	HM101	Hormuud Airlines	Mogadishu	Hargeisa	08:00:00	09:30:00	120.00	80
202	HM102	Hormuud Airlines	Mogadishu	Bosaso	10:00:00	11:45:00	150.00	70
203	DA201	Daallo Airlines	Mogadishu	Dubai	13:00:00	17:30:00	450.00	120
204	TU301	Turkish Airlines	Mogadishu	Istanbul	15:00:00	22:00:00	650.00	100
205	QA401	Qatar Airways	Mogadishu	Doha	19:00:00	23:00:00	550.00	90
\.


--
-- TOC entry 4995 (class 0 OID 55640)
-- Dependencies: 219
-- Data for Name: passenger; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.passenger (passengerid, name, age, gender, passportno, nationality, phone, email, address) FROM stdin;
101	Abdullahi Hassan	22	Male	SOM123456	Somali	0612345678	abdullahi@gmail.com	Mogadishu
102	Ahmed Ali	25	Male	SOM234567	Somali	0612345679	ahmed@gmail.com	Hargeisa
103	Amina Yusuf	21	Female	SOM345678	Somali	0612345680	amina@gmail.com	Bosaso
104	Fatima Omar	28	Female	SOM456789	Somali	0612345681	fatima@gmail.com	Kismayo
105	Mohamed Noor	30	Male	SOM567890	Somali	0612345682	mohamed@gmail.com	Baidoa
106	Hassan Ibrahim	35	Male	SOM678901	Somali	0612345683	hassan@gmail.com	Garowe
107	Maryan Abdullahi	24	Female	SOM789012	Somali	0612345684	maryan@gmail.com	Mogadishu
108	Ali Mohamed	27	Male	SOM890123	Somali	0612345685	ali@gmail.com	Jowhar
109	Hodan Ahmed	23	Female	SOM901234	Somali	0612345686	hodan@gmail.com	Beledweyne
110	Yusuf Hassan	31	Male	SOM112233	Somali	0612345687	yusuf@gmail.com	Mogadishu
111	Sahra Osman	26	Female	SOM223344	Somali	0612345688	sahra@gmail.com	Hargeisa
112	Abdi Warsame	29	Male	SOM334455	Somali	0612345689	abdi@gmail.com	Garowe
113	Nimo Farah	20	Female	SOM445566	Somali	0612345690	nimo@gmail.com	Bosaso
114	Ismail Ahmed	33	Male	SOM556677	Somali	0612345691	ismail@gmail.com	Mogadishu
115	Layla Hassan	27	Female	SOM667788	Somali	0612345692	layla@gmail.com	Kismayo
\.


--
-- TOC entry 4998 (class 0 OID 55692)
-- Dependencies: 222
-- Data for Name: payment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment (paymentid, bookingid, method, amount, paymentdate) FROM stdin;
401	301	Cash	120.00	2026-07-20
402	302	Card	450.00	2026-07-20
403	303	Cash	150.00	2026-07-21
404	304	Card	550.00	2026-07-21
405	306	Card	120.00	2026-07-22
406	307	Cash	150.00	2026-07-22
407	308	Card	450.00	2026-07-23
408	309	Cash	550.00	2026-07-23
409	310	Card	650.00	2026-07-23
410	311	Cash	120.00	2026-07-24
411	313	Card	450.00	2026-07-25
412	314	Card	550.00	2026-07-25
\.


--
-- TOC entry 4999 (class 0 OID 55709)
-- Dependencies: 223
-- Data for Name: ticket; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ticket (ticketid, bookingid, issuedate, tickettype) FROM stdin;
501	301	2026-07-20	Economy
502	302	2026-07-20	Business
503	303	2026-07-21	Economy
504	304	2026-07-21	First Class
505	306	2026-07-22	Economy
506	307	2026-07-22	Economy
507	308	2026-07-23	Business
508	309	2026-07-23	First Class
509	310	2026-07-23	Business
510	311	2026-07-24	Economy
511	313	2026-07-25	Business
512	314	2026-07-25	First Class
\.


--
-- TOC entry 4835 (class 2606 OID 55681)
-- Name: booking booking_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.booking
    ADD CONSTRAINT booking_pkey PRIMARY KEY (bookingid);


--
-- TOC entry 4831 (class 2606 OID 55670)
-- Name: flight flight_flightnumber_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.flight
    ADD CONSTRAINT flight_flightnumber_key UNIQUE (flightnumber);


--
-- TOC entry 4833 (class 2606 OID 55668)
-- Name: flight flight_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.flight
    ADD CONSTRAINT flight_pkey PRIMARY KEY (flightid);


--
-- TOC entry 4825 (class 2606 OID 55654)
-- Name: passenger passenger_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.passenger
    ADD CONSTRAINT passenger_email_key UNIQUE (email);


--
-- TOC entry 4827 (class 2606 OID 55652)
-- Name: passenger passenger_passportno_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.passenger
    ADD CONSTRAINT passenger_passportno_key UNIQUE (passportno);


--
-- TOC entry 4829 (class 2606 OID 55650)
-- Name: passenger passenger_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.passenger
    ADD CONSTRAINT passenger_pkey PRIMARY KEY (passengerid);


--
-- TOC entry 4837 (class 2606 OID 55703)
-- Name: payment payment_bookingid_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_bookingid_key UNIQUE (bookingid);


--
-- TOC entry 4839 (class 2606 OID 55701)
-- Name: payment payment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_pkey PRIMARY KEY (paymentid);


--
-- TOC entry 4841 (class 2606 OID 55719)
-- Name: ticket ticket_bookingid_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket
    ADD CONSTRAINT ticket_bookingid_key UNIQUE (bookingid);


--
-- TOC entry 4843 (class 2606 OID 55717)
-- Name: ticket ticket_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket
    ADD CONSTRAINT ticket_pkey PRIMARY KEY (ticketid);


--
-- TOC entry 4844 (class 2606 OID 55687)
-- Name: booking booking_flightid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.booking
    ADD CONSTRAINT booking_flightid_fkey FOREIGN KEY (flightid) REFERENCES public.flight(flightid);


--
-- TOC entry 4845 (class 2606 OID 55682)
-- Name: booking booking_passengerid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.booking
    ADD CONSTRAINT booking_passengerid_fkey FOREIGN KEY (passengerid) REFERENCES public.passenger(passengerid);


--
-- TOC entry 4846 (class 2606 OID 55704)
-- Name: payment payment_bookingid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_bookingid_fkey FOREIGN KEY (bookingid) REFERENCES public.booking(bookingid);


--
-- TOC entry 4847 (class 2606 OID 55720)
-- Name: ticket ticket_bookingid_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ticket
    ADD CONSTRAINT ticket_bookingid_fkey FOREIGN KEY (bookingid) REFERENCES public.booking(bookingid);


-- Completed on 2026-12-14 23:54:05

--
-- PostgreSQL database dump complete
--

\unrestrict YCJkU0jM4PxKqEjxVSSI2BCMYdY3UfMD2bsR3o9cbxM0jrzadaedjsizSDVTMyl

