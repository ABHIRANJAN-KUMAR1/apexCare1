-- PostgreSQL Database Initialization and Seed Data for ApexCare Microservices
-- Executed automatically on container first startup by /docker-entrypoint-initdb.d/

CREATE DATABASE auth_db1;
CREATE DATABASE patient_db1;
CREATE DATABASE appointment_db1;
CREATE DATABASE billing_db1;

GRANT ALL PRIVILEGES ON DATABASE auth_db1 TO postgres;
GRANT ALL PRIVILEGES ON DATABASE patient_db1 TO postgres;
GRANT ALL PRIVILEGES ON DATABASE appointment_db1 TO postgres;
GRANT ALL PRIVILEGES ON DATABASE billing_db1 TO postgres;


\connect auth_db1;

--
-- PostgreSQL database dump
--

\restrict Ok9gGdKhtJOTybHeAkOcymkrQIQKnrvz75gSDTyRaVogpsdywfccZg7W5OMk6jr

-- Dumped from database version 17.11
-- Dumped by pg_dump version 17.11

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
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id uuid NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    doctor_code character varying(32),
    email character varying(160) NOT NULL,
    enabled boolean NOT NULL,
    first_name character varying(80) NOT NULL,
    last_login_at timestamp(6) with time zone,
    last_name character varying(80) NOT NULL,
    linked_patient_id uuid,
    password_hash character varying(120) NOT NULL,
    role character varying(32) NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    username character varying(80) NOT NULL,
    version bigint,
    email_verified boolean DEFAULT false,
    CONSTRAINT users_role_check CHECK (((role)::text = ANY (ARRAY[('ADMIN'::character varying)::text, ('DOCTOR'::character varying)::text, ('NURSE'::character varying)::text, ('RECEPTIONIST'::character varying)::text, ('PATIENT'::character varying)::text, ('BILLING_ADMIN'::character varying)::text, ('SYSTEM'::character varying)::text])))
);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.users VALUES ('b2c7e59a-7166-40cd-9fd5-8596b636c3dc', '2026-10-28 22:26:44.755723+05:30', NULL, 'admin9696@apexcare.com', true, 'Admin', '2026-11-01 20:03:30.594991+05:30', 'User', NULL, '$2a$12$DEliW6FtOSfLEUgboe6hh.xefgsrJZ28Oov8hJzqIQ2wEvQ0nsVma', 'NURSE', '2026-11-01 20:03:30.596599+05:30', 'admin9696', 2, true);
INSERT INTO public.users VALUES ('02d010d0-febc-48f8-bf0b-fef305a58fa6', '2026-09-21 10:19:41.602348+05:30', NULL, 'abhi@example.com', true, 'Abhiranjan', NULL, 'Kumar', 'c0a5d91e-1dee-4b39-8c9b-0b8e841c2669', '$2a$12$KbANZfDztkAKlFGW2lUZSu/9S.JLqyHVfzVFsi9xB3x9HSxEvs1r2', 'PATIENT', '2026-09-21 10:19:41.602348+05:30', 'abhiranjan', 0, true);
INSERT INTO public.users VALUES ('d8c3d773-4d92-48da-b84b-82c794417db2', '2026-09-22 11:28:29.106339+05:30', 'D48F165A', 'ananya.sharma@apexcare.com', true, 'Ananya', NULL, 'Sharma', NULL, '$2a$12$PTp0XtRoClsEY.1hGosC6ufpteuaiRqEuFUsqBuQo1ZaiZDPNqJoS', 'DOCTOR', '2026-09-22 11:28:29.106339+05:30', 'dr_ananya_sharma', 0, true);
INSERT INTO public.users VALUES ('799de6e5-247e-417c-abf6-280c7536176e', '2026-09-22 14:19:41.130633+05:30', 'D99F883B', 'rajesh.kumar@apexcare.com', true, 'Rajesh', NULL, 'Kumar', NULL, '$2a$12$zTOdkHJDxZktPOzF53kCj.fKRSMauwFzJCRL3a/TiG5J.T9Lk0LFi', 'DOCTOR', '2026-09-22 14:19:41.130633+05:30', 'dr_rajesh_kumar', 0, true);
INSERT INTO public.users VALUES ('fc0a14ff-9843-4868-af29-6a0e0741aeb8', '2026-09-22 14:55:51.258949+05:30', 'D77E442A', 'amit.verma@apexcare.com', true, 'Amit', NULL, 'Verma', NULL, '$2a$12$lsEccOCieu6PJOwZnCj9Re/EgqNU79oauhKwBIvD1eS2A9PU.B5fW', 'DOCTOR', '2026-09-22 14:55:51.258949+05:30', 'dr_amit_verma', 0, true);
INSERT INTO public.users VALUES ('2f7cd322-b4fe-4758-b0a6-45ef0aa64ee9', '2026-10-27 10:12:18.436775+05:30', NULL, 'abhi@gmail.com', true, 'Abhi', '2026-11-01 22:58:45.748799+05:30', 'Kumar', '17a0153e-e957-4c94-9627-14897866c36a', '$2a$12$Kad5IohNPpgp18CbqjqZZ.AL7nNSiUi.wrRH4bq6ancIB04jdPHSa', 'PATIENT', '2026-11-01 22:58:45.754432+05:30', 'abhikumar', 1, true);
INSERT INTO public.users VALUES ('d3af13f2-fe10-4154-9dc9-39ca9ebd3994', '2026-10-28 23:00:50.183122+05:30', NULL, 'testnurse5678@apexcare.com', false, 'Test', '2026-11-01 22:39:22.641215+05:30', 'Nurse', NULL, '$2a$12$DEliW6FtOSfLEUgboe6hh.xefgsrJZ28Oov8hJzqIQ2wEvQ0nsVma', 'NURSE', '2026-11-01 23:34:10.665602+05:30', 'testnurse5678', 3, true);
INSERT INTO public.users VALUES ('efdbc11d-8000-4943-8095-f48e9f80eef9', '2026-10-28 22:32:39.99435+05:30', NULL, 'admin6703@apexcare.com', false, 'Admin', '2026-11-01 20:03:30.105786+05:30', 'User', NULL, '$2a$12$tYNbDgJ5uDPSfexu8iqCous6LsV65SxrddiKj/5Px5pSEOKC6PCVS', 'RECEPTIONIST', '2026-11-01 23:34:13.444698+05:30', 'admin6703', 3, true);
INSERT INTO public.users VALUES ('a8c99a98-7930-4b1a-bf30-95b510cd0892', '2026-09-21 11:25:24.972446+05:30', 'DF1E775E', 'rajesh.kumar@hospital.com', true, 'Rajesh', NULL, 'Kumar', NULL, '$2a$12$/xlS/sWMZajBVqq0.1bdReGluAzv3cTrnInhXXMnMidbGQJgDghwS', 'DOCTOR', '2026-09-21 11:25:24.972446+05:30', 'doctor_rajesh', 0, true);
INSERT INTO public.users VALUES ('870b44a8-a00e-45aa-b4d4-d3dc0fad8a4d', '2026-10-27 17:49:13.263329+05:30', NULL, 'abcde@gmail.com', true, 'abcd', NULL, 'e', NULL, '$2a$12$eb4Ynqu5nZbQmhRgrpdzTO9PuIH8htMQURxzngLXWMbcOq.W.vtb2', 'NURSE', '2026-10-28 12:11:18.593205+05:30', 'abcde', 1, true);
INSERT INTO public.users VALUES ('600e32cf-b2db-48b5-bf84-ffd0a6108b36', '2026-10-28 12:03:36.985002+05:30', NULL, 'adminuser@apexcare.com', true, 'Admin', NULL, 'User', NULL, '$2a$12$6Cy/MPS26jPLdhXAzmtpQuD7bwTFy5LFLrQcUIVgyHXzy7McozxTO', 'RECEPTIONIST', '2026-10-28 12:11:46.031911+05:30', 'adminuser', 1, true);
INSERT INTO public.users VALUES ('c9ef22e5-0414-4d86-bcc9-b1fb281d8a92', '2026-10-28 21:50:55.094594+05:30', NULL, 'rohit@gmail.com', true, 'rohit', NULL, 'kumar', NULL, '$2a$12$24./NrS2azTzobVUDLhMGOvEZA1UBqMJv8lr5OklLoXGQf1cRiBy6', 'NURSE', '2026-10-28 21:50:55.094594+05:30', 'rohitkumar', 0, true);
INSERT INTO public.users VALUES ('32c8c4be-ba2c-4002-ac7a-5ea27d00cd23', '2026-10-29 16:22:43.774983+05:30', NULL, 'kumar@gmail.com', true, 'kumar', '2026-10-29 16:22:43.765835+05:30', 'k', '9cbbfd25-baee-49d6-a9d6-592fa0b2191d', '$2a$12$3mzliN4KFqQLlKbg.whi1uEm7vFIqp8dfu.NbwnG3VI1RxubvasAa', 'PATIENT', '2026-10-29 16:22:43.774983+05:30', 'kumark', 0, true);
INSERT INTO public.users VALUES ('d947df58-de97-4410-9321-af4f36fe18a7', '2026-10-30 10:57:35.462669+05:30', NULL, 'verified.1793338054@hospitalcare.org', true, 'Apex', '2026-10-30 10:57:36.25424+05:30', 'Tester', 'df8da992-adb3-4cdd-b2ed-1eb2612f6e8d', '$2a$12$4HpPjLfuGWrMI7yIPlFvouxfd26CTi9u4lcLAcDP2pcJc7bDbA.uK', 'PATIENT', '2026-10-30 10:57:36.258995+05:30', 'verify_user_1793338054', 1, true);
INSERT INTO public.users VALUES ('59fc0482-ee63-41b1-99e6-1a58f44d59ff', '2026-10-28 21:11:51.089833+05:30', NULL, 'ujjwal@gmail.com', true, 'ujjwal', '2026-11-01 21:46:12.269647+05:30', 'Kumar', NULL, '$2a$12$DxNrTlrnjHbZ.wgDQsL1UO6RaYxxvyhV3PVbXNEfBYy6Ed4u3lL8C', 'RECEPTIONIST', '2026-11-01 21:46:12.272469+05:30', 'ujjwalkumar', 5, true);
INSERT INTO public.users VALUES ('4b360215-be4a-43d8-8512-1b993025c7c7', '2026-11-01 23:32:07.205981+05:30', NULL, 'nurse_1793556112@example.com', false, 'Priya', '2026-11-01 23:32:07.205981+05:30', 'Singh', NULL, '$2a$12$Ag3jIlTIh7m/oaRGcjy8kOFgsSRkCLlPQuXJwV39gwR36udj86Olu', 'NURSE', '2026-11-01 23:32:07.205981+05:30', 'nurse_1793556112', 0, true);
INSERT INTO public.users VALUES ('76d954d6-234e-499e-95a7-e941fa2de6f1', '2026-10-28 11:22:46.1394+05:30', NULL, 'sohan@gamil.com', true, 'sohan', '2026-11-02 15:56:09.326811+05:30', 'kumar', NULL, '$2a$12$1vO47s.BdENtLP13J.uQR.rQI6t6HZSBPEnHgoaZliK/EWsVlDWpi', 'ADMIN', '2026-11-02 15:56:09.333045+05:30', 'sohankumar', 3, true);
INSERT INTO public.users VALUES ('39b57996-bd5e-47b1-ab8c-ef809d55db3e', '2026-10-28 23:38:19.50356+05:30', NULL, 'testwithcaptcha@apexcare.com', false, 'Test', '2026-10-28 23:43:15.597192+05:30', 'WithCaptcha', 'd54c9549-5093-4106-8c39-bb8d66224a94', '$2a$12$/uUfyGeLlENANYP7kydaeemW4GnWcs9YapmbZH8.sTX/BvxaC2XYC', 'PATIENT', '2026-10-31 09:35:49.212643+05:30', 'testwithcaptcha', 2, true);
INSERT INTO public.users VALUES ('f02672b1-a395-437a-a857-789af89227f3', '2026-10-31 09:45:02.700873+05:30', NULL, '2400030580hte@gmail.com', true, 'meow', '2026-10-31 09:45:02.700873+05:30', 'kumari', NULL, '$2a$12$obpbMa2lDVnCdZnllb9KLOsnZrL4BsiP4IKRQfjxifiC8RAQTJ0qu', 'RECEPTIONIST', '2026-10-31 09:45:02.700873+05:30', 'meowkumari', 0, true);
INSERT INTO public.users VALUES ('0b21f6be-3180-4809-9db5-c9fee4976f5c', '2026-11-01 22:56:57.356023+05:30', NULL, '2400030580@kluniversity.in', true, 'Gaurav', '2026-11-01 22:56:57.356023+05:30', 'Kumar', NULL, '$2a$12$5iESGfx720WnnteAph89N.tuNR5vmGjJtHQoGhiNl7DEQLnoO5hK6', 'ADMIN', '2026-11-01 22:56:57.356023+05:30', 'ujjwalakumari', 0, true);
INSERT INTO public.users VALUES ('8258ad76-c024-48fd-82dd-c5d4dbe8a9af', '2026-11-01 22:52:20.223201+05:30', NULL, 'abhiranjansinghsci@gmail.com', true, 'Abhi', '2026-11-02 15:58:27.373034+05:30', 'Kumar', NULL, '$2a$12$BFJ4061QoWbeEwsDENdTiuejoRXm/B7XEz63mmxhIAHo7fmI57RCa', 'ADMIN', '2026-11-02 15:58:27.389776+05:30', 'abhi_kumar', 6, true);
INSERT INTO public.users VALUES ('04405c04-b718-4eae-ba07-ddc69308e5bb', '2026-10-28 10:53:28.238435+05:30', NULL, 'mohan@gmail.com', true, 'mohan', '2026-11-01 22:00:26.436288+05:30', 'Kumar', NULL, '$2a$12$Wv02erEdlVjJaFKcSu04fO2W1iHycLiBxy1Ml3njszfRxkQ/X1ncS', 'BILLING_ADMIN', '2026-11-01 22:00:26.440556+05:30', 'mohankumar', 4, true);
INSERT INTO public.users VALUES ('3481c6ae-2a29-4eea-8d7e-79a60c2fbae5', '2026-10-28 23:31:42.266311+05:30', NULL, 'testcapture@apexcare.com', false, 'Test', '2026-10-28 23:31:55.248994+05:30', 'Capture', 'f3be94b9-6eb2-49a4-9962-52a561936578', '$2a$12$7dA/r4TT1wqcFIblTaRjTuU5wxo2YS0ZSuTJ8bxjsa9iz2oiHAK7S', 'PATIENT', '2026-11-01 23:34:01.413057+05:30', 'testcapture', 2, true);
INSERT INTO public.users VALUES ('1edd4f4e-2000-415b-bbea-17122e16e3a6', '2026-10-29 11:47:11.859684+05:30', NULL, 'billing_admin@apexcare.com', true, 'Billing', '2026-11-01 22:05:44.625482+05:30', 'Admin', NULL, '$2a$12$Wv02erEdlVjJaFKcSu04fO2W1iHycLiBxy1Ml3njszfRxkQ/X1ncS', 'BILLING_ADMIN', '2026-11-01 22:05:44.627777+05:30', 'billing_admin_test', 2, true);
INSERT INTO public.users VALUES ('590c2848-2867-440d-89aa-96b95b452ba2', '2026-10-28 23:01:06.40572+05:30', NULL, 'testrecep6966@apexcare.com', false, 'Test', '2026-11-01 21:57:39.094837+05:30', 'Recep', NULL, '$2a$12$Wv02erEdlVjJaFKcSu04fO2W1iHycLiBxy1Ml3njszfRxkQ/X1ncS', 'RECEPTIONIST', '2026-11-01 23:34:05.837379+05:30', 'testrecep6966', 8, true);
INSERT INTO public.users VALUES ('e9a0b47d-c0b6-4dee-99c7-97315e26da3a', '2026-11-01 23:20:30.46139+05:30', NULL, 'sec_1793555412_ok@example.com', true, 'Master', '2026-11-01 23:20:30.451012+05:30', 'Admin', NULL, '$2a$12$NCPxDNhQPtGZpkkMf.VJgOIad0N4aj8qHfHluw.ey6zm.fxBqhjBe', 'ADMIN', '2026-11-01 23:20:30.46139+05:30', 'adm_1793555424_ok', 0, true);
INSERT INTO public.users VALUES ('ef873c37-479d-4c45-ad97-1d05d4e4b87e', '2026-10-28 22:25:45.19984+05:30', 'D6AAA82D', 'testdoc2399@apexcare.com', true, 'Test', '2026-11-01 22:39:21.840372+05:30', 'Doctor', NULL, '$2a$12$FpX.rwaopGWPE7npLMRD8uFHImwS.5id5K683gM8L7vZmhOxjBqSu', 'DOCTOR', '2026-11-01 22:39:21.844487+05:30', 'testdoc2399', 24, true);
INSERT INTO public.users VALUES ('a7a54829-9912-4c1e-9e6b-ea1accf4215a', '2026-10-31 09:42:14.324818+05:30', NULL, 'ujjwalsingh01102007@gmail.com', true, 'mona', '2026-11-02 15:59:05.539086+05:30', 'kumari', NULL, '$2a$12$Bqs0iOP3Mg2/hDziP3KSsO2mHl0pKFrDrQqNemWvnsJyA6spau5Sm', 'NURSE', '2026-11-02 15:59:05.636784+05:30', 'monakumari', 3, true);
INSERT INTO public.users VALUES ('34236b12-7410-4710-821c-0c458a49fafe', '2026-11-01 23:20:36.679227+05:30', NULL, 'sec_1793555412_pat@example.com', true, 'Patient', '2026-11-01 23:20:36.679227+05:30', 'User', '700255e5-9523-4656-9cc7-4cfa07b9b5f2', '$2a$12$yNbLwTJknIL5kshgWORrquuqsflf0uqOMmscjVLqZW65HiOQP/mzu', 'PATIENT', '2026-11-01 23:20:36.679227+05:30', 'pat_1793555430', 0, true);
INSERT INTO public.users VALUES ('6c9e6e30-78b4-400b-91fb-6a912f1f7454', '2026-11-01 23:31:59.979074+05:30', 'DEFAA513', 'doc_1793556112@example.com', false, 'Arun', '2026-11-01 23:32:08.459113+05:30', 'Sharma', NULL, '$2a$12$ggrNjEkS8yobBMBVpiP8iuH17FYNkEDog28FC1IeQ75BoZ54F8GRi', 'DOCTOR', '2026-11-01 23:33:47.703086+05:30', 'doc_1793556112', 3, true);
INSERT INTO public.users VALUES ('3d3dfd49-bb7a-46ae-847d-753c4dcdba1c', '2026-11-01 23:32:14.293138+05:30', NULL, 'pat_1793556112@example.com', true, 'Normal', '2026-11-01 23:32:14.293138+05:30', 'Patient', 'b4313adb-60a7-463e-947b-0af955657742', '$2a$12$VN51Y7ZA9WIsMAqUk.ddWOfmU5PJz7brdxZu.Oa9W1YBbsU5E6lYG', 'PATIENT', '2026-11-01 23:34:48.29462+05:30', 'pat_1793556112', 2, true);
INSERT INTO public.users VALUES ('c9da09a0-02ea-44d5-a665-20c01dec3662', '2026-10-30 12:40:24.191811+05:30', NULL, 'ujjwalkumarsingh01102007@gmail.com', true, 'ujjwal', '2026-11-02 15:54:46.49268+05:30', 'singh', '8346fde5-2ef7-41d2-926a-057d0e6db62c', '$2a$12$WZuYpHEkBQxyvf/WGQk.Re554YF0zNG5S5pE.qpGO5flSBqD5Tvqq', 'PATIENT', '2026-11-02 15:54:46.503717+05:30', 'ujjwalsingh', 3, true);
INSERT INTO public.users VALUES ('b4735b75-ac88-4579-9733-7e0be90ef223', '2026-10-28 21:54:19.93258+05:30', 'D8129BFA', 'mohit@gmail.com', true, 'mohit', '2026-11-02 00:05:52.736256+05:30', 'kumar', NULL, '$2a$12$FyKg7da9gPguEUb3xFm8TuA55nN/OkBehfDqHFUI7g6KgwFMvzuWm', 'DOCTOR', '2026-11-02 00:05:52.737407+05:30', 'mohitkumar', 5, true);
INSERT INTO public.users VALUES ('646d94c1-f3cf-42a0-98b2-2c19bb426fca', '2026-11-02 00:01:34.225102+05:30', NULL, 'abhiranjansingh9633@gmail.com', true, 'Abhiranjan', '2026-11-02 00:07:06.362038+05:30', 'singh', '795881cb-6bb7-47c7-a7cf-50be017c9cad', '$2a$12$Lcnhn/SYfuPe0W.XXGA5Fe/HRRedQ6eTOvnjYStJp/fFZDstyMQ.q', 'PATIENT', '2026-11-02 00:07:06.366124+05:30', 'abhiranjansingh', 2, true);
INSERT INTO public.users VALUES ('f224f518-2a41-4957-a43e-6e845560b9f9', '2026-10-30 11:36:04.729875+05:30', NULL, '2400030581@kluniversity.in', true, 'kon', '2026-11-02 15:55:10.152982+05:30', 'kumar', 'e8ebe587-b118-46c3-96f5-a99bdb5ae39f', '$2a$12$AV56AtP5zYd7o1T7XbwSbOuIdK9SC93r.Fi2ByPk90wSmzhCf4Ohy', 'PATIENT', '2026-11-02 15:55:10.180746+05:30', 'konkumar', 1, true);
INSERT INTO public.users VALUES ('074274d0-8720-481b-8c43-86a19152c2ce', '2026-11-02 16:12:21.273024+05:30', NULL, 'abhiranjansinghmath@gmail.com', true, 'rohan', '2026-11-02 16:12:21.221444+05:30', 'Kumar', '9d49df76-8a46-44bf-bfbc-11e74e796d65', '$2a$12$I2dQVndnES5GIJ1pJhyJpOcc//lXe066QMQpYBjI/ggH99oR0wUd6', 'PATIENT', '2026-11-02 16:12:21.273024+05:30', 'rohankumar', 0, true);
INSERT INTO public.users VALUES ('f4b0e0b0-f43d-4ae9-86aa-f3593a8b3df3', '2026-11-03 18:47:29.029818+05:30', NULL, 'demouser202@apexcare.com', true, 'Demo', '2026-11-03 18:47:35.566895+05:30', 'User', '31501a26-a4d1-464a-9a97-118628b576eb', '$2a$12$bqpzWmILgAQA3HoVa560EerWUG8EMaK2yvB5tPQxz2IJZDvPkpnW2', 'PATIENT', '2026-11-03 18:47:35.572562+05:30', 'demouser202', 1, true);
INSERT INTO public.users VALUES ('66f5855a-cc18-42aa-868f-8557e3c13c7e', '2026-11-03 20:43:54.964165+05:30', NULL, 'demo_patient_01@apexcare.com', true, 'Demo', '2026-11-03 20:43:54.941688+05:30', 'Patient', '1cbb39c1-d771-403c-91f5-c2ba6bef2894', '$2a$12$5vAogks0mf/ql.XaRCtgruloDGfIhPCxjxXq1XOHGjjjNs0zuVWwS', 'PATIENT', '2026-11-03 20:43:54.964165+05:30', 'demo_patient_01', 0, true);
INSERT INTO public.users VALUES ('2da011ce-725e-434f-b801-87be811d1c86', '2026-11-03 20:54:10.127881+05:30', NULL, 'student_verify@apexcare.com', true, 'Student', '2026-11-03 20:54:10.111196+05:30', 'Verified', 'aa70ef3f-6379-4cbc-a854-fe621e9b71f5', '$2a$12$W91wUKCYVN2Dj9IjnPRQ/e.n6XgMP/UN2WT3r0/iphlj4YNTz5Pui', 'PATIENT', '2026-11-03 20:54:10.127881+05:30', 'student_verify', 0, true);
INSERT INTO public.users VALUES ('f03baadc-5a01-4c5e-a139-5b81cf4da2f9', '2026-10-28 12:21:25.78628+05:30', NULL, 'superadmin@apexcare.com', true, 'Super', '2026-11-03 20:54:10.637401+05:30', 'Admin', NULL, '$2a$12$DEliW6FtOSfLEUgboe6hh.xefgsrJZ28Oov8hJzqIQ2wEvQ0nsVma', 'ADMIN', '2026-11-03 20:54:10.640758+05:30', 'superadmin', 24, true);


--
-- Name: users idx_users_email; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT idx_users_email UNIQUE (email);


--
-- Name: users idx_users_username; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT idx_users_username UNIQUE (username);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: idx_users_doctor_code; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_users_doctor_code ON public.users USING btree (doctor_code);


--
-- Name: idx_users_enabled; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_users_enabled ON public.users USING btree (enabled);


--
-- Name: idx_users_linked_patient; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_users_linked_patient ON public.users USING btree (linked_patient_id);


--
-- Name: idx_users_role; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_users_role ON public.users USING btree (role);


--
-- PostgreSQL database dump complete
--

\unrestrict Ok9gGdKhtJOTybHeAkOcymkrQIQKnrvz75gSDTyRaVogpsdywfccZg7W5OMk6jr


\connect patient_db1;

--
-- PostgreSQL database dump
--

\restrict 4l2QS6Hn51SNpcGfuAYtCaLB5wcHkJHQhyfWQL9gB33R2jB5fnxDfwgJZcCDOrh

-- Dumped from database version 17.11
-- Dumped by pg_dump version 17.11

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
-- Name: admission_records; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.admission_records (
    admitted_at timestamp(6) with time zone NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    discharged_at timestamp(6) with time zone,
    updated_at timestamp(6) with time zone,
    version bigint,
    admitting_doctor_id uuid,
    bed_id uuid NOT NULL,
    created_by uuid NOT NULL,
    id uuid NOT NULL,
    patient_id uuid NOT NULL,
    updated_by uuid,
    bed_number character varying(32) NOT NULL,
    status character varying(32) NOT NULL,
    ward_type character varying(32) NOT NULL,
    patient_name character varying(160) NOT NULL,
    admission_reason character varying(1000),
    discharge_summary text,
    bill_id uuid,
    billed boolean,
    daily_rate numeric(10,2),
    stay_days integer,
    total_charge numeric(12,2),
    CONSTRAINT admission_records_status_check CHECK (((status)::text = ANY (ARRAY[('ADMITTED'::character varying)::text, ('DISCHARGED'::character varying)::text]))),
    CONSTRAINT admission_records_ward_type_check CHECK (((ward_type)::text = ANY (ARRAY[('GENERAL'::character varying)::text, ('ICU'::character varying)::text, ('MATERNITY'::character varying)::text, ('PEDIATRIC'::character varying)::text, ('ISOLATION'::character varying)::text, ('EMERGENCY'::character varying)::text])))
);


--
-- Name: doctor_referrals; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.doctor_referrals (
    accepted_at timestamp(6) with time zone,
    completed_at timestamp(6) with time zone,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone,
    version bigint,
    id uuid NOT NULL,
    patient_id uuid NOT NULL,
    referred_doctor_id uuid,
    referring_doctor_id uuid NOT NULL,
    priority character varying(32) NOT NULL,
    status character varying(32) NOT NULL,
    target_specialty character varying(64) NOT NULL,
    referred_doctor_name character varying(100),
    referring_doctor_name character varying(100),
    decline_reason character varying(500),
    completion_notes character varying(2000),
    referral_question character varying(2000),
    clinical_summary text,
    CONSTRAINT doctor_referrals_priority_check CHECK (((priority)::text = ANY (ARRAY[('ROUTINE'::character varying)::text, ('URGENT'::character varying)::text, ('EMERGENCY'::character varying)::text]))),
    CONSTRAINT doctor_referrals_status_check CHECK (((status)::text = ANY (ARRAY[('PENDING'::character varying)::text, ('ACCEPTED'::character varying)::text, ('DECLINED'::character varying)::text, ('COMPLETED'::character varying)::text, ('CANCELLED'::character varying)::text]))),
    CONSTRAINT doctor_referrals_target_specialty_check CHECK (((target_specialty)::text = ANY (ARRAY[('GENERAL_MEDICINE'::character varying)::text, ('CARDIOLOGY'::character varying)::text, ('NEUROLOGY'::character varying)::text, ('PEDIATRICS'::character varying)::text, ('SURGERY'::character varying)::text, ('ONCOLOGY'::character varying)::text, ('OTHER'::character varying)::text])))
);


--
-- Name: hipaa_audit_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.hipaa_audit_logs (
    event_timestamp timestamp(6) with time zone NOT NULL,
    actor_id uuid NOT NULL,
    id uuid NOT NULL,
    actor_role character varying(32) NOT NULL,
    ip_address character varying(45),
    action character varying(64) NOT NULL,
    resource_id character varying(64),
    resource_type character varying(64) NOT NULL,
    actor_username character varying(80) NOT NULL,
    details character varying(2000),
    CONSTRAINT hipaa_audit_logs_action_check CHECK (((action)::text = ANY (ARRAY[('EXPORT_FHIR'::character varying)::text, ('CREATE'::character varying)::text, ('READ'::character varying)::text, ('UPDATE'::character varying)::text, ('DELETE'::character varying)::text, ('LOGIN'::character varying)::text, ('LOGOUT'::character varying)::text, ('CREATE_REFERRAL'::character varying)::text, ('UPDATE_REFERRAL_STATUS'::character varying)::text, ('CREATE_PATIENT'::character varying)::text, ('UPDATE_EMR'::character varying)::text, ('DELETE_PATIENT'::character varying)::text, ('VIEW_EMR'::character varying)::text, ('ADMIT_PATIENT'::character varying)::text, ('DISCHARGE_PATIENT'::character varying)::text, ('MARK_BED_READY'::character varying)::text]))),
    CONSTRAINT hipaa_audit_logs_actor_role_check CHECK (((actor_role)::text = ANY (ARRAY[('ADMIN'::character varying)::text, ('DOCTOR'::character varying)::text, ('NURSE'::character varying)::text, ('PATIENT'::character varying)::text, ('RECEPTIONIST'::character varying)::text, ('BILLING_ADMIN'::character varying)::text, ('LAB_TECHNICIAN'::character varying)::text, ('SYSTEM'::character varying)::text]))),
    CONSTRAINT hipaa_audit_logs_resource_type_check CHECK (((resource_type)::text = ANY (ARRAY[('PATIENT'::character varying)::text, ('PATIENT_EMR'::character varying)::text, ('AUDIT_LOG'::character varying)::text, ('SYSTEM'::character varying)::text, ('REFERRAL'::character varying)::text, ('ADMISSION_RECORD'::character varying)::text, ('BED'::character varying)::text])))
);


--
-- Name: hospital_beds; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.hospital_beds (
    daily_rate numeric(10,2) NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    last_discharged_at timestamp(6) with time zone,
    last_occupied_at timestamp(6) with time zone,
    last_sanitized_at timestamp(6) with time zone,
    updated_at timestamp(6) with time zone,
    version bigint,
    current_patient_id uuid,
    id uuid NOT NULL,
    last_sanitized_by uuid,
    bed_number character varying(32) NOT NULL,
    status character varying(32) NOT NULL,
    ward_type character varying(32) NOT NULL,
    current_patient_name character varying(160),
    CONSTRAINT hospital_beds_status_check CHECK (((status)::text = ANY (ARRAY[('AVAILABLE'::character varying)::text, ('OCCUPIED'::character varying)::text, ('CLEANING'::character varying)::text, ('OUT_OF_SERVICE'::character varying)::text]))),
    CONSTRAINT hospital_beds_ward_type_check CHECK (((ward_type)::text = ANY (ARRAY[('GENERAL'::character varying)::text, ('ICU'::character varying)::text, ('MATERNITY'::character varying)::text, ('PEDIATRIC'::character varying)::text, ('ISOLATION'::character varying)::text, ('EMERGENCY'::character varying)::text])))
);


--
-- Name: patient_vitals_telemetry; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.patient_vitals_telemetry (
    diastolic_bp integer,
    heart_rate integer,
    news2score integer,
    on_supplemental_oxygen boolean NOT NULL,
    respiratory_rate integer,
    single_param_critical boolean,
    spo2 integer,
    systolic_bp integer,
    temperature numeric(4,1),
    recorded_at timestamp(6) with time zone NOT NULL,
    consciousness character varying(16) NOT NULL,
    id uuid NOT NULL,
    patient_id uuid NOT NULL,
    recorded_by uuid NOT NULL,
    spo2scale character varying(16),
    risk_level character varying(32),
    source character varying(32) NOT NULL,
    clinical_alert character varying(500),
    weight numeric(5,2),
    CONSTRAINT patient_vitals_telemetry_consciousness_check CHECK (((consciousness)::text = ANY (ARRAY[('ALERT'::character varying)::text, ('CONFUSION'::character varying)::text, ('VOICE'::character varying)::text, ('PAIN'::character varying)::text, ('UNRESPONSIVE'::character varying)::text]))),
    CONSTRAINT patient_vitals_telemetry_diastolic_bp_check CHECK (((diastolic_bp >= 0) AND (diastolic_bp <= 200))),
    CONSTRAINT patient_vitals_telemetry_heart_rate_check CHECK (((heart_rate >= 0) AND (heart_rate <= 300))),
    CONSTRAINT patient_vitals_telemetry_respiratory_rate_check CHECK (((respiratory_rate >= 0) AND (respiratory_rate <= 80))),
    CONSTRAINT patient_vitals_telemetry_risk_level_check CHECK (((risk_level)::text = ANY (ARRAY[('LOW'::character varying)::text, ('MEDIUM'::character varying)::text, ('HIGH_EMERGENCY'::character varying)::text]))),
    CONSTRAINT patient_vitals_telemetry_source_check CHECK (((source)::text = ANY (ARRAY[('NURSE_MANUAL'::character varying)::text, ('DOCTOR_MANUAL'::character varying)::text, ('IOT_DEVICE'::character varying)::text]))),
    CONSTRAINT patient_vitals_telemetry_spo2_check CHECK (((spo2 <= 100) AND (spo2 >= 0))),
    CONSTRAINT patient_vitals_telemetry_spo2scale_check CHECK (((spo2scale)::text = ANY (ARRAY[('SCALE_1'::character varying)::text, ('SCALE_2'::character varying)::text]))),
    CONSTRAINT patient_vitals_telemetry_systolic_bp_check CHECK (((systolic_bp >= 20) AND (systolic_bp <= 300)))
);


--
-- Name: patients; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.patients (
    date_of_birth date NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    version bigint,
    blood_group character varying(16),
    id uuid NOT NULL,
    gender character varying(20) NOT NULL,
    phone character varying(20) NOT NULL,
    status character varying(20) NOT NULL,
    unique_patient_id character varying(32),
    first_name character varying(80) NOT NULL,
    last_name character varying(80) NOT NULL,
    emergency_contact character varying(120),
    email character varying(160),
    allergies character varying(1000),
    medical_history character varying(2000),
    address character varying(255),
    CONSTRAINT patients_blood_group_check CHECK (((blood_group)::text = ANY (ARRAY[('A_POSITIVE'::character varying)::text, ('A_NEGATIVE'::character varying)::text, ('B_POSITIVE'::character varying)::text, ('B_NEGATIVE'::character varying)::text, ('AB_POSITIVE'::character varying)::text, ('AB_NEGATIVE'::character varying)::text, ('O_POSITIVE'::character varying)::text, ('O_NEGATIVE'::character varying)::text]))),
    CONSTRAINT patients_gender_check CHECK (((gender)::text = ANY (ARRAY[('MALE'::character varying)::text, ('FEMALE'::character varying)::text, ('OTHER'::character varying)::text, ('PREFER_NOT_TO_SAY'::character varying)::text]))),
    CONSTRAINT patients_status_check CHECK (((status)::text = ANY (ARRAY[('ACTIVE'::character varying)::text, ('DORMANT'::character varying)::text, ('DISCHARGED'::character varying)::text, ('TRANSFERRED'::character varying)::text, ('MERGED'::character varying)::text, ('DECEASED'::character varying)::text, ('INACTIVE'::character varying)::text])))
);


--
-- Data for Name: admission_records; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.admission_records VALUES ('2026-10-28 12:34:29.544511+05:30', '2026-10-28 12:34:29.544511+05:30', NULL, NULL, 0, NULL, 'c6ac8eb5-da58-4910-8cab-cc888199dc0e', '76d954d6-234e-499e-95a7-e941fa2de6f1', 'ec2fa230-7c1d-4a46-a833-e2b74b2a9a1f', '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', NULL, 'GEN-101', 'ADMITTED', 'GENERAL', 'Rahul Kumar', 'Admitted for post-op observation', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.admission_records VALUES ('2026-10-28 14:24:28.936769+05:30', '2026-10-28 14:24:28.936769+05:30', NULL, NULL, 0, 'f03baadc-5a01-4c5e-a139-5b81cf4da2f9', '0da16a8f-cc4f-4716-bed2-1110df228014', 'f03baadc-5a01-4c5e-a139-5b81cf4da2f9', '184a29c6-df9b-44e4-aaae-4369851308d5', '8a116705-25fd-4bc5-8d8b-50113521a0d4', NULL, 'ICU-202', 'ADMITTED', 'ICU', 'Vikram Malhotra', 'Admitted to ward bed', NULL, NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.admission_records VALUES ('2026-10-28 21:08:35.794863+05:30', '2026-10-28 21:08:35.794863+05:30', '2026-10-28 21:08:59.723+05:30', '2026-10-28 21:08:59.736301+05:30', 1, '76d954d6-234e-499e-95a7-e941fa2de6f1', 'ab523a50-b326-4922-87fb-54bcd996ce9d', '76d954d6-234e-499e-95a7-e941fa2de6f1', '26c60b4f-4c41-4c32-bb9c-b5cf50f9b24d', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', '76d954d6-234e-499e-95a7-e941fa2de6f1', 'MAT-302', 'DISCHARGED', 'MATERNITY', 'Neha Gupta', 'Admitted to ward bed', '17585', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.admission_records VALUES ('2026-10-28 12:34:29.554048+05:30', '2026-10-28 12:34:29.554048+05:30', '2026-10-28 21:52:24.474102+05:30', '2026-10-28 21:52:24.625054+05:30', 1, NULL, 'd82d1916-9a12-4289-98b0-73022a3d129d', '76d954d6-234e-499e-95a7-e941fa2de6f1', '41c16246-7347-45ab-adf4-0ba31f659deb', 'c728247e-f6d8-43a8-b0e0-0df0f604a67c', 'c9ef22e5-0414-4d86-bcc9-b1fb281d8a92', 'ICU-201', 'DISCHARGED', 'ICU', 'Rohan Verma', 'Cardiac monitoring in CCU', '17586', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.admission_records VALUES ('2026-10-28 21:52:39.765938+05:30', '2026-10-28 21:52:39.765938+05:30', '2026-10-29 12:03:44.179933+05:30', '2026-10-29 12:03:44.429925+05:30', 1, 'c9ef22e5-0414-4d86-bcc9-b1fb281d8a92', '65026527-663b-483e-b6eb-f3d9d0632f28', 'c9ef22e5-0414-4d86-bcc9-b1fb281d8a92', 'fb8107ad-158e-436a-9ca9-cb5b06b58df2', 'c728247e-f6d8-43a8-b0e0-0df0f604a67c', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'ER-01', 'DISCHARGED', 'EMERGENCY', 'Rohan Verma', 'Admitted to ward bed', '17595', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.admission_records VALUES ('2026-10-29 12:03:55.870295+05:30', '2026-10-29 12:03:55.870295+05:30', '2026-10-29 12:04:13.702289+05:30', '2026-10-29 12:04:13.71464+05:30', 1, 'b4735b75-ac88-4579-9733-7e0be90ef223', '74e218c4-ded1-47bb-bb42-bb7fd0a3a353', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'ad392efb-547c-4963-95dd-110da4aeb4d4', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'ER-02', 'DISCHARGED', 'EMERGENCY', 'Neha Gupta', 'Admitted to ward bed', '17596', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.admission_records VALUES ('2026-10-29 12:04:21.976743+05:30', '2026-10-29 12:04:21.976743+05:30', '2026-10-29 13:08:27.633049+05:30', '2026-10-29 13:08:28.226607+05:30', 1, 'b4735b75-ac88-4579-9733-7e0be90ef223', '3499a79b-f3c4-4c74-95c8-77fe8c52af0e', 'b4735b75-ac88-4579-9733-7e0be90ef223', '15a4e6d0-b0db-452b-8cc9-0812a3d3a471', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', '00000000-0000-0000-0000-000000000001', 'ER-03', 'DISCHARGED', 'EMERGENCY', 'Neha Gupta', 'Admitted to ward bed', '17610', '1656f235-2a15-4b0f-8a72-4b2a22ad7dbe', true, 4000.00, 1, 4000.00);
INSERT INTO public.admission_records VALUES ('2026-10-29 13:08:46.34992+05:30', '2026-10-29 13:08:46.34992+05:30', NULL, NULL, 0, '00000000-0000-0000-0000-000000000001', '3499a79b-f3c4-4c74-95c8-77fe8c52af0e', '00000000-0000-0000-0000-000000000001', '0ef5c7b2-2c2c-48b9-99ad-db5132640096', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', NULL, 'ER-03', 'ADMITTED', 'EMERGENCY', 'Neha Gupta', 'Acute observation and telemetry', NULL, NULL, false, 4000.00, NULL, NULL);
INSERT INTO public.admission_records VALUES ('2026-10-29 13:24:50.649905+05:30', '2026-10-29 13:24:50.649905+05:30', NULL, NULL, 0, '59fc0482-ee63-41b1-99e6-1a58f44d59ff', '53f70e14-c6de-411c-b4f7-ea5ce536c8e9', '59fc0482-ee63-41b1-99e6-1a58f44d59ff', 'f8683fe0-429a-40cb-a901-04b5e18d9a8e', 'c728247e-f6d8-43a8-b0e0-0df0f604a67c', NULL, 'PED-401', 'ADMITTED', 'PEDIATRIC', 'Rohan Verma', 'Admitted to ward bed', NULL, NULL, false, 2500.00, NULL, NULL);
INSERT INTO public.admission_records VALUES ('2026-10-31 09:25:37.672368+05:30', '2026-10-31 09:25:37.672368+05:30', NULL, NULL, 0, 'b4735b75-ac88-4579-9733-7e0be90ef223', 'a9105323-667e-4707-b063-ffb50356ea31', 'b4735b75-ac88-4579-9733-7e0be90ef223', '6804cf82-789c-46b6-948d-baac2b59d8f0', 'c0f53c70-78e5-4023-a408-56712e3d55b5', NULL, 'GEN-103', 'ADMITTED', 'GENERAL', 'helllo Kumar', 'Admitted to ward bed', NULL, NULL, false, 1500.00, NULL, NULL);
INSERT INTO public.admission_records VALUES ('2026-11-01 22:39:22.873529+05:30', '2026-11-01 22:39:22.873529+05:30', '2026-11-01 22:39:23.015783+05:30', '2026-11-01 22:39:23.645886+05:30', 1, 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', '74e218c4-ded1-47bb-bb42-bb7fd0a3a353', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'c7b9ddec-ee70-4978-aef2-194cb38ab18f', '5a8ccec4-1782-4651-951c-de71ae985509', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'ER-02', 'DISCHARGED', 'EMERGENCY', 'Ramesh Gupta', 'Observation in emergency ward', 'Patient stabilized and cleared for discharge. Cleaning ordered.', 'a5f6554b-9fb5-4ec5-bba2-89f1dabf160e', true, 4000.00, 1, 4000.00);


--
-- Data for Name: doctor_referrals; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.doctor_referrals VALUES (NULL, NULL, '2026-11-01 20:41:33.022994+05:30', NULL, 0, 'ac07e7d1-67de-408c-a2ca-5511d2081368', '5a8ccec4-1782-4651-951c-de71ae985509', NULL, 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'ROUTINE', 'PENDING', 'CARDIOLOGY', NULL, 'testdoc2399', NULL, NULL, 'Evaluate for CAD', '17612');
INSERT INTO public.doctor_referrals VALUES (NULL, NULL, '2026-11-01 20:47:14.831868+05:30', NULL, 0, '60192267-ea8b-4ed4-8f49-d8b8261abf0d', '5a8ccec4-1782-4651-951c-de71ae985509', NULL, 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'ROUTINE', 'PENDING', 'GENERAL_MEDICINE', NULL, 'testdoc2399', NULL, NULL, 'Test referral question', '17615');
INSERT INTO public.doctor_referrals VALUES (NULL, NULL, '2026-11-01 20:47:14.862447+05:30', NULL, 0, '24b16a03-a2e5-4ab3-a1e9-6ee04286ada6', '5a8ccec4-1782-4651-951c-de71ae985509', NULL, 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'ROUTINE', 'PENDING', 'CARDIOLOGY', NULL, 'testdoc2399', NULL, NULL, 'Test referral question', '17616');
INSERT INTO public.doctor_referrals VALUES (NULL, NULL, '2026-11-01 20:47:14.889543+05:30', NULL, 0, '02d94ba1-66a9-4957-b70f-42d5e3c32acb', '5a8ccec4-1782-4651-951c-de71ae985509', NULL, 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'ROUTINE', 'PENDING', 'PEDIATRICS', NULL, 'testdoc2399', NULL, NULL, 'Test referral question', '17617');
INSERT INTO public.doctor_referrals VALUES (NULL, NULL, '2026-11-01 20:47:14.617476+05:30', '2026-11-01 20:47:35.80495+05:30', 1, '855ddfb1-fbee-470e-bddb-aec1b79a4b70', '5a8ccec4-1782-4651-951c-de71ae985509', NULL, 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'ROUTINE', 'CANCELLED', 'CARDIOLOGY', NULL, 'testdoc2399', NULL, NULL, 'Test referral question', '17618');
INSERT INTO public.doctor_referrals VALUES ('2026-11-01 20:47:42.995062+05:30', NULL, '2026-11-01 20:47:14.800135+05:30', '2026-11-01 20:47:42.999064+05:30', 1, '71b50cd1-d724-484a-9744-6db13f467cae', '5a8ccec4-1782-4651-951c-de71ae985509', 'f03baadc-5a01-4c5e-a139-5b81cf4da2f9', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'ROUTINE', 'ACCEPTED', 'NEUROLOGY', 'superadmin', 'testdoc2399', NULL, NULL, 'Test referral question', '17619');
INSERT INTO public.doctor_referrals VALUES (NULL, NULL, '2026-11-01 20:48:12.391427+05:30', NULL, 0, '64cf649a-008d-4218-b16f-f11f8adb98b5', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', NULL, 'b4735b75-ac88-4579-9733-7e0be90ef223', 'URGENT', 'PENDING', 'OTHER', NULL, 'mohitkumar', NULL, NULL, '', '17620');
INSERT INTO public.doctor_referrals VALUES (NULL, NULL, '2026-11-01 20:50:59.126692+05:30', NULL, 0, '82a3d934-98ae-4c1c-9a75-1f78b8104587', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', NULL, 'b4735b75-ac88-4579-9733-7e0be90ef223', 'URGENT', 'PENDING', 'CARDIOLOGY', NULL, 'mohitkumar', NULL, NULL, '', '17621');
INSERT INTO public.doctor_referrals VALUES (NULL, NULL, '2026-11-01 20:56:12.20271+05:30', NULL, 0, '120287dd-de40-4f94-9a81-cbfbc004b868', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', NULL, 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'URGENT', 'PENDING', 'CARDIOLOGY', NULL, 'testdoc2399', NULL, NULL, 'Immediate ECG and echocardiogram evaluation requested.', 'Patient presenting with acute chest discomfort and tachycardia.');
INSERT INTO public.doctor_referrals VALUES (NULL, NULL, '2026-11-01 21:45:17.976114+05:30', NULL, 0, '8667f2fd-ac5c-4a6d-a3ad-d81af9cab94e', '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', NULL, 'b4735b75-ac88-4579-9733-7e0be90ef223', 'EMERGENCY', 'PENDING', 'SURGERY', NULL, 'mohitkumar', NULL, NULL, '', '...');
INSERT INTO public.doctor_referrals VALUES (NULL, NULL, '2026-11-02 00:04:02.026472+05:30', NULL, 0, '9897c0e0-dbc1-469b-82bc-1e7289c7619e', '795881cb-6bb7-47c7-a7cf-50be017c9cad', NULL, 'b4735b75-ac88-4579-9733-7e0be90ef223', 'ROUTINE', 'PENDING', 'CARDIOLOGY', NULL, 'mohitkumar', NULL, NULL, '', 'normal');


--
-- Data for Name: hipaa_audit_logs; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.hipaa_audit_logs VALUES ('2026-09-21 13:06:17.890795+05:30', 'a8c99a98-7930-4b1a-bf30-95b510cd0892', '5fdf5af4-58b7-4cec-b382-3f1ac2dc0bbb', 'DOCTOR', NULL, 'CREATE_PATIENT', '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', 'PATIENT_EMR', 'doctor_rajesh', 'Patient registered: ACP-2026-000001');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-09-22 11:36:45.81587+05:30', 'd8c3d773-4d92-48da-b84b-82c794417db2', '54a82783-ac66-4920-a2c9-36fa97760ca0', 'DOCTOR', NULL, 'CREATE_PATIENT', 'c728247e-f6d8-43a8-b0e0-0df0f604a67c', 'PATIENT_EMR', 'dr_ananya_sharma', 'Patient registered: ACP-2026-000002');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-09-22 14:26:05.044189+05:30', '799de6e5-247e-417c-abf6-280c7536176e', '8de49e4a-bf0f-400f-8253-2855e0005493', 'DOCTOR', NULL, 'CREATE_PATIENT', '8a116705-25fd-4bc5-8d8b-50113521a0d4', 'PATIENT_EMR', 'dr_rajesh_kumar', 'Patient registered: ACP-2026-000003');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-09-22 15:00:29.826719+05:30', 'fc0a14ff-9843-4868-af29-6a0e0741aeb8', '12b98118-0b83-4961-8a22-735db8327a03', 'DOCTOR', NULL, 'CREATE_PATIENT', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'PATIENT_EMR', 'dr_amit_verma', 'Patient registered: ACP-2026-000004');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-28 11:23:03.339921+05:30', '76d954d6-234e-499e-95a7-e941fa2de6f1', '90a3de73-e4c6-4501-ac35-8c698054bc22', 'ADMIN', NULL, 'DELETE_PATIENT', 'aa7e1065-c94e-49f6-8d61-5385dfe19c59', 'PATIENT_EMR', 'sohankumar', 'Patient record deactivated');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-28 12:50:58.72314+05:30', 'f03baadc-5a01-4c5e-a139-5b81cf4da2f9', '2cfd33e4-36be-4716-92c5-7824e47d111c', 'ADMIN', NULL, 'MARK_BED_READY', '74e218c4-ded1-47bb-bb42-bb7fd0a3a353', 'BED', 'superadmin', 'Marked bed ER-02 ready for next patient');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-28 14:24:28.947321+05:30', 'f03baadc-5a01-4c5e-a139-5b81cf4da2f9', '9c78d29c-a2f6-4b71-87d1-e2653649c070', 'ADMIN', NULL, 'ADMIT_PATIENT', '184a29c6-df9b-44e4-aaae-4369851308d5', 'ADMISSION_RECORD', 'superadmin', 'Admitted patient 8a116705-25fd-4bc5-8d8b-50113521a0d4 to bed ICU-202');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-28 21:08:35.813039+05:30', '76d954d6-234e-499e-95a7-e941fa2de6f1', 'df761e9f-bd89-4e0d-a5a7-ff05b109fede', 'ADMIN', NULL, 'ADMIT_PATIENT', '26c60b4f-4c41-4c32-bb9c-b5cf50f9b24d', 'ADMISSION_RECORD', 'sohankumar', 'Admitted patient 66699d3f-0624-4d5e-89e6-d75eb9d0e791 to bed MAT-302');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-28 21:08:51.173449+05:30', '76d954d6-234e-499e-95a7-e941fa2de6f1', '3ace3614-829e-45c2-a98d-684e95577652', 'ADMIN', NULL, 'MARK_BED_READY', 'a9105323-667e-4707-b063-ffb50356ea31', 'BED', 'sohankumar', 'Marked bed GEN-103 ready for next patient');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-28 21:08:59.726315+05:30', '76d954d6-234e-499e-95a7-e941fa2de6f1', 'f9457199-8ec5-4393-ab2e-a65662f54074', 'ADMIN', NULL, 'DISCHARGE_PATIENT', '26c60b4f-4c41-4c32-bb9c-b5cf50f9b24d', 'ADMISSION_RECORD', 'sohankumar', 'Discharged patient from bed MAT-302');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-28 21:52:24.491255+05:30', 'c9ef22e5-0414-4d86-bcc9-b1fb281d8a92', '2fb6ad5c-28af-40c3-b5c4-36f05c352292', 'NURSE', NULL, 'DISCHARGE_PATIENT', '41c16246-7347-45ab-adf4-0ba31f659deb', 'ADMISSION_RECORD', 'rohitkumar', 'Discharged patient from bed ICU-201');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-28 21:52:39.765938+05:30', 'c9ef22e5-0414-4d86-bcc9-b1fb281d8a92', '832aeec2-9bca-4789-91bf-5b6be6f8502c', 'NURSE', NULL, 'ADMIT_PATIENT', 'fb8107ad-158e-436a-9ca9-cb5b06b58df2', 'ADMISSION_RECORD', 'rohitkumar', 'Admitted patient c728247e-f6d8-43a8-b0e0-0df0f604a67c to bed ER-01');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-29 12:03:44.269328+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', '4aa8d2a6-3fc3-4f35-9c0e-2cc4b6ce266a', 'DOCTOR', NULL, 'DISCHARGE_PATIENT', 'fb8107ad-158e-436a-9ca9-cb5b06b58df2', 'ADMISSION_RECORD', 'mohitkumar', 'Discharged patient from bed ER-01');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-29 12:03:55.870295+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', '0facd560-026d-4c73-ae38-b088ed0ecfd2', 'DOCTOR', NULL, 'ADMIT_PATIENT', 'ad392efb-547c-4963-95dd-110da4aeb4d4', 'ADMISSION_RECORD', 'mohitkumar', 'Admitted patient 66699d3f-0624-4d5e-89e6-d75eb9d0e791 to bed ER-02');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-29 12:04:13.704085+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', '3812cab0-79af-4946-a098-bf6232b46257', 'DOCTOR', NULL, 'DISCHARGE_PATIENT', 'ad392efb-547c-4963-95dd-110da4aeb4d4', 'ADMISSION_RECORD', 'mohitkumar', 'Discharged patient from bed ER-02');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-29 12:04:21.977742+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', '2007d760-81a5-4d72-bb3d-9f7bf426c09f', 'DOCTOR', NULL, 'ADMIT_PATIENT', '15a4e6d0-b0db-452b-8cc9-0812a3d3a471', 'ADMISSION_RECORD', 'mohitkumar', 'Admitted patient 66699d3f-0624-4d5e-89e6-d75eb9d0e791 to bed ER-03');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-29 13:08:28.054923+05:30', '00000000-0000-0000-0000-000000000001', 'bd2d4899-2427-4ef6-8d2a-90457c5acac0', 'ADMIN', NULL, 'DISCHARGE_PATIENT', '15a4e6d0-b0db-452b-8cc9-0812a3d3a471', 'ADMISSION_RECORD', 'admin', 'Discharged patient from bed ER-03 (Stay: 1 days, Total Charge: 4000.00)');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-29 13:08:37.488092+05:30', '00000000-0000-0000-0000-000000000001', 'aedb34db-5439-4701-8b3a-51ad3dfdeb39', 'ADMIN', NULL, 'MARK_BED_READY', '3499a79b-f3c4-4c74-95c8-77fe8c52af0e', 'BED', 'admin', 'Marked bed ER-03 AVAILABLE');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-29 13:08:46.350917+05:30', '00000000-0000-0000-0000-000000000001', 'e33727b4-7455-4f2e-831e-2170d6a6520d', 'ADMIN', NULL, 'ADMIT_PATIENT', '0ef5c7b2-2c2c-48b9-99ad-db5132640096', 'ADMISSION_RECORD', 'admin', 'Admitted patient 66699d3f-0624-4d5e-89e6-d75eb9d0e791 to bed ER-03');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-29 13:24:33.708352+05:30', '59fc0482-ee63-41b1-99e6-1a58f44d59ff', '643d8864-c9de-439a-99f3-742ba2169d1a', 'RECEPTIONIST', NULL, 'MARK_BED_READY', 'ab523a50-b326-4922-87fb-54bcd996ce9d', 'BED', 'ujjwalkumar', 'Marked bed MAT-302 AVAILABLE');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-29 13:24:40.499427+05:30', '59fc0482-ee63-41b1-99e6-1a58f44d59ff', 'dd7d75bf-e4f5-4704-b839-22ce579dab4d', 'RECEPTIONIST', NULL, 'MARK_BED_READY', '65026527-663b-483e-b6eb-f3d9d0632f28', 'BED', 'ujjwalkumar', 'Marked bed ER-01 AVAILABLE');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-29 13:24:50.652906+05:30', '59fc0482-ee63-41b1-99e6-1a58f44d59ff', 'f84d5a0e-fe54-47ea-9739-8f9287a79e71', 'RECEPTIONIST', NULL, 'ADMIT_PATIENT', 'f8683fe0-429a-40cb-a901-04b5e18d9a8e', 'ADMISSION_RECORD', 'ujjwalkumar', 'Admitted patient c728247e-f6d8-43a8-b0e0-0df0f604a67c to bed PED-401');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-31 09:21:34.093477+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', '3acf21fc-19cc-41a8-9eaf-e29f4bd82235', 'DOCTOR', NULL, 'CREATE_PATIENT', 'c0f53c70-78e5-4023-a408-56712e3d55b5', 'PATIENT_EMR', 'mohitkumar', 'Patient registered: ACP-2026-000008');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-10-31 09:25:37.672368+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', '640a2917-9882-4888-90df-2fa40a4f16a3', 'DOCTOR', NULL, 'ADMIT_PATIENT', '6804cf82-789c-46b6-948d-baac2b59d8f0', 'ADMISSION_RECORD', 'mohitkumar', 'Admitted patient c0f53c70-78e5-4023-a408-56712e3d55b5 to bed GEN-103');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 20:05:12.311483+05:30', 'f03baadc-5a01-4c5e-a139-5b81cf4da2f9', '1e1b75e3-f407-471c-9a34-ebffea8fbd27', 'ADMIN', NULL, 'CREATE_PATIENT', '5a8ccec4-1782-4651-951c-de71ae985509', 'PATIENT_EMR', 'superadmin', 'Patient registered: ACP-2026-000009');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 20:41:33.02648+05:30', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'd30db168-657a-40a9-ad33-cbd2ff8f6487', 'DOCTOR', NULL, 'CREATE_REFERRAL', 'ac07e7d1-67de-408c-a2ca-5511d2081368', 'REFERRAL', 'testdoc2399', 'Referral created for patient 5a8ccec4-1782-4651-951c-de71ae985509 to specialty CARDIOLOGY');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 20:47:14.632272+05:30', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', '8fcfdc4a-85ca-4ecf-9c75-915a3ed364dd', 'DOCTOR', NULL, 'CREATE_REFERRAL', '855ddfb1-fbee-470e-bddb-aec1b79a4b70', 'REFERRAL', 'testdoc2399', 'Referral created for patient 5a8ccec4-1782-4651-951c-de71ae985509 to specialty CARDIOLOGY');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 20:47:14.800679+05:30', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', '90d49785-78aa-4661-8266-8ce78027f152', 'DOCTOR', NULL, 'CREATE_REFERRAL', '71b50cd1-d724-484a-9744-6db13f467cae', 'REFERRAL', 'testdoc2399', 'Referral created for patient 5a8ccec4-1782-4651-951c-de71ae985509 to specialty NEUROLOGY');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 20:47:14.83287+05:30', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', '7e9db1a4-3514-4777-9c64-4a27a2e9f733', 'DOCTOR', NULL, 'CREATE_REFERRAL', '60192267-ea8b-4ed4-8f49-d8b8261abf0d', 'REFERRAL', 'testdoc2399', 'Referral created for patient 5a8ccec4-1782-4651-951c-de71ae985509 to specialty GENERAL_MEDICINE');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 20:47:14.863446+05:30', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'd527e267-9906-4f65-8d02-8e2d9f0817f5', 'DOCTOR', NULL, 'CREATE_REFERRAL', '24b16a03-a2e5-4ab3-a1e9-6ee04286ada6', 'REFERRAL', 'testdoc2399', 'Referral created for patient 5a8ccec4-1782-4651-951c-de71ae985509 to specialty CARDIOLOGY');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 20:47:14.890556+05:30', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'c9333444-0832-4f29-9a89-5bb80d9b2cc9', 'DOCTOR', NULL, 'CREATE_REFERRAL', '02d94ba1-66a9-4957-b70f-42d5e3c32acb', 'REFERRAL', 'testdoc2399', 'Referral created for patient 5a8ccec4-1782-4651-951c-de71ae985509 to specialty PEDIATRICS');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 20:47:35.799962+05:30', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', '932b4208-a66c-42f4-9b43-9f219c49f072', 'DOCTOR', NULL, 'UPDATE_REFERRAL_STATUS', '855ddfb1-fbee-470e-bddb-aec1b79a4b70', 'REFERRAL', 'testdoc2399', 'Referral status ??? CANCELLED');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 20:47:42.997065+05:30', 'f03baadc-5a01-4c5e-a139-5b81cf4da2f9', '468275ee-0b44-4537-8a1f-c4788b047487', 'ADMIN', NULL, 'UPDATE_REFERRAL_STATUS', '71b50cd1-d724-484a-9744-6db13f467cae', 'REFERRAL', 'superadmin', 'Referral status ??? ACCEPTED');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 20:48:12.393938+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'd0669caf-bc55-4863-825e-e5c4647b2fd1', 'DOCTOR', NULL, 'CREATE_REFERRAL', '64cf649a-008d-4218-b16f-f11f8adb98b5', 'REFERRAL', 'mohitkumar', 'Referral created for patient 66699d3f-0624-4d5e-89e6-d75eb9d0e791 to specialty OTHER');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 20:50:16.630897+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', '93b4b1c0-f81f-4eca-8e79-117fa92a050e', 'DOCTOR', NULL, 'VIEW_EMR', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'PATIENT_EMR', 'mohitkumar', 'Vitals recorded, NEWS2=0');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 20:50:59.126692+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', '677c63a5-3b00-48ff-ace4-c8304477569c', 'DOCTOR', NULL, 'CREATE_REFERRAL', '82a3d934-98ae-4c1c-9a75-1f78b8104587', 'REFERRAL', 'mohitkumar', 'Referral created for patient 66699d3f-0624-4d5e-89e6-d75eb9d0e791 to specialty CARDIOLOGY');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 20:56:12.218722+05:30', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'bbf62db0-4db4-4e01-8b31-ef9035e471a2', 'DOCTOR', NULL, 'CREATE_REFERRAL', '120287dd-de40-4f94-9a81-cbfbc004b868', 'REFERRAL', 'testdoc2399', 'Referral created for patient 66699d3f-0624-4d5e-89e6-d75eb9d0e791 to specialty CARDIOLOGY');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 21:07:51.833894+05:30', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', '143bd9c8-29c3-47c1-8a18-b9fe5789b7d4', 'DOCTOR', NULL, 'VIEW_EMR', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'PATIENT_EMR', 'testdoc2399', 'Vitals recorded, NEWS2=0');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 21:43:00.938228+05:30', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'ad2d8521-adf5-4ac4-b1e7-0bd8dfe09dca', 'DOCTOR', NULL, 'VIEW_EMR', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'PATIENT_EMR', 'testdoc2399', 'Vitals recorded, NEWS2=0');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 21:44:46.843685+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', '2cfc41d4-4171-4fbb-82a0-7d94447b08ba', 'DOCTOR', NULL, 'VIEW_EMR', '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', 'PATIENT_EMR', 'mohitkumar', 'Vitals recorded, NEWS2=1');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 21:45:17.984233+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', '7f9812b9-c2bd-4bd0-8788-1a32fa24b0b3', 'DOCTOR', NULL, 'CREATE_REFERRAL', '8667f2fd-ac5c-4a6d-a3ad-d81af9cab94e', 'REFERRAL', 'mohitkumar', 'Referral created for patient 2dcc799c-cf34-46c8-a6bc-56f1edd1c211 to specialty SURGERY');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 22:11:49.950582+05:30', '76d954d6-234e-499e-95a7-e941fa2de6f1', '82f36557-1239-44b6-b7cf-12313f2b3e58', 'ADMIN', NULL, 'DELETE_PATIENT', '8346fde5-2ef7-41d2-926a-057d0e6db62c', 'PATIENT_EMR', 'sohankumar', 'Patient record deactivated');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 22:11:55.170198+05:30', '76d954d6-234e-499e-95a7-e941fa2de6f1', '7fe59101-8283-4af3-b51b-e63bd2426034', 'ADMIN', NULL, 'DELETE_PATIENT', '9cbbfd25-baee-49d6-a9d6-592fa0b2191d', 'PATIENT_EMR', 'sohankumar', 'Patient record deactivated');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 22:12:03.378011+05:30', '76d954d6-234e-499e-95a7-e941fa2de6f1', '76d1b6f2-5127-4ca6-919c-c15553ef9b2c', 'ADMIN', NULL, 'DELETE_PATIENT', 'c728247e-f6d8-43a8-b0e0-0df0f604a67c', 'PATIENT_EMR', 'sohankumar', 'Patient record deactivated');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 22:12:08.179565+05:30', '76d954d6-234e-499e-95a7-e941fa2de6f1', 'cef39ac5-ae5f-445a-85e0-a8bd58df17d2', 'ADMIN', NULL, 'DELETE_PATIENT', '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', 'PATIENT_EMR', 'sohankumar', 'Patient record deactivated');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 22:26:48.2028+05:30', 'a7a54829-9912-4c1e-9e6b-ea1accf4215a', 'b5f4bd65-1fb7-4341-845f-30a9524dc92d', 'NURSE', NULL, 'MARK_BED_READY', 'd82d1916-9a12-4289-98b0-73022a3d129d', 'BED', 'monakumari', 'Marked bed ICU-201 AVAILABLE');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 22:39:01.486508+05:30', 'd3af13f2-fe10-4154-9dc9-39ca9ebd3994', 'c61044c4-095c-458e-b7a2-ee658348a177', 'NURSE', NULL, 'MARK_BED_READY', '74e218c4-ded1-47bb-bb42-bb7fd0a3a353', 'BED', 'testnurse5678', 'Marked bed ER-02 AVAILABLE');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 22:39:22.875546+05:30', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', '600105b8-3ae0-493a-8766-0a33205afba0', 'DOCTOR', NULL, 'ADMIT_PATIENT', 'c7b9ddec-ee70-4978-aef2-194cb38ab18f', 'ADMISSION_RECORD', 'testdoc2399', 'Admitted patient 5a8ccec4-1782-4651-951c-de71ae985509 to bed ER-02');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 22:39:23.638228+05:30', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'dfd45b44-4bd7-4c4f-9cc3-6538c00cf394', 'DOCTOR', NULL, 'DISCHARGE_PATIENT', 'c7b9ddec-ee70-4978-aef2-194cb38ab18f', 'ADMISSION_RECORD', 'testdoc2399', 'Discharged patient from bed ER-02 (Stay: 1 days, Total Charge: 4000.00)');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 22:39:23.799007+05:30', 'd3af13f2-fe10-4154-9dc9-39ca9ebd3994', 'ade73a13-5a0b-45ff-80e7-5ddf4cc6a4b3', 'NURSE', NULL, 'MARK_BED_READY', '74e218c4-ded1-47bb-bb42-bb7fd0a3a353', 'BED', 'testnurse5678', 'Marked bed ER-02 AVAILABLE');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 23:01:47.858027+05:30', '8258ad76-c024-48fd-82dd-c5d4dbe8a9af', '133db913-4ed6-4d91-b8d6-57d22854f896', 'ADMIN', NULL, 'DELETE_PATIENT', '8346fde5-2ef7-41d2-926a-057d0e6db62c', 'PATIENT_EMR', 'abhi_kumar', 'Patient record deactivated');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 23:01:54.762039+05:30', '8258ad76-c024-48fd-82dd-c5d4dbe8a9af', '67a52f32-1729-4c21-9c6d-8a1856008584', 'ADMIN', NULL, 'DELETE_PATIENT', '8346fde5-2ef7-41d2-926a-057d0e6db62c', 'PATIENT_EMR', 'abhi_kumar', 'Patient record deactivated');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 23:09:20.06392+05:30', 'f03baadc-5a01-4c5e-a139-5b81cf4da2f9', 'f3410572-98b1-43cf-9842-ca365738e85d', 'ADMIN', NULL, 'UPDATE_EMR', '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', 'PATIENT_EMR', 'superadmin', 'Patient record reactivated to ACTIVE');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 23:09:34.183298+05:30', '8258ad76-c024-48fd-82dd-c5d4dbe8a9af', 'b11ddb22-2fb7-4d33-b5fd-1d85d559a0d7', 'ADMIN', NULL, 'UPDATE_EMR', '8346fde5-2ef7-41d2-926a-057d0e6db62c', 'PATIENT_EMR', 'abhi_kumar', 'Patient record reactivated to ACTIVE');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-01 23:09:38.530232+05:30', 'f03baadc-5a01-4c5e-a139-5b81cf4da2f9', 'eed08cfe-fbfc-43a9-a603-5e95695da376', 'ADMIN', NULL, 'UPDATE_EMR', 'aa7e1065-c94e-49f6-8d61-5385dfe19c59', 'PATIENT_EMR', 'superadmin', 'Patient record reactivated to ACTIVE');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-02 00:03:48.35796+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', '38c0a01b-d2f4-4e7a-9bb5-e47afccd74c7', 'DOCTOR', NULL, 'VIEW_EMR', '795881cb-6bb7-47c7-a7cf-50be017c9cad', 'PATIENT_EMR', 'mohitkumar', 'Vitals recorded, NEWS2=5');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-02 00:04:02.043889+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', '5d215843-1392-46ee-acca-856d910f657e', 'DOCTOR', NULL, 'CREATE_REFERRAL', '9897c0e0-dbc1-469b-82bc-1e7289c7619e', 'REFERRAL', 'mohitkumar', 'Referral created for patient 795881cb-6bb7-47c7-a7cf-50be017c9cad to specialty CARDIOLOGY');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-03 18:33:42.86515+05:30', 'f03baadc-5a01-4c5e-a139-5b81cf4da2f9', '1e9fd9cb-a5e2-45ce-a756-2f9e592a5655', 'ADMIN', NULL, 'CREATE_PATIENT', 'e09fe84a-afcf-494d-aff9-eebde714953b', 'PATIENT_EMR', 'superadmin', 'Patient registered: ACP-2026-000011');
INSERT INTO public.hipaa_audit_logs VALUES ('2026-11-03 20:47:54.330718+05:30', 'f03baadc-5a01-4c5e-a139-5b81cf4da2f9', '88155570-541a-4f27-aa3b-154c8878726f', 'ADMIN', NULL, 'CREATE_PATIENT', '5e1d7f21-4156-458e-9d4a-d30e3e7c9ed2', 'PATIENT_EMR', 'superadmin', 'Patient registered: ACP-2026-000012');


--
-- Data for Name: hospital_beds; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.hospital_beds VALUES (1500.00, '2026-10-28 12:34:29.517953+05:30', NULL, '2026-10-28 12:34:29.492432+05:30', NULL, NULL, 0, '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', 'c6ac8eb5-da58-4910-8cab-cc888199dc0e', NULL, 'GEN-101', 'OCCUPIED', 'GENERAL', 'Rahul Kumar');
INSERT INTO public.hospital_beds VALUES (1500.00, '2026-10-28 12:34:29.546532+05:30', NULL, NULL, '2026-10-28 12:34:29.545506+05:30', NULL, 0, NULL, '1721f667-f37f-4938-b63a-908ae87fa765', NULL, 'GEN-102', 'AVAILABLE', 'GENERAL', NULL);
INSERT INTO public.hospital_beds VALUES (1500.00, '2026-10-28 12:34:29.549536+05:30', NULL, NULL, '2026-10-28 12:34:29.548529+05:30', NULL, 0, NULL, '6ab7ac5b-442c-4d2c-81c9-2094628c41d2', NULL, 'GEN-104', 'AVAILABLE', 'GENERAL', NULL);
INSERT INTO public.hospital_beds VALUES (1500.00, '2026-10-28 12:34:29.55054+05:30', NULL, NULL, '2026-10-28 12:34:29.55054+05:30', NULL, 0, NULL, '49cacf7a-c925-4b99-b3a8-decf81e76153', NULL, 'GEN-105', 'AVAILABLE', 'GENERAL', NULL);
INSERT INTO public.hospital_beds VALUES (1500.00, '2026-10-28 12:34:29.552533+05:30', NULL, NULL, '2026-10-28 12:34:29.551527+05:30', NULL, 0, NULL, '3f54f3f7-900b-43af-b029-0f9550c05723', NULL, 'GEN-106', 'AVAILABLE', 'GENERAL', NULL);
INSERT INTO public.hospital_beds VALUES (8500.00, '2026-10-28 12:34:29.556101+05:30', NULL, NULL, '2026-10-28 12:34:29.556101+05:30', NULL, 0, NULL, 'ba03ba11-b445-4643-a7ed-a1372380c784', NULL, 'ICU-203', 'AVAILABLE', 'ICU', NULL);
INSERT INTO public.hospital_beds VALUES (8500.00, '2026-10-28 12:34:29.557111+05:30', NULL, NULL, '2026-10-28 12:34:29.557111+05:30', NULL, 0, NULL, '2a09cbdd-f6e4-42df-970a-9fd54bad0cc1', NULL, 'ICU-204', 'AVAILABLE', 'ICU', NULL);
INSERT INTO public.hospital_beds VALUES (3500.00, '2026-10-28 12:34:29.562114+05:30', NULL, NULL, '2026-10-28 12:34:29.561099+05:30', NULL, 0, NULL, 'bc0ad23c-a7dd-4280-8daf-79193f2e058d', NULL, 'MAT-301', 'AVAILABLE', 'MATERNITY', NULL);
INSERT INTO public.hospital_beds VALUES (3500.00, '2026-10-28 12:34:29.566303+05:30', NULL, NULL, '2026-10-28 12:34:29.565282+05:30', NULL, 0, NULL, 'f961ad92-a47a-449c-8be8-daf8ac31cf56', NULL, 'MAT-303', 'AVAILABLE', 'MATERNITY', NULL);
INSERT INTO public.hospital_beds VALUES (2500.00, '2026-10-28 12:34:29.568295+05:30', NULL, NULL, '2026-10-28 12:34:29.568295+05:30', NULL, 0, NULL, 'c7625c34-8e09-482c-b6df-44d140c06e74', NULL, 'PED-402', 'AVAILABLE', 'PEDIATRIC', NULL);
INSERT INTO public.hospital_beds VALUES (6000.00, '2026-10-28 12:34:29.56931+05:30', NULL, NULL, '2026-10-28 12:34:29.56931+05:30', NULL, 0, NULL, '11819d1c-2c51-40d4-ae6f-8e4762535e5c', NULL, 'ISO-501', 'AVAILABLE', 'ISOLATION', NULL);
INSERT INTO public.hospital_beds VALUES (6000.00, '2026-10-28 12:34:29.570299+05:30', NULL, NULL, '2026-10-28 12:34:29.56931+05:30', NULL, 0, NULL, '4f92a504-7263-406c-a674-520f7f43403a', NULL, 'ISO-502', 'AVAILABLE', 'ISOLATION', NULL);
INSERT INTO public.hospital_beds VALUES (8500.00, '2026-10-28 12:34:29.555078+05:30', NULL, '2026-10-28 14:24:28.894329+05:30', '2026-10-28 12:34:29.555078+05:30', '2026-10-28 14:24:28.983585+05:30', 1, '8a116705-25fd-4bc5-8d8b-50113521a0d4', '0da16a8f-cc4f-4716-bed2-1110df228014', NULL, 'ICU-202', 'OCCUPIED', 'ICU', 'Vikram Malhotra');
INSERT INTO public.hospital_beds VALUES (4000.00, '2026-10-28 12:34:29.56011+05:30', '2026-10-29 13:08:27.633049+05:30', '2026-10-29 13:08:46.348916+05:30', '2026-10-29 13:08:37.487095+05:30', '2026-10-29 13:08:46.356461+05:30', 4, '66699d3f-0624-4d5e-89e6-d75eb9d0e791', '3499a79b-f3c4-4c74-95c8-77fe8c52af0e', '00000000-0000-0000-0000-000000000001', 'ER-03', 'OCCUPIED', 'EMERGENCY', 'Neha Gupta');
INSERT INTO public.hospital_beds VALUES (3500.00, '2026-10-28 12:34:29.564248+05:30', '2026-10-28 21:08:59.723+05:30', '2026-10-28 21:08:35.67392+05:30', '2026-10-29 13:24:33.6777+05:30', '2026-10-29 13:24:33.79321+05:30', 3, NULL, 'ab523a50-b326-4922-87fb-54bcd996ce9d', '59fc0482-ee63-41b1-99e6-1a58f44d59ff', 'MAT-302', 'AVAILABLE', 'MATERNITY', NULL);
INSERT INTO public.hospital_beds VALUES (4000.00, '2026-10-28 12:34:29.558101+05:30', '2026-10-29 12:03:44.179933+05:30', '2026-10-28 21:52:39.761025+05:30', '2026-10-29 13:24:40.497427+05:30', '2026-10-29 13:24:40.510426+05:30', 3, NULL, '65026527-663b-483e-b6eb-f3d9d0632f28', '59fc0482-ee63-41b1-99e6-1a58f44d59ff', 'ER-01', 'AVAILABLE', 'EMERGENCY', NULL);
INSERT INTO public.hospital_beds VALUES (2500.00, '2026-10-28 12:34:29.567299+05:30', NULL, '2026-10-29 13:24:50.642901+05:30', '2026-10-28 12:34:29.567299+05:30', '2026-10-29 13:24:50.685519+05:30', 1, 'c728247e-f6d8-43a8-b0e0-0df0f604a67c', '53f70e14-c6de-411c-b4f7-ea5ce536c8e9', NULL, 'PED-401', 'OCCUPIED', 'PEDIATRIC', 'Rohan Verma');
INSERT INTO public.hospital_beds VALUES (1500.00, '2026-10-28 12:34:29.548529+05:30', '2026-10-28 12:34:29.547527+05:30', '2026-10-31 09:25:37.664695+05:30', '2026-10-28 21:08:51.169303+05:30', '2026-10-31 09:25:37.71069+05:30', 2, 'c0f53c70-78e5-4023-a408-56712e3d55b5', 'a9105323-667e-4707-b063-ffb50356ea31', '76d954d6-234e-499e-95a7-e941fa2de6f1', 'GEN-103', 'OCCUPIED', 'GENERAL', 'helllo Kumar');
INSERT INTO public.hospital_beds VALUES (8500.00, '2026-10-28 12:34:29.553529+05:30', '2026-10-28 21:52:24.474102+05:30', '2026-10-28 12:34:29.552533+05:30', '2026-11-01 22:26:48.200784+05:30', '2026-11-01 22:26:48.213465+05:30', 2, NULL, 'd82d1916-9a12-4289-98b0-73022a3d129d', 'a7a54829-9912-4c1e-9e6b-ea1accf4215a', 'ICU-201', 'AVAILABLE', 'ICU', NULL);
INSERT INTO public.hospital_beds VALUES (4000.00, '2026-10-28 12:34:29.559097+05:30', '2026-11-01 22:39:23.015783+05:30', '2026-11-01 22:39:22.86681+05:30', '2026-11-01 22:39:23.799007+05:30', '2026-11-01 22:39:23.81133+05:30', 7, NULL, '74e218c4-ded1-47bb-bb42-bb7fd0a3a353', 'd3af13f2-fe10-4154-9dc9-39ca9ebd3994', 'ER-02', 'AVAILABLE', 'EMERGENCY', NULL);


--
-- Data for Name: patient_vitals_telemetry; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.patient_vitals_telemetry VALUES (80, 87, 0, false, NULL, false, 98, 120, 38.0, '2026-11-01 20:50:16.625586+05:30', 'ALERT', '946fe0e4-ecb1-48f8-b741-cfe0db4bd2dc', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'SCALE_1', 'LOW', 'NURSE_MANUAL', 'STABLE: Routine ward monitoring.', 70.00);
INSERT INTO public.patient_vitals_telemetry VALUES (82, 72, 0, false, NULL, false, 99, 125, 37.1, '2026-11-01 21:07:51.81825+05:30', 'ALERT', 'b8854121-1750-4361-8ec9-879738586291', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'SCALE_1', 'LOW', 'NURSE_MANUAL', 'STABLE: Routine ward monitoring.', 70.00);
INSERT INTO public.patient_vitals_telemetry VALUES (80, 75, 0, false, 16, false, 98, 120, 36.6, '2026-11-01 21:43:00.912167+05:30', 'ALERT', 'da6459c2-edd6-4325-a573-886388897cba', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'SCALE_1', 'LOW', 'NURSE_MANUAL', 'STABLE: Routine ward monitoring.', 68.50);
INSERT INTO public.patient_vitals_telemetry VALUES (89, 102, 1, false, NULL, false, 97, 130, 38.0, '2026-11-01 21:44:46.838681+05:30', 'ALERT', 'f8fd5cab-3ac9-44e6-8b13-1b2fe1dce902', '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'SCALE_1', 'LOW', 'NURSE_MANUAL', 'STABLE: Routine ward monitoring.', 92.00);
INSERT INTO public.patient_vitals_telemetry VALUES (68, 140, 5, false, NULL, true, 94, 130, 39.0, '2026-11-02 00:03:48.34203+05:30', 'ALERT', '57924143-85bf-4e9b-85c2-3ebf681622de', '795881cb-6bb7-47c7-a7cf-50be017c9cad', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'SCALE_1', 'HIGH_EMERGENCY', 'NURSE_MANUAL', 'CRITICAL: High risk of deterioration. Continuous monitoring and emergency clinical review required.', 76.50);


--
-- Data for Name: patients; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.patients VALUES ('1988-11-05', '2026-09-22 14:26:05.028378+05:30', '2026-09-22 14:26:05.028378+05:30', 0, 'O_POSITIVE', '8a116705-25fd-4bc5-8d8b-50113521a0d4', 'MALE', '9711223344', 'ACTIVE', 'ACP-2026-000003', 'Vikram', 'Malhotra', '9711223355', 'vikram.malhotra@gmail.com', 'Sulfa drugs', 'None', 'B-22, Connaught Place, New Delhi');
INSERT INTO public.patients VALUES ('1992-03-15', '2026-09-22 15:00:29.826719+05:30', '2026-09-22 15:00:29.826719+05:30', 0, 'A_POSITIVE', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'FEMALE', '9899112233', 'ACTIVE', 'ACP-2026-000004', 'Neha', 'Gupta', '9899112244', 'neha.gupta@gmail.com', 'Penicillin', 'Migraine', 'Flat 402, Sunshine Heights, Mumbai');
INSERT INTO public.patients VALUES ('2026-09-10', '2026-10-31 09:21:34.092392+05:30', '2026-10-31 09:21:34.092392+05:30', 0, 'AB_POSITIVE', 'c0f53c70-78e5-4023-a408-56712e3d55b5', 'MALE', '8976534876', 'ACTIVE', 'ACP-2026-000008', 'helllo', 'Kumar', NULL, NULL, NULL, NULL, NULL);
INSERT INTO public.patients VALUES ('1988-06-15', '2026-11-01 20:05:12.297484+05:30', '2026-11-01 20:05:12.297484+05:30', 0, NULL, '5a8ccec4-1782-4651-951c-de71ae985509', 'MALE', '+919876515759', 'ACTIVE', 'ACP-2026-000009', 'Ramesh', 'Gupta', NULL, 'ramesh_15759@example.com', NULL, NULL, NULL);
INSERT INTO public.patients VALUES ('2000-01-01', '2026-10-29 16:23:26.497694+05:30', '2026-11-01 22:11:55.229866+05:30', 1, 'O_POSITIVE', '9cbbfd25-baee-49d6-a9d6-592fa0b2191d', 'OTHER', '+1000000000', 'INACTIVE', 'ACP-2026-000006', 'kumark', 'User', NULL, '9cbbfd25-baee-49d6-a9d6-592fa0b2191d@patient.apexcare.com', NULL, NULL, NULL);
INSERT INTO public.patients VALUES ('1992-06-15', '2026-09-22 11:36:45.802719+05:30', '2026-11-01 22:12:03.395921+05:30', 1, 'O_POSITIVE', 'c728247e-f6d8-43a8-b0e0-0df0f604a67c', 'MALE', '9876543210', 'INACTIVE', 'ACP-2026-000002', 'Rohan', 'Verma', '9876543211', 'rohan.verma@gmail.com', 'Penicillin', 'No prior chronic illnesses', 'Flat 402, Sunshine Apartments, MG Road, Delhi');
INSERT INTO public.patients VALUES ('1990-05-15', '2026-09-21 13:06:17.850296+05:30', '2026-11-01 23:09:20.241352+05:30', 2, 'O_POSITIVE', '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', 'MALE', '+919876543210', 'ACTIVE', 'ACP-2026-000001', 'Rahul', 'Kumar', NULL, 'rahul.kumar@gmail.com', NULL, NULL, '123, Main Street, Delhi');
INSERT INTO public.patients VALUES ('2000-01-01', '2026-10-30 12:41:10.430118+05:30', '2026-11-01 23:09:34.197659+05:30', 2, 'O_POSITIVE', '8346fde5-2ef7-41d2-926a-057d0e6db62c', 'OTHER', '+1000000000', 'ACTIVE', 'ACP-2026-000007', 'ujjwalsingh', 'User', NULL, '8346fde5-2ef7-41d2-926a-057d0e6db62c@patient.apexcare.com', NULL, NULL, NULL);
INSERT INTO public.patients VALUES ('2000-01-01', '2026-10-27 17:49:47.624485+05:30', '2026-11-01 23:09:38.541329+05:30', 2, 'O_POSITIVE', 'aa7e1065-c94e-49f6-8d61-5385dfe19c59', 'OTHER', '+1000000000', 'ACTIVE', 'ACP-2026-000005', 'abcde', 'User', NULL, 'b8b53eb0-8ee3-4619-8423-3e62a53f3360@patient.apexcare.com', NULL, NULL, NULL);
INSERT INTO public.patients VALUES ('2000-01-01', '2026-11-02 00:02:02.574835+05:30', '2026-11-02 00:02:02.574835+05:30', 0, 'O_POSITIVE', '795881cb-6bb7-47c7-a7cf-50be017c9cad', 'OTHER', '+1000000000', 'ACTIVE', 'ACP-2026-000010', 'abhiranjansingh', 'User', NULL, '795881cb-6bb7-47c7-a7cf-50be017c9cad@patient.apexcare.com', NULL, NULL, NULL);
INSERT INTO public.patients VALUES ('1997-03-12', '2026-11-03 18:33:42.856163+05:30', '2026-11-03 18:33:42.856163+05:30', 0, 'B_POSITIVE', 'e09fe84a-afcf-494d-aff9-eebde714953b', 'FEMALE', '+919876500123', 'ACTIVE', 'ACP-2026-000011', 'Kavita', 'Patel', '+919876500124', 'kavita.patel@example.com', 'None', 'No history', 'Kolkata, West Bengal');
INSERT INTO public.patients VALUES ('1998-05-15', '2026-11-03 20:47:54.313872+05:30', '2026-11-03 20:47:54.313872+05:30', 0, 'O_POSITIVE', '5e1d7f21-4156-458e-9d4a-d30e3e7c9ed2', 'MALE', '+919876543210', 'ACTIVE', 'ACP-2026-000012', 'Rohan', 'Sharma', 'Sunita Sharma +919876543211', 'rohan.sharma@example.com', 'Penicillin', 'Mild Asthma', 'Flat 402, Green Park, New Delhi');


--
-- Name: 17585..17621; Type: BLOB METADATA; Schema: -; Owner: -
--

SELECT pg_catalog.lo_create('17585');
SELECT pg_catalog.lo_create('17586');
SELECT pg_catalog.lo_create('17595');
SELECT pg_catalog.lo_create('17596');
SELECT pg_catalog.lo_create('17610');
SELECT pg_catalog.lo_create('17612');
SELECT pg_catalog.lo_create('17613');
SELECT pg_catalog.lo_create('17614');
SELECT pg_catalog.lo_create('17615');
SELECT pg_catalog.lo_create('17616');
SELECT pg_catalog.lo_create('17617');
SELECT pg_catalog.lo_create('17618');
SELECT pg_catalog.lo_create('17619');
SELECT pg_catalog.lo_create('17620');
SELECT pg_catalog.lo_create('17621');

--
-- Data for Name: 17585..17621; Type: BLOBS; Schema: -; Owner: -
--

BEGIN;

SELECT pg_catalog.lo_open('17585', 131072);
SELECT pg_catalog.lowrite(0, '\x44697363686172676520636f6d706c657465642e205465726d696e616c2062656420636c65616e696e67207363686564756c65642e');
SELECT pg_catalog.lo_close(0);

SELECT pg_catalog.lo_open('17586', 131072);
SELECT pg_catalog.lowrite(0, '\x44697363686172676520636f6d706c657465642e205465726d696e616c2062656420636c65616e696e67207363686564756c65642e');
SELECT pg_catalog.lo_close(0);

SELECT pg_catalog.lo_open('17595', 131072);
SELECT pg_catalog.lowrite(0, '\x44697363686172676520636f6d706c657465642e205465726d696e616c2062656420636c65616e696e67207363686564756c65642e');
SELECT pg_catalog.lo_close(0);

SELECT pg_catalog.lo_open('17596', 131072);
SELECT pg_catalog.lowrite(0, '\x44697363686172676520636f6d706c657465642e205465726d696e616c2062656420636c65616e696e67207363686564756c65642e');
SELECT pg_catalog.lo_close(0);

SELECT pg_catalog.lo_open('17610', 131072);
SELECT pg_catalog.lowrite(0, '\x5465737420636c696e6963616c20646973636861726765');
SELECT pg_catalog.lo_close(0);

SELECT pg_catalog.lo_open('17612', 131072);
SELECT pg_catalog.lowrite(0, '\x50617469656e742068617320636865737420646973636f6d666f7274');
SELECT pg_catalog.lo_close(0);

SELECT pg_catalog.lo_open('17613', 131072);
SELECT pg_catalog.lowrite(0, '\x5465737420636c696e6963616c2073756d6d61727920666f722043617264696f6c6f677920286d69786564206361736529');
SELECT pg_catalog.lo_close(0);

SELECT pg_catalog.lo_open('17614', 131072);
SELECT pg_catalog.lowrite(0, '\x5465737420636c696e6963616c2073756d6d61727920666f72206e6575726f6c6f677920286c6f7765726361736529');
SELECT pg_catalog.lo_close(0);

SELECT pg_catalog.lo_open('17615', 131072);
SELECT pg_catalog.lowrite(0, '\x5465737420636c696e6963616c2073756d6d61727920666f722047656e6572616c204d65646963696e6520287769746820737061636529');
SELECT pg_catalog.lo_close(0);

SELECT pg_catalog.lo_open('17616', 131072);
SELECT pg_catalog.lowrite(0, '\x5465737420636c696e6963616c2073756d6d61727920666f722043415244494f4c4f4759202865786163742075707065726361736529');
SELECT pg_catalog.lo_close(0);

SELECT pg_catalog.lo_open('17617', 131072);
SELECT pg_catalog.lowrite(0, '\x5465737420636c696e6963616c2073756d6d61727920666f722050656469617472696373');
SELECT pg_catalog.lo_close(0);

SELECT pg_catalog.lo_open('17618', 131072);
SELECT pg_catalog.lowrite(0, '\x5465737420636c696e6963616c2073756d6d61727920666f722043617264696f6c6f677920286d69786564206361736529');
SELECT pg_catalog.lo_close(0);

SELECT pg_catalog.lo_open('17619', 131072);
SELECT pg_catalog.lowrite(0, '\x5465737420636c696e6963616c2073756d6d61727920666f72206e6575726f6c6f677920286c6f7765726361736529');
SELECT pg_catalog.lo_close(0);

SELECT pg_catalog.lo_open('17620', 131072);
SELECT pg_catalog.lowrite(0, '\x7665727920757267656e74');
SELECT pg_catalog.lo_close(0);

SELECT pg_catalog.lo_open('17621', 131072);
SELECT pg_catalog.lowrite(0, '\x686974');
SELECT pg_catalog.lo_close(0);

COMMIT;

--
-- Name: admission_records admission_records_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.admission_records
    ADD CONSTRAINT admission_records_pkey PRIMARY KEY (id);


--
-- Name: doctor_referrals doctor_referrals_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.doctor_referrals
    ADD CONSTRAINT doctor_referrals_pkey PRIMARY KEY (id);


--
-- Name: hipaa_audit_logs hipaa_audit_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hipaa_audit_logs
    ADD CONSTRAINT hipaa_audit_logs_pkey PRIMARY KEY (id);


--
-- Name: hospital_beds hospital_beds_bed_number_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hospital_beds
    ADD CONSTRAINT hospital_beds_bed_number_key UNIQUE (bed_number);


--
-- Name: hospital_beds hospital_beds_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.hospital_beds
    ADD CONSTRAINT hospital_beds_pkey PRIMARY KEY (id);


--
-- Name: patient_vitals_telemetry patient_vitals_telemetry_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.patient_vitals_telemetry
    ADD CONSTRAINT patient_vitals_telemetry_pkey PRIMARY KEY (id);


--
-- Name: patients patients_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.patients
    ADD CONSTRAINT patients_email_key UNIQUE (email);


--
-- Name: patients patients_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.patients
    ADD CONSTRAINT patients_pkey PRIMARY KEY (id);


--
-- Name: patients patients_unique_patient_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.patients
    ADD CONSTRAINT patients_unique_patient_id_key UNIQUE (unique_patient_id);


--
-- Name: idx_admission_admitted_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_admission_admitted_at ON public.admission_records USING btree (admitted_at);


--
-- Name: idx_admission_bed; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_admission_bed ON public.admission_records USING btree (bed_id);


--
-- Name: idx_admission_patient; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_admission_patient ON public.admission_records USING btree (patient_id);


--
-- Name: idx_admission_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_admission_status ON public.admission_records USING btree (status);


--
-- Name: idx_audit_action; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_action ON public.hipaa_audit_logs USING btree (action);


--
-- Name: idx_audit_actor; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_actor ON public.hipaa_audit_logs USING btree (actor_id);


--
-- Name: idx_audit_actor_timestamp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_actor_timestamp ON public.hipaa_audit_logs USING btree (actor_id, event_timestamp);


--
-- Name: idx_audit_resource; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_resource ON public.hipaa_audit_logs USING btree (resource_type, resource_id);


--
-- Name: idx_audit_timestamp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_timestamp ON public.hipaa_audit_logs USING btree (event_timestamp);


--
-- Name: idx_bed_patient; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_bed_patient ON public.hospital_beds USING btree (current_patient_id);


--
-- Name: idx_bed_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_bed_status ON public.hospital_beds USING btree (status);


--
-- Name: idx_bed_ward; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_bed_ward ON public.hospital_beds USING btree (ward_type);


--
-- Name: idx_patients_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_patients_created_at ON public.patients USING btree (created_at);


--
-- Name: idx_patients_dob; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_patients_dob ON public.patients USING btree (date_of_birth);


--
-- Name: idx_patients_email; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_patients_email ON public.patients USING btree (email);


--
-- Name: idx_patients_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_patients_name ON public.patients USING btree (last_name, first_name);


--
-- Name: idx_patients_phone; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_patients_phone ON public.patients USING btree (phone);


--
-- Name: idx_patients_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_patients_status ON public.patients USING btree (status);


--
-- Name: idx_patients_unique_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_patients_unique_id ON public.patients USING btree (unique_patient_id);


--
-- Name: idx_referral_patient; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_referral_patient ON public.doctor_referrals USING btree (patient_id);


--
-- Name: idx_referral_referred; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_referral_referred ON public.doctor_referrals USING btree (referred_doctor_id);


--
-- Name: idx_referral_referring; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_referral_referring ON public.doctor_referrals USING btree (referring_doctor_id);


--
-- Name: idx_referral_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_referral_status ON public.doctor_referrals USING btree (status);


--
-- Name: idx_referral_status_priority; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_referral_status_priority ON public.doctor_referrals USING btree (status, priority);


--
-- Name: idx_vitals_news2; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_vitals_news2 ON public.patient_vitals_telemetry USING btree (news2score);


--
-- Name: idx_vitals_patient_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_vitals_patient_time ON public.patient_vitals_telemetry USING btree (patient_id, recorded_at);


--
-- Name: idx_vitals_risk; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_vitals_risk ON public.patient_vitals_telemetry USING btree (risk_level);


--
-- PostgreSQL database dump complete
--

\unrestrict 4l2QS6Hn51SNpcGfuAYtCaLB5wcHkJHQhyfWQL9gB33R2jB5fnxDfwgJZcCDOrh


\connect appointment_db1;

--
-- PostgreSQL database dump
--

\restrict DShB6r9jaOQXKzfQhdqFjJK4bBx9mn70YAZou8hOPPhDBNTxKMLn70sPCxRzNxG

-- Dumped from database version 17.11
-- Dumped by pg_dump version 17.11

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
-- Name: ambulance_triage; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ambulance_triage (
    id uuid NOT NULL,
    chief_complaint character varying(1000),
    dispatched_at timestamp(6) with time zone,
    location character varying(255),
    patient_age integer,
    patient_name character varying(255),
    registered_by uuid,
    severity character varying(255),
    status character varying(255),
    updated_at timestamp(6) with time zone,
    CONSTRAINT ambulance_triage_severity_check CHECK (((severity)::text = ANY (ARRAY[('LOW'::character varying)::text, ('MEDIUM'::character varying)::text, ('HIGH'::character varying)::text, ('CRITICAL'::character varying)::text]))),
    CONSTRAINT ambulance_triage_status_check CHECK (((status)::text = ANY (ARRAY[('EN_ROUTE'::character varying)::text, ('ARRIVED'::character varying)::text, ('TRIAGED'::character varying)::text, ('ADMITTED'::character varying)::text, ('DIVERTED'::character varying)::text, ('COMPLETED'::character varying)::text])))
);


--
-- Name: appointments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.appointments (
    id uuid NOT NULL,
    appointment_date date NOT NULL,
    billing_generated boolean NOT NULL,
    billing_generated_at timestamp(6) with time zone,
    called_at timestamp(6) with time zone,
    cancellation_reason character varying(500),
    cancelled_at timestamp(6) with time zone,
    cancelled_by uuid,
    created_at timestamp(6) with time zone NOT NULL,
    doctor_id uuid NOT NULL,
    doctor_name character varying(120) NOT NULL,
    end_time time(6) without time zone NOT NULL,
    notes character varying(4000),
    patient_id uuid NOT NULL,
    patient_name character varying(160),
    reason character varying(1000),
    start_time time(6) without time zone NOT NULL,
    status character varying(20) NOT NULL,
    unique_patient_id character varying(32),
    updated_at timestamp(6) with time zone NOT NULL,
    version bigint,
    CONSTRAINT appointments_status_check CHECK (((status)::text = ANY (ARRAY[('SCHEDULED'::character varying)::text, ('CONFIRMED'::character varying)::text, ('CHECKED_IN'::character varying)::text, ('CALLED'::character varying)::text, ('IN_PROGRESS'::character varying)::text, ('COMPLETED'::character varying)::text, ('CANCELLED'::character varying)::text, ('NO_SHOW'::character varying)::text])))
);


--
-- Name: emergency_code_alerts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.emergency_code_alerts (
    id uuid NOT NULL,
    active boolean NOT NULL,
    code_type character varying(32) NOT NULL,
    location character varying(100) NOT NULL,
    notes character varying(1000),
    resolution_notes character varying(1000),
    resolved_at timestamp(6) with time zone,
    resolved_by uuid,
    severity character varying(32) NOT NULL,
    triggered_at timestamp(6) with time zone NOT NULL,
    triggered_by uuid,
    triggered_by_name character varying(80),
    updated_at timestamp(6) with time zone,
    version bigint,
    CONSTRAINT emergency_code_alerts_code_type_check CHECK (((code_type)::text = ANY (ARRAY[('CODE_BLUE'::character varying)::text, ('CODE_RED'::character varying)::text, ('CODE_TRAUMA'::character varying)::text, ('CODE_ORANGE'::character varying)::text, ('CODE_BLACK'::character varying)::text]))),
    CONSTRAINT emergency_code_alerts_severity_check CHECK (((severity)::text = ANY (ARRAY[('LOW'::character varying)::text, ('MEDIUM'::character varying)::text, ('HIGH'::character varying)::text, ('CRITICAL'::character varying)::text])))
);


--
-- Data for Name: ambulance_triage; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: appointments; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.appointments VALUES ('66c8f503-f1d0-48fd-ad7e-b9ccf3096ba9', '2026-10-28', true, '2026-10-27 17:49:48.26523+05:30', NULL, NULL, NULL, NULL, '2026-10-27 17:49:47.827912+05:30', 'cc536aac-4437-4d9d-8d56-20377fce1eb2', 'ujjwal Kumar', '04:00:00', '', 'b8b53eb0-8ee3-4619-8423-3e62a53f3360', 'abcde User', 'ill', '03:30:00', 'SCHEDULED', 'ACP-2026-000005', '2026-10-27 17:49:48.283508+05:30', 1);
INSERT INTO public.appointments VALUES ('ef87cd2e-a952-48e4-bf9a-6e48c125e5e4', '2026-09-30', false, NULL, NULL, NULL, NULL, NULL, '2026-09-22 14:33:55.570085+05:30', '799de6e5-247e-417c-abf6-280c7536176e', 'Rajesh Kumar', '07:00:00', NULL, '8a116705-25fd-4bc5-8d8b-50113521a0d4', 'Vikram Malhotra', 'Joint pain and stiffness', '06:30:00', 'CANCELLED', 'ACP-2026-000003', '2026-10-27 17:59:49.956371+05:30', 1);
INSERT INTO public.appointments VALUES ('4d8beeda-8faa-49e7-ba8c-66e21ec39258', '2026-09-25', false, NULL, NULL, NULL, NULL, NULL, '2026-09-22 11:43:52.062086+05:30', 'd8c3d773-4d92-48da-b84b-82c794417db2', 'Ananya Sharma', '05:00:00', NULL, 'c728247e-f6d8-43a8-b0e0-0df0f604a67c', 'Rohan Verma', 'Fever and body pain', '04:30:00', 'COMPLETED', 'ACP-2026-000002', '2026-10-28 12:23:57.094785+05:30', 1);
INSERT INTO public.appointments VALUES ('a6f42e66-17a5-4ae9-a634-fd80cabc6b7f', '2026-10-28', true, '2026-10-28 23:04:55.527427+05:30', NULL, NULL, NULL, NULL, '2026-10-28 23:04:55.157913+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'mohit kumar', '18:00:00', 'ksja', '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', 'Rahul Kumar', 'ill', '17:43:00', 'COMPLETED', 'ACP-2026-000001', '2026-10-28 23:05:17.229125+05:30', 2);
INSERT INTO public.appointments VALUES ('1a6e5542-08e6-444c-8286-ff1c3e02bdf9', '2026-10-28', true, '2026-10-28 23:19:13.63326+05:30', NULL, NULL, NULL, NULL, '2026-10-28 23:19:13.549263+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'mohit kumar', '18:06:00', '', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'Neha Gupta', 'ghjkl''', '18:01:00', 'CANCELLED', 'ACP-2026-000004', '2026-10-29 12:13:55.327655+05:30', 2);
INSERT INTO public.appointments VALUES ('d6883e37-639c-42ab-aafa-9226829b245d', '2026-09-25', false, NULL, NULL, NULL, NULL, NULL, '2026-09-21 13:12:01.508737+05:30', 'a8c99a98-7930-4b1a-bf30-95b510cd0892', 'Rajesh Kumar', '05:00:00', '', '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', 'Rahul Kumar', 'Fever and body pain', '04:30:00', 'CANCELLED', 'ACP-2026-000001', '2026-11-01 19:43:02.346171+05:30', 2);
INSERT INTO public.appointments VALUES ('d1bd3bc7-4bba-46d8-a0cd-e538b290ce9d', '2026-10-29', false, NULL, NULL, NULL, NULL, NULL, '2026-10-29 16:43:55.658236+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'mohit kumar', '12:00:00', '', '9cbbfd25-baee-49d6-a9d6-592fa0b2191d', 'kumark User', 'ill', '11:30:00', 'COMPLETED', 'ACP-2026-000006', '2026-11-01 19:45:50.44464+05:30', 1);
INSERT INTO public.appointments VALUES ('53ad1dd7-8dcb-4280-a0a0-22b70e501038', '2026-10-30', false, NULL, NULL, NULL, NULL, NULL, '2026-10-30 12:41:10.642806+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'mohit kumar', '12:00:00', '', '8346fde5-2ef7-41d2-926a-057d0e6db62c', 'ujjwalsingh User', 'not feeling well', '11:30:00', 'COMPLETED', 'ACP-2026-000007', '2026-11-01 19:46:31.939061+05:30', 1);
INSERT INTO public.appointments VALUES ('e6922dc6-6a8e-4b8e-9dbf-c748e39cd71e', '2026-10-31', false, NULL, NULL, NULL, NULL, NULL, '2026-10-31 09:22:43.961522+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'mohit kumar', '06:30:00', '', 'c0f53c70-78e5-4023-a408-56712e3d55b5', 'helllo Kumar', 'ill', '06:00:00', 'CANCELLED', 'ACP-2026-000008', '2026-11-01 19:46:41.664904+05:30', 1);
INSERT INTO public.appointments VALUES ('6a829ddf-4995-42e6-8f61-19cbce94a575', '2026-11-01', false, NULL, NULL, NULL, NULL, NULL, '2026-11-01 19:53:29.259617+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'mohit kumar', '15:00:00', 'take 1234 medicine', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'Neha Gupta', 'ill', '14:30:00', 'COMPLETED', 'ACP-2026-000004', '2026-11-01 19:53:59.75828+05:30', 1);
INSERT INTO public.appointments VALUES ('9c7a0137-1980-4e44-9a2d-2995b737e0d7', '2026-11-20', false, NULL, NULL, NULL, NULL, NULL, '2026-11-01 20:05:13.612689+05:30', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'Test Doctor', '06:00:00', NULL, '5a8ccec4-1782-4651-951c-de71ae985509', 'Ramesh Gupta', 'Cardiology Consultation', '05:30:00', 'COMPLETED', 'ACP-2026-000009', '2026-11-01 20:05:13.987425+05:30', 1);
INSERT INTO public.appointments VALUES ('98fad8c8-18f3-4c88-8868-515c2c5738a5', '2026-10-02', true, '2026-09-22 15:05:52.794628+05:30', NULL, NULL, NULL, NULL, '2026-09-22 15:05:52.711643+05:30', 'fc0a14ff-9843-4868-af29-6a0e0741aeb8', 'Amit Verma', '05:00:00', '', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'Neha Gupta', 'Severe headache and dizziness', '04:30:00', 'SCHEDULED', 'ACP-2026-000004', '2026-11-01 21:48:05.855966+05:30', 2);
INSERT INTO public.appointments VALUES ('c5ba0fef-5c15-47c7-bb91-aed1408e1e95', '2026-11-06', false, NULL, NULL, NULL, NULL, NULL, '2026-11-01 23:09:38.678622+05:30', 'd8c3d773-4d92-48da-b84b-82c794417db2', 'Ananya Sharma', '06:00:00', NULL, 'aa7e1065-c94e-49f6-8d61-5385dfe19c59', 'abcde User', 'Follow-up consultation after reactivation', '05:30:00', 'SCHEDULED', 'ACP-2026-000005', '2026-11-01 23:09:38.678622+05:30', 0);
INSERT INTO public.appointments VALUES ('b49930c6-2f67-489d-8a95-f6d03ab88f75', '2026-11-03', false, NULL, NULL, NULL, NULL, NULL, '2026-11-02 00:02:02.651868+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'mohit kumar', '12:00:00', 'good', '795881cb-6bb7-47c7-a7cf-50be017c9cad', 'abhiranjansingh User', 'ill', '11:30:00', 'COMPLETED', 'ACP-2026-000010', '2026-11-02 00:06:08.607054+05:30', 1);


--
-- Data for Name: emergency_code_alerts; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Name: ambulance_triage ambulance_triage_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ambulance_triage
    ADD CONSTRAINT ambulance_triage_pkey PRIMARY KEY (id);


--
-- Name: appointments appointments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.appointments
    ADD CONSTRAINT appointments_pkey PRIMARY KEY (id);


--
-- Name: emergency_code_alerts emergency_code_alerts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.emergency_code_alerts
    ADD CONSTRAINT emergency_code_alerts_pkey PRIMARY KEY (id);


--
-- Name: appointments uk_appt_doctor_slot; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.appointments
    ADD CONSTRAINT uk_appt_doctor_slot UNIQUE (doctor_id, appointment_date, start_time);


--
-- Name: idx_alert_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_alert_active ON public.emergency_code_alerts USING btree (active);


--
-- Name: idx_alert_active_triggered; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_alert_active_triggered ON public.emergency_code_alerts USING btree (active, triggered_at);


--
-- Name: idx_alert_code_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_alert_code_type ON public.emergency_code_alerts USING btree (code_type);


--
-- Name: idx_alert_triggered_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_alert_triggered_at ON public.emergency_code_alerts USING btree (triggered_at);


--
-- Name: idx_appt_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_appt_created_at ON public.appointments USING btree (created_at);


--
-- Name: idx_appt_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_appt_date ON public.appointments USING btree (appointment_date);


--
-- Name: idx_appt_doctor_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_appt_doctor_date ON public.appointments USING btree (doctor_id, appointment_date);


--
-- Name: idx_appt_patient; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_appt_patient ON public.appointments USING btree (patient_id);


--
-- Name: idx_appt_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_appt_status ON public.appointments USING btree (status);


--
-- PostgreSQL database dump complete
--

\unrestrict DShB6r9jaOQXKzfQhdqFjJK4bBx9mn70YAZou8hOPPhDBNTxKMLn70sPCxRzNxG


\connect billing_db1;

--
-- PostgreSQL database dump
--

\restrict zaa7GlpHPsnsLN4GCZ2Y1uhDFSPsdx9iFa9uE0T7W8zSueTrssvatlQ2KuzBDpN

-- Dumped from database version 17.11
-- Dumped by pg_dump version 17.11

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
-- Name: bills; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.bills (
    id uuid NOT NULL,
    appointment_id uuid,
    consultation_fee numeric(12,2) NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    created_by uuid,
    discount_amount numeric(12,2) NOT NULL,
    discount_percentage numeric(5,2) NOT NULL,
    lab_charges numeric(12,2) NOT NULL,
    medicine_charges numeric(12,2) NOT NULL,
    notes character varying(500),
    other_charges numeric(12,2) NOT NULL,
    paid_at timestamp(6) with time zone,
    patient_id uuid NOT NULL,
    payment_method character varying(32),
    payment_status character varying(32) NOT NULL,
    subtotal_amount numeric(12,2) NOT NULL,
    tax_amount numeric(12,2) NOT NULL,
    tax_percentage numeric(5,2) NOT NULL,
    total_amount numeric(12,2) NOT NULL,
    transaction_reference character varying(80),
    unique_patient_id character varying(32),
    updated_at timestamp(6) with time zone NOT NULL,
    version bigint,
    ward_charges numeric(12,2) DEFAULT 0.00,
    CONSTRAINT bills_payment_method_check CHECK (((payment_method)::text = ANY (ARRAY[('CASH'::character varying)::text, ('CARD'::character varying)::text, ('UPI'::character varying)::text, ('NET_BANKING'::character varying)::text, ('WALLET'::character varying)::text, ('CHEQUE'::character varying)::text, ('DEMAND_DRAFT'::character varying)::text, ('INSURANCE'::character varying)::text]))),
    CONSTRAINT bills_payment_status_check CHECK (((payment_status)::text = ANY (ARRAY[('PENDING'::character varying)::text, ('PAID'::character varying)::text, ('FAILED'::character varying)::text, ('REFUNDED'::character varying)::text, ('CANCELLED'::character varying)::text])))
);


--
-- Name: insurance_claims; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.insurance_claims (
    id uuid NOT NULL,
    approved_amount numeric(12,2),
    bill_id uuid,
    claim_number character varying(32) NOT NULL,
    claimed_amount numeric(12,2) NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    deductible_amount numeric(12,2),
    patient_copay numeric(12,2),
    patient_id uuid NOT NULL,
    policy_number character varying(64) NOT NULL,
    provider_name character varying(100) NOT NULL,
    remarks character varying(2000),
    reviewed_at timestamp(6) with time zone,
    reviewed_by uuid,
    settled_at timestamp(6) with time zone,
    status character varying(32) NOT NULL,
    submitted_at timestamp(6) with time zone NOT NULL,
    submitted_by uuid,
    updated_at timestamp(6) with time zone NOT NULL,
    version bigint
);


--
-- Name: lab_test_orders; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lab_test_orders (
    id uuid NOT NULL,
    abnormal_flag character varying(16),
    appointment_id uuid,
    category character varying(32) NOT NULL,
    completed_at timestamp(6) with time zone,
    created_at timestamp(6) with time zone NOT NULL,
    doctor_id uuid NOT NULL,
    ordered_at timestamp(6) with time zone NOT NULL,
    ordered_by uuid,
    patient_id uuid NOT NULL,
    priority character varying(16),
    reference_range character varying(255),
    result_file_url character varying(500),
    result_reported_at timestamp(6) with time zone,
    result_reported_by uuid,
    result_summary character varying(4000),
    sample_collected_at timestamp(6) with time zone,
    sample_collected_by uuid,
    sample_id character varying(64),
    status character varying(32) NOT NULL,
    test_name character varying(200) NOT NULL,
    unique_patient_id character varying(32),
    updated_at timestamp(6) with time zone NOT NULL,
    version bigint,
    bill_id uuid,
    billed boolean,
    test_price numeric(10,2)
);


--
-- Name: patient_admission_records; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.patient_admission_records (
    id uuid NOT NULL,
    admission_id uuid NOT NULL,
    admitted_at timestamp(6) with time zone NOT NULL,
    bed_number character varying(32) NOT NULL,
    bill_id uuid,
    billed boolean NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    daily_rate numeric(10,2) NOT NULL,
    discharge_summary character varying(1000),
    discharged_at timestamp(6) with time zone NOT NULL,
    patient_id uuid NOT NULL,
    patient_name character varying(160),
    stay_days integer NOT NULL,
    total_amount numeric(12,2) NOT NULL,
    ward_type character varying(32) NOT NULL
);


--
-- Name: patient_dispense_records; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.patient_dispense_records (
    id uuid NOT NULL,
    bill_id uuid,
    billed boolean NOT NULL,
    dispensed_at timestamp(6) with time zone NOT NULL,
    dispensed_by uuid,
    medicine_name character varying(120) NOT NULL,
    patient_id uuid NOT NULL,
    patient_name character varying(120),
    pharmacy_item_id uuid NOT NULL,
    quantity integer NOT NULL,
    total_amount numeric(10,2) NOT NULL,
    unit_price numeric(10,2) NOT NULL
);


--
-- Name: payments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.payments (
    id uuid NOT NULL,
    amount numeric(12,2) NOT NULL,
    bill_id uuid NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    created_by uuid,
    gateway_response character varying(2000),
    notes character varying(2000),
    patient_id uuid NOT NULL,
    payment_date timestamp(6) with time zone NOT NULL,
    payment_method character varying(32) NOT NULL,
    refund_reason character varying(500),
    refunded_amount numeric(12,2),
    refunded_at timestamp(6) with time zone,
    refunded_by uuid,
    status character varying(32) NOT NULL,
    transaction_reference character varying(80) NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    version bigint,
    CONSTRAINT payments_payment_method_check CHECK (((payment_method)::text = ANY (ARRAY[('CASH'::character varying)::text, ('CARD'::character varying)::text, ('UPI'::character varying)::text, ('NET_BANKING'::character varying)::text, ('WALLET'::character varying)::text, ('CHEQUE'::character varying)::text, ('DEMAND_DRAFT'::character varying)::text, ('INSURANCE'::character varying)::text]))),
    CONSTRAINT payments_status_check CHECK (((status)::text = ANY (ARRAY[('PENDING'::character varying)::text, ('PAID'::character varying)::text, ('FAILED'::character varying)::text, ('REFUNDED'::character varying)::text])))
);


--
-- Name: pharmacy_inventory; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pharmacy_inventory (
    id uuid NOT NULL,
    batch_number character varying(64),
    category character varying(60) NOT NULL,
    created_at timestamp(6) with time zone NOT NULL,
    created_by uuid,
    dosage_form character varying(32) NOT NULL,
    expiry_date date,
    generic_name character varying(120) NOT NULL,
    manufacturer character varying(120),
    medicine_name character varying(120) NOT NULL,
    reorder_threshold integer NOT NULL,
    stock_quantity integer NOT NULL,
    strength character varying(32) NOT NULL,
    unit_price numeric(10,2) NOT NULL,
    updated_at timestamp(6) with time zone NOT NULL,
    version bigint,
    CONSTRAINT pharmacy_inventory_category_check CHECK (((category)::text = ANY (ARRAY[('ANTIBIOTIC'::character varying)::text, ('ANALGESIC'::character varying)::text, ('ANTIPYRETIC'::character varying)::text, ('CARDIOVASCULAR'::character varying)::text, ('RESPIRATORY'::character varying)::text, ('ANTIHISTAMINE'::character varying)::text, ('ANTIDIABETIC'::character varying)::text, ('GASTROINTESTINAL'::character varying)::text, ('PSYCHOTROPIC'::character varying)::text, ('ANTICOAGULANT'::character varying)::text, ('VITAMIN_SUPPLEMENT'::character varying)::text, ('TOPICAL'::character varying)::text, ('OPHTHALMIC'::character varying)::text, ('OTHER'::character varying)::text]))),
    CONSTRAINT pharmacy_inventory_dosage_form_check CHECK (((dosage_form)::text = ANY (ARRAY[('TABLET'::character varying)::text, ('CAPSULE'::character varying)::text, ('SYRINGE'::character varying)::text, ('SUSPENSION'::character varying)::text, ('INJECTION'::character varying)::text, ('OINTMENT'::character varying)::text, ('CREAM'::character varying)::text, ('GEL'::character varying)::text, ('DROPS'::character varying)::text, ('INHALER'::character varying)::text, ('PATCH'::character varying)::text, ('SUPPOSITORY'::character varying)::text])))
);


--
-- Data for Name: bills; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.bills VALUES ('c761bb4f-24b9-4c3f-b078-db28ea6395b5', '4d8beeda-8faa-49e7-ba8c-66e21ec39258', 1500.00, '2026-09-22 11:43:55.67342+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Auto-generated Consultation Bill', 0.00, '2026-09-22 13:11:30.136504+05:30', 'c728247e-f6d8-43a8-b0e0-0df0f604a67c', 'CARD', 'PAID', 1500.00, 75.00, 5.00, 1575.00, 'TXN-5C2E444618B04206', 'ACP-2026-000002', '2026-09-22 13:11:30.148085+05:30', 1, 0.00);
INSERT INTO public.bills VALUES ('268947ca-033e-4462-81d8-123178ec520c', 'ef87cd2e-a952-48e4-bf9a-6e48c125e5e4', 1500.00, '2026-09-22 14:33:57.340251+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Auto-generated Consultation Bill', 0.00, '2026-09-22 14:42:13.862952+05:30', '8a116705-25fd-4bc5-8d8b-50113521a0d4', 'CARD', 'PAID', 1500.00, 75.00, 5.00, 1575.00, 'TXN_CARD_999', 'ACP-2026-000003', '2026-09-22 14:42:13.878014+05:30', 1, 0.00);
INSERT INTO public.bills VALUES ('53080f56-cc20-4719-b342-e5da55a8bf65', '98fad8c8-18f3-4c88-8868-515c2c5738a5', 1500.00, '2026-09-22 15:05:52.777933+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Auto-generated Consultation Bill', 0.00, '2026-09-22 15:12:43.056751+05:30', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'UPI', 'PAID', 1500.00, 75.00, 5.00, 1575.00, 'TXN_UPI_555', 'ACP-2026-000004', '2026-09-22 15:12:43.058771+05:30', 1, 0.00);
INSERT INTO public.bills VALUES ('6fc03643-cc11-415f-bbc9-49fbcc561843', '66c8f503-f1d0-48fd-ad7e-b9ccf3096ba9', 1500.00, '2026-10-27 17:49:48.138304+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Auto-generated Consultation Bill', 0.00, '2026-10-27 17:59:57.371813+05:30', 'b8b53eb0-8ee3-4619-8423-3e62a53f3360', 'CASH', 'PAID', 1500.00, 75.00, 5.00, 1575.00, 'TXN-71A7B0B350624124', 'ACP-2026-000005', '2026-10-27 17:59:57.38003+05:30', 1, 0.00);
INSERT INTO public.bills VALUES ('5e2e5a38-39ab-4bde-972d-d28dc3524c05', 'd6883e37-639c-42ab-aafa-9226829b245d', 1500.00, '2026-09-21 13:12:04.5738+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Auto-generated Consultation Bill', 0.00, '2026-10-27 18:00:07.681761+05:30', '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', 'UPI', 'PAID', 1500.00, 75.00, 5.00, 1575.00, 'TXN-6ACF674E14C8484B', 'ACP-2026-000001', '2026-10-27 18:00:07.689271+05:30', 1, 0.00);
INSERT INTO public.bills VALUES ('f67dc717-2dec-461e-92e2-f3a89450a565', NULL, 87.00, '2026-10-28 10:54:44.850375+05:30', NULL, 6.76, 4.00, 0.12, 76.00, '', 6.00, '2026-10-28 10:55:11.175691+05:30', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'UPI', 'PAID', 169.12, 12.99, 8.00, 175.35, 'UPI-REF-192001', NULL, '2026-10-28 10:55:11.186066+05:30', 1, 0.00);
INSERT INTO public.bills VALUES ('324ec9d9-e166-4323-885f-24f164a3e5e5', NULL, 0.00, '2026-10-28 22:37:24.489505+05:30', NULL, 0.00, 0.00, 0.00, 100.00, '', 0.00, NULL, '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', NULL, 'PENDING', 100.00, 0.00, 0.00, 100.00, NULL, NULL, '2026-10-28 22:37:24.489505+05:30', 0, 0.00);
INSERT INTO public.bills VALUES ('343e2110-35ef-4d4a-850a-3218e16829fb', NULL, 100.00, '2026-10-28 12:23:57.313657+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Auto-generated for appointment on 2026-09-25', 0.00, '2026-10-28 22:37:33.6339+05:30', 'c728247e-f6d8-43a8-b0e0-0df0f604a67c', 'UPI', 'PAID', 100.00, 0.00, 0.00, 100.00, 'UPI-REF-363011', NULL, '2026-10-28 22:37:33.63581+05:30', 1, 0.00);
INSERT INTO public.bills VALUES ('71868b6c-d26a-47af-a70a-e46675324620', 'a6f42e66-17a5-4ae9-a634-fd80cabc6b7f', 1500.00, '2026-10-28 23:04:55.462181+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Auto-generated Consultation Bill', 0.00, NULL, '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', NULL, 'PENDING', 1500.00, 75.00, 5.00, 1575.00, NULL, 'ACP-2026-000001', '2026-10-28 23:04:55.462181+05:30', 0, 0.00);
INSERT INTO public.bills VALUES ('02ca7e14-2d89-4e94-b375-51ceafe8b4d0', '1a6e5542-08e6-444c-8286-ff1c3e02bdf9', 1500.00, '2026-10-28 23:19:13.613887+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Auto-generated Consultation Bill', 0.00, '2026-10-28 23:44:45.570489+05:30', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'UPI', 'PAID', 1500.00, 75.00, 5.00, 1575.00, 'UPI-REF-465304', 'ACP-2026-000004', '2026-10-28 23:44:45.582554+05:30', 1, 0.00);
INSERT INTO public.bills VALUES ('31d639ba-fea5-4831-a5bf-ebc936ff732c', NULL, 100.00, '2026-10-28 23:05:17.313797+05:30', NULL, 0.00, 0.00, 0.00, 78.75, 'Auto-generated for appointment on 2026-10-28; + Dispensed: 15x Amoxicillin 500mg', 0.00, NULL, '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', NULL, 'PENDING', 100.00, 0.00, 0.00, 100.00, NULL, NULL, '2026-10-29 12:12:39.37649+05:30', 1, 0.00);
INSERT INTO public.bills VALUES ('2f1975a5-fac4-4813-b4a8-8a88fc3c2a30', NULL, 0.00, '2026-10-29 12:55:46.258475+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Inpatient Discharge: Bed ICU-01 (ICU): 2 day(s) @ $5000 | Bed GEN-05 (General): 1 day(s) @ $1500', 0.00, NULL, '00000000-0000-0000-0000-000000000002', NULL, 'PENDING', 10000.00, 0.00, 0.00, 10000.00, NULL, NULL, '2026-10-29 12:55:54.356483+05:30', 1, 11500.00);
INSERT INTO public.bills VALUES ('e401790e-50ce-4c45-9bff-8bcf73386f86', NULL, 500.00, '2026-10-31 09:40:00.711229+05:30', NULL, 0.00, 0.00, 0.00, 0.00, '', 0.00, NULL, 'c0f53c70-78e5-4023-a408-56712e3d55b5', NULL, 'PENDING', 500.00, 25.00, 5.00, 525.00, NULL, NULL, '2026-10-31 09:40:00.711229+05:30', 0, 0.00);
INSERT INTO public.bills VALUES ('7bd6f667-d685-4e98-99cb-373852787cab', NULL, 0.00, '2026-10-29 12:59:00.777741+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Inpatient Discharge: Bed ICU-03 (ICU): 3 day(s) @ $5000', 0.00, '2026-10-29 13:09:22.990064+05:30', '00000000-0000-0000-0000-000000000099', 'UPI', 'PAID', 15000.00, 0.00, 0.00, 15000.00, 'UPI-REF-679641', NULL, '2026-10-29 13:09:22.993963+05:30', 1, 15000.00);
INSERT INTO public.bills VALUES ('6fa0556e-a2f5-4f66-a0f9-901d11de28fc', NULL, 500.00, '2026-10-29 13:25:38.833659+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Auto-generated Consolidated Bill (1 patient items)', 0.00, NULL, 'c728247e-f6d8-43a8-b0e0-0df0f604a67c', NULL, 'PENDING', 500.00, 25.00, 5.00, 525.00, NULL, NULL, '2026-10-29 13:25:38.833659+05:30', 0, 0.00);
INSERT INTO public.bills VALUES ('247d4b66-a02a-45a0-9b91-df876b44db2d', NULL, 500.00, '2026-10-29 16:21:24.435362+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Auto-aggregated: 1 items (Doctor Consultation Fee...)', 0.00, NULL, '8a116705-25fd-4bc5-8d8b-50113521a0d4', NULL, 'PENDING', 500.00, 25.00, 5.00, 525.00, NULL, NULL, '2026-10-29 16:21:24.435362+05:30', 0, 0.00);
INSERT INTO public.bills VALUES ('530fa5e1-467d-4aa9-90ef-63e0aac44d02', NULL, 50.00, '2026-11-01 19:33:36.386448+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Test', 0.00, NULL, '02d010d0-febc-48f8-bf0b-fef305a58fa6', NULL, 'PENDING', 50.00, 2.50, 5.00, 52.50, NULL, NULL, '2026-11-01 19:33:36.386448+05:30', 0, 0.00);
INSERT INTO public.bills VALUES ('62f2ea84-529d-4a4d-a359-ec07cedc7fbd', 'd1bd3bc7-4bba-46d8-a0cd-e538b290ce9d', 100.00, '2026-11-01 19:48:06.304288+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Consultation fee test', 0.00, NULL, '02d010d0-febc-48f8-bf0b-fef305a58fa6', NULL, 'PENDING', 100.00, 5.00, 5.00, 105.00, NULL, NULL, '2026-11-01 19:48:06.304288+05:30', 0, 0.00);
INSERT INTO public.bills VALUES ('95fee0e0-623b-4998-a30e-c30f0d3d4cd4', NULL, 500.00, '2026-10-31 09:34:29.29562+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Auto-aggregated: 1 items (Doctor Consultation Fee...)', 0.00, '2026-10-31 09:37:14.532993+05:30', 'c0f53c70-78e5-4023-a408-56712e3d55b5', 'UPI', 'PAID', 2000.00, 100.00, 5.00, 2100.00, 'UPI-REF-914430', NULL, '2026-10-31 09:37:14.53761+05:30', 1, 1500.00);
INSERT INTO public.bills VALUES ('01df94c6-87a0-483b-a103-2c7a1bc290d4', '6a829ddf-4995-42e6-8f61-19cbce94a575', 100.00, '2026-11-01 19:53:59.831751+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Auto-generated consultation fee for appointment on 2026-11-01', 0.00, '2026-11-01 21:46:34.261206+05:30', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'UPI', 'PAID', 100.00, 5.00, 5.00, 105.00, 'UPI-REF-207825', NULL, '2026-11-01 21:46:34.278963+05:30', 1, 0.00);
INSERT INTO public.bills VALUES ('1656f235-2a15-4b0f-8a72-4b2a22ad7dbe', NULL, 500.00, '2026-10-29 12:16:46.288151+05:30', NULL, 0.00, 0.00, 120.00, 99.75, 'Auto-generated Consolidated Bill (2 patient items) | Bed ER-03 (EMERGENCY): 1 day(s) @ $4000.00; Auto-updated from patient usage: 0 items; + Lab: Comprehensive Metabolic Panel (CMP) ($120.0); Auto-updated from patient usage: 0 items', 0.00, '2026-11-01 21:58:45.123107+05:30', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'UPI', 'PAID', 599.75, 29.99, 5.00, 629.74, 'UPI-REF-925627', NULL, '2026-11-01 21:58:45.142218+05:30', 5, 4000.00);
INSERT INTO public.bills VALUES ('a933e06f-f40b-4b58-a910-68fd45bc7efb', NULL, 500.00, '2026-11-01 22:00:51.952026+05:30', NULL, 0.00, 0.00, 40.00, 0.00, 'Auto-generated Consolidated Bill (1 patient items); Auto-updated from patient usage: 0 items; + Lab: Lipid Profile ($40.0)', 0.00, '2026-11-01 22:19:53.175364+05:30', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'UPI', 'PAID', 500.00, 25.00, 5.00, 525.00, 'UPI-REF-698944', NULL, '2026-11-01 22:19:53.177383+05:30', 3, 0.00);
INSERT INTO public.bills VALUES ('a5f6554b-9fb5-4ec5-bba2-89f1dabf160e', NULL, 0.00, '2026-11-01 22:39:23.577423+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Inpatient Discharge: Bed ER-02 (EMERGENCY): 1 day(s) @ $4000.00', 0.00, NULL, '5a8ccec4-1782-4651-951c-de71ae985509', NULL, 'PENDING', 4000.00, 0.00, 0.00, 4000.00, NULL, NULL, '2026-11-01 22:39:23.577423+05:30', 0, 4000.00);
INSERT INTO public.bills VALUES ('431241da-0528-4026-86cd-af38dbe590a1', 'b49930c6-2f67-489d-8a95-f6d03ab88f75', 100.00, '2026-11-02 00:06:08.800399+05:30', NULL, 0.00, 0.00, 0.00, 0.00, 'Auto-generated consultation fee for appointment on 2026-11-03', 0.00, NULL, '795881cb-6bb7-47c7-a7cf-50be017c9cad', NULL, 'PENDING', 100.00, 5.00, 5.00, 105.00, NULL, NULL, '2026-11-02 00:06:08.800399+05:30', 0, 0.00);


--
-- Data for Name: insurance_claims; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: lab_test_orders; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.lab_test_orders VALUES ('6e6f6ffb-dcf4-47c6-8a4f-64eb1fc466a1', 'NORMAL', NULL, 'BIOCHEMISTRY', '2026-10-28 22:32:40.823355+05:30', '2026-10-28 22:32:40.750498+05:30', 'efdbc11d-8000-4943-8095-f48e9f80eef9', '2026-10-28 22:32:40.750498+05:30', 'efdbc11d-8000-4943-8095-f48e9f80eef9', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'ROUTINE', 'Cholesterol < 200 mg/dL', NULL, '2026-10-28 22:32:40.823355+05:30', 'efdbc11d-8000-4943-8095-f48e9f80eef9', 'Total Cholesterol: 185 mg/dL (Normal), HDL: 52 mg/dL, Triglycerides: 140 mg/dL', '2026-10-28 22:32:40.823355+05:30', 'efdbc11d-8000-4943-8095-f48e9f80eef9', NULL, 'COMPLETED', 'Lipid Profile Panel', NULL, '2026-10-28 22:32:40.824355+05:30', 1, NULL, NULL, NULL);
INSERT INTO public.lab_test_orders VALUES ('2989479c-ca5d-4ee4-b535-3e57e01fc24a', 'NORMAL', NULL, 'URINE', '2026-10-29 12:14:22.660262+05:30', '2026-10-28 22:33:54.965702+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', '2026-10-28 22:33:54.965702+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'URGENT', 'Standard reference range', NULL, '2026-10-29 12:14:08.969137+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'Analysis completed and verified.', '2026-10-29 12:14:08.969137+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', NULL, 'COMPLETED', 'Liver Function Test (LFT)', NULL, '2026-10-29 12:14:22.660262+05:30', 2, NULL, NULL, NULL);
INSERT INTO public.lab_test_orders VALUES ('5225ed75-ea60-4df8-894b-43f9563d2045', 'NORMAL', NULL, 'RADIOLOGY', '2026-10-31 09:19:27.614815+05:30', '2026-10-31 09:18:58.534342+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', '2026-10-31 09:18:58.534342+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'URGENT', 'Standard reference range', NULL, '2026-10-31 09:19:27.614815+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'Negative', '2026-10-31 09:19:27.614815+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', NULL, 'COMPLETED', 'Comprehensive Metabolic Panel (CMP)', NULL, '2026-10-31 09:19:27.614815+05:30', 2, '1656f235-2a15-4b0f-8a72-4b2a22ad7dbe', true, 120.00);
INSERT INTO public.lab_test_orders VALUES ('1b1084f2-b5e3-432e-834f-855eaa4d4498', NULL, NULL, 'BLOOD', NULL, '2026-11-01 22:15:01.040833+05:30', '76d954d6-234e-499e-95a7-e941fa2de6f1', '2026-11-01 22:15:01.040833+05:30', '76d954d6-234e-499e-95a7-e941fa2de6f1', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'URGENT', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'ORDERED', 'Lipid Profile', NULL, '2026-11-01 22:15:01.075034+05:30', 1, 'a933e06f-f40b-4b58-a910-68fd45bc7efb', true, 40.00);


--
-- Data for Name: patient_admission_records; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.patient_admission_records VALUES ('4f5393b7-b28d-419f-9057-a6a20f67c55c', '32f8e75f-e949-46eb-ae69-861dee5eac71', '2026-10-27 12:55:46.058641+05:30', 'ICU-01', '2f1975a5-fac4-4813-b4a8-8a88fc3c2a30', true, '2026-10-29 12:55:46.296187+05:30', 5000.00, 'Patient stabilized and discharged.', '2026-10-29 12:55:46.063641+05:30', '00000000-0000-0000-0000-000000000002', 'Test Inpatient', 2, 10000.00, 'ICU');
INSERT INTO public.patient_admission_records VALUES ('70f8907a-5628-4e25-b344-c3e763a7abab', '72b69d86-b0e8-4dce-9bf1-5b1e202f4a7f', '2026-10-28 12:55:54.17911+05:30', 'GEN-05', '2f1975a5-fac4-4813-b4a8-8a88fc3c2a30', true, '2026-10-29 12:55:54.355785+05:30', 1500.00, 'Moved from general ward.', '2026-10-29 12:55:54.185003+05:30', '00000000-0000-0000-0000-000000000002', 'Test Inpatient', 1, 1500.00, 'General');
INSERT INTO public.patient_admission_records VALUES ('a0798cea-f198-438d-ba13-77aaefc9a803', 'b26a7839-c1ba-485d-b958-fa1146621e5e', '2026-10-26 12:58:59.672619+05:30', 'ICU-03', '7bd6f667-d685-4e98-99cb-373852787cab', true, '2026-10-29 12:59:00.827536+05:30', 5000.00, 'Patient discharged in stable condition', '2026-10-29 12:58:59.678613+05:30', '00000000-0000-0000-0000-000000000099', 'Rohan Sharma', 3, 15000.00, 'ICU');
INSERT INTO public.patient_admission_records VALUES ('9fdc977a-10ba-41fc-85e1-4899c46e6ef8', '15a4e6d0-b0db-452b-8cc9-0812a3d3a471', '2026-10-29 12:04:21.976743+05:30', 'ER-03', '1656f235-2a15-4b0f-8a72-4b2a22ad7dbe', true, '2026-10-29 13:08:27.957269+05:30', 4000.00, 'Test clinical discharge', '2026-10-29 13:08:27.633049+05:30', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'Neha Gupta', 1, 4000.00, 'EMERGENCY');
INSERT INTO public.patient_admission_records VALUES ('98b020d3-ffa6-4c45-ab1d-a10e6b88a732', 'c7b9ddec-ee70-4978-aef2-194cb38ab18f', '2026-11-01 22:39:22.873529+05:30', 'ER-02', 'a5f6554b-9fb5-4ec5-bba2-89f1dabf160e', true, '2026-11-01 22:39:23.584814+05:30', 4000.00, 'Patient stabilized and cleared for discharge. Cleaning ordered.', '2026-11-01 22:39:23.015783+05:30', '5a8ccec4-1782-4651-951c-de71ae985509', 'Ramesh Gupta', 1, 4000.00, 'EMERGENCY');


--
-- Data for Name: patient_dispense_records; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.patient_dispense_records VALUES ('078ee692-d24b-447c-858c-9ef45d598a84', '31d639ba-fea5-4831-a5bf-ebc936ff732c', true, '2026-10-29 12:12:39.374612+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'Amoxicillin 500mg (500mg)', '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', 'Rahul Kumar', '82bb0020-c1cf-404d-b5d2-a34dc8898606', 15, 78.75, 5.25);
INSERT INTO public.patient_dispense_records VALUES ('2ca6b3e7-23c3-481d-8430-2ba8e558cf4a', '1656f235-2a15-4b0f-8a72-4b2a22ad7dbe', true, '2026-10-29 12:12:23.026074+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'Amoxicillin 500mg (500mg)', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', 'Neha Gupta', '82bb0020-c1cf-404d-b5d2-a34dc8898606', 19, 99.75, 5.25);


--
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.payments VALUES ('73d187b3-dbe3-4b90-8a4f-6c9a62c9b97a', 1575.00, 'c761bb4f-24b9-4c3f-b078-db28ea6395b5', '2026-09-22 13:11:30.118905+05:30', 'd8c3d773-4d92-48da-b84b-82c794417db2', NULL, NULL, 'c728247e-f6d8-43a8-b0e0-0df0f604a67c', '2026-09-22 13:11:30.118905+05:30', 'CARD', NULL, 0.00, NULL, NULL, 'PAID', 'TXN-5C2E444618B04206', '2026-09-22 13:11:30.118905+05:30', 0);
INSERT INTO public.payments VALUES ('0239188f-f372-49b6-9a3f-605f9f6e1cbd', 1575.00, '268947ca-033e-4462-81d8-123178ec520c', '2026-09-22 14:42:13.861945+05:30', '799de6e5-247e-417c-abf6-280c7536176e', NULL, NULL, '8a116705-25fd-4bc5-8d8b-50113521a0d4', '2026-09-22 14:42:13.861945+05:30', 'CARD', NULL, 0.00, NULL, NULL, 'PAID', 'TXN_CARD_999', '2026-09-22 14:42:13.861945+05:30', 0);
INSERT INTO public.payments VALUES ('33407811-259a-49a4-b795-2861f863bf40', 1575.00, '53080f56-cc20-4719-b342-e5da55a8bf65', '2026-09-22 15:12:43.056751+05:30', 'fc0a14ff-9843-4868-af29-6a0e0741aeb8', NULL, NULL, '66699d3f-0624-4d5e-89e6-d75eb9d0e791', '2026-09-22 15:12:43.056751+05:30', 'UPI', NULL, 0.00, NULL, NULL, 'PAID', 'TXN_UPI_555', '2026-09-22 15:12:43.056751+05:30', 0);
INSERT INTO public.payments VALUES ('549406fd-9370-4323-b199-1387fa9b1977', 1575.00, '6fc03643-cc11-415f-bbc9-49fbcc561843', '2026-10-27 17:59:57.369775+05:30', '821b049f-6566-43a0-9356-85272af52b2c', NULL, NULL, 'b8b53eb0-8ee3-4619-8423-3e62a53f3360', '2026-10-27 17:59:57.369775+05:30', 'CASH', NULL, 0.00, NULL, NULL, 'PAID', 'TXN-71A7B0B350624124', '2026-10-27 17:59:57.369775+05:30', 0);
INSERT INTO public.payments VALUES ('a4ae00f0-80ef-47af-a329-5b929e81e499', 1575.00, '5e2e5a38-39ab-4bde-972d-d28dc3524c05', '2026-10-27 18:00:07.680556+05:30', '821b049f-6566-43a0-9356-85272af52b2c', NULL, NULL, '2dcc799c-cf34-46c8-a6bc-56f1edd1c211', '2026-10-27 18:00:07.680556+05:30', 'UPI', NULL, 0.00, NULL, NULL, 'PAID', 'TXN-6ACF674E14C8484B', '2026-10-27 18:00:07.680556+05:30', 0);
INSERT INTO public.payments VALUES ('b1cae532-822c-4712-af13-bcfedb584c50', 175.35, 'f67dc717-2dec-461e-92e2-f3a89450a565', '2026-10-28 10:55:11.174691+05:30', '04405c04-b718-4eae-ba07-ddc69308e5bb', NULL, 'Simulated online payment via ApexCare Gateway (UPI)', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', '2026-10-28 10:55:11.174691+05:30', 'UPI', NULL, 0.00, NULL, NULL, 'PAID', 'UPI-REF-192001', '2026-10-28 10:55:11.174691+05:30', 0);
INSERT INTO public.payments VALUES ('4d8467ee-8a84-48a3-b2cd-78b902e05b9c', 100.00, '343e2110-35ef-4d4a-850a-3218e16829fb', '2026-10-28 22:37:33.631894+05:30', '04405c04-b718-4eae-ba07-ddc69308e5bb', NULL, 'Simulated online payment via ApexCare Gateway (UPI)', 'c728247e-f6d8-43a8-b0e0-0df0f604a67c', '2026-10-28 22:37:33.631894+05:30', 'UPI', NULL, 0.00, NULL, NULL, 'PAID', 'UPI-REF-363011', '2026-10-28 22:37:33.631894+05:30', 0);
INSERT INTO public.payments VALUES ('f486602b-f593-49c7-af7d-4b6741249ef1', 1575.00, '02ca7e14-2d89-4e94-b375-51ceafe8b4d0', '2026-10-28 23:44:45.570489+05:30', '59fc0482-ee63-41b1-99e6-1a58f44d59ff', NULL, 'Simulated online payment via ApexCare Gateway (UPI)', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', '2026-10-28 23:44:45.570489+05:30', 'UPI', NULL, 0.00, NULL, NULL, 'PAID', 'UPI-REF-465304', '2026-10-28 23:44:45.570489+05:30', 0);
INSERT INTO public.payments VALUES ('46d33060-7cc6-4f33-ba02-e240be5dd37a', 15000.00, '7bd6f667-d685-4e98-99cb-373852787cab', '2026-10-29 13:09:22.990064+05:30', '59fc0482-ee63-41b1-99e6-1a58f44d59ff', NULL, 'Simulated online payment via ApexCare Gateway (UPI)', '00000000-0000-0000-0000-000000000099', '2026-10-29 13:09:22.990064+05:30', 'UPI', NULL, 0.00, NULL, NULL, 'PAID', 'UPI-REF-679641', '2026-10-29 13:09:22.990064+05:30', 0);
INSERT INTO public.payments VALUES ('b0164bd4-6605-40e2-8582-11b36cda62d0', 2100.00, '95fee0e0-623b-4998-a30e-c30f0d3d4cd4', '2026-10-31 09:37:14.53041+05:30', '76d954d6-234e-499e-95a7-e941fa2de6f1', NULL, 'Simulated online payment via ApexCare Gateway (UPI)', 'c0f53c70-78e5-4023-a408-56712e3d55b5', '2026-10-31 09:37:14.53041+05:30', 'UPI', NULL, 0.00, NULL, NULL, 'PAID', 'UPI-REF-914430', '2026-10-31 09:37:14.53041+05:30', 0);
INSERT INTO public.payments VALUES ('2ae3ae84-9dc6-4778-8637-9f37171dcc76', 105.00, '01df94c6-87a0-483b-a103-2c7a1bc290d4', '2026-11-01 21:46:34.261206+05:30', '59fc0482-ee63-41b1-99e6-1a58f44d59ff', NULL, 'Simulated online payment via ApexCare Gateway (UPI)', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', '2026-11-01 21:46:34.261206+05:30', 'UPI', NULL, 0.00, NULL, NULL, 'PAID', 'UPI-REF-207825', '2026-11-01 21:46:34.261206+05:30', 0);
INSERT INTO public.payments VALUES ('7569ee06-3964-46ff-8632-2af103760d61', 629.74, '1656f235-2a15-4b0f-8a72-4b2a22ad7dbe', '2026-11-01 21:58:45.117328+05:30', '59fc0482-ee63-41b1-99e6-1a58f44d59ff', NULL, 'Simulated online payment via ApexCare Gateway (UPI)', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', '2026-11-01 21:58:45.117328+05:30', 'UPI', NULL, 0.00, NULL, NULL, 'PAID', 'UPI-REF-925627', '2026-11-01 21:58:45.117328+05:30', 0);
INSERT INTO public.payments VALUES ('80d05d08-46d0-417f-8b45-5cefded2ba54', 525.00, 'a933e06f-f40b-4b58-a910-68fd45bc7efb', '2026-11-01 22:19:53.175364+05:30', '76d954d6-234e-499e-95a7-e941fa2de6f1', NULL, 'Simulated online payment via ApexCare Gateway (UPI)', '66699d3f-0624-4d5e-89e6-d75eb9d0e791', '2026-11-01 22:19:53.175364+05:30', 'UPI', NULL, 0.00, NULL, NULL, 'PAID', 'UPI-REF-698944', '2026-11-01 22:19:53.175364+05:30', 0);


--
-- Data for Name: pharmacy_inventory; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.pharmacy_inventory VALUES ('236820dd-9e89-48a0-a553-5febe961a4b4', 'B-DD433B96', 'ANTIBIOTIC', '2026-10-28 22:25:37.227638+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'TABLET', NULL, 'gbvbkj,m', NULL, 'fghjkl', 20, 106, '500', 10.00, '2026-10-28 22:26:00.380157+05:30', 1);
INSERT INTO public.pharmacy_inventory VALUES ('f90c40d5-c319-4403-9afb-a0fecdcdfdf6', 'B-C24C73B7', 'ANTIBIOTIC', '2026-10-28 22:26:44.834897+05:30', 'b2c7e59a-7166-40cd-9fd5-8596b636c3dc', 'SUSPENSION', NULL, 'Dextromethorphan', 'Abbott', 'Cough Syrup 9696', 5, 25, '10mg/5ml', 8.50, '2026-10-28 22:26:44.834897+05:30', 0);
INSERT INTO public.pharmacy_inventory VALUES ('6126b845-e1e5-43fe-8cb7-108c4fc0bcb4', 'AZI-6703', 'ANTIBIOTIC', '2026-10-28 22:32:40.569873+05:30', 'efdbc11d-8000-4943-8095-f48e9f80eef9', 'TABLET', NULL, 'Azithromycin', 'Pfizer', 'Azithromycin 500mg 6703', 10, 80, '500mg', 12.00, '2026-10-28 22:32:40.569873+05:30', 0);
INSERT INTO public.pharmacy_inventory VALUES ('82bb0020-c1cf-404d-b5d2-a34dc8898606', 'AMX-BATCH-2399', 'ANTIBIOTIC', '2026-10-28 22:25:45.292661+05:30', 'ef873c37-479d-4c45-ad97-1d05d4e4b87e', 'CAPSULE', NULL, 'Amoxicillin', 'Cipla', 'Amoxicillin 500mg', 15, 103, '500mg', 5.25, '2026-10-29 12:13:13.24886+05:30', 4);
INSERT INTO public.pharmacy_inventory VALUES ('51fca6e5-da39-4d3b-8b83-c11e98af1ae0', 'B-3AE07993', 'ANTIBIOTIC', '2026-10-31 09:28:33.140931+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'TABLET', '2027-09-24', 'hjknkbjn', NULL, 'hiloi', 20, 100, '500mg', 10.00, '2026-10-31 09:28:33.140931+05:30', 0);
INSERT INTO public.pharmacy_inventory VALUES ('4d32023d-aeba-41bf-838f-d40fbf618b61', 'BATCH-001', 'ANALGESIC', '2026-10-31 09:29:06.02883+05:30', 'b4735b75-ac88-4579-9733-7e0be90ef223', 'TABLET', '2027-06-30', 'Acetaminophen', 'ApexCare Pharma', 'Paracetamol Test', 20, 100, '500mg', 5.50, '2026-10-31 09:29:06.02883+05:30', 0);


--
-- Name: bills bills_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bills
    ADD CONSTRAINT bills_pkey PRIMARY KEY (id);


--
-- Name: insurance_claims insurance_claims_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insurance_claims
    ADD CONSTRAINT insurance_claims_pkey PRIMARY KEY (id);


--
-- Name: lab_test_orders lab_test_orders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lab_test_orders
    ADD CONSTRAINT lab_test_orders_pkey PRIMARY KEY (id);


--
-- Name: patient_admission_records patient_admission_records_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.patient_admission_records
    ADD CONSTRAINT patient_admission_records_pkey PRIMARY KEY (id);


--
-- Name: patient_dispense_records patient_dispense_records_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.patient_dispense_records
    ADD CONSTRAINT patient_dispense_records_pkey PRIMARY KEY (id);


--
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (id);


--
-- Name: pharmacy_inventory pharmacy_inventory_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pharmacy_inventory
    ADD CONSTRAINT pharmacy_inventory_pkey PRIMARY KEY (id);


--
-- Name: insurance_claims uk_claims_claim_number; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.insurance_claims
    ADD CONSTRAINT uk_claims_claim_number UNIQUE (claim_number);


--
-- Name: payments uk_payments_txn_ref; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT uk_payments_txn_ref UNIQUE (transaction_reference);


--
-- Name: pharmacy_inventory uk_pharmacy_batch; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pharmacy_inventory
    ADD CONSTRAINT uk_pharmacy_batch UNIQUE (medicine_name, strength, batch_number);


--
-- Name: idx_adm_admission; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_adm_admission ON public.patient_admission_records USING btree (admission_id);


--
-- Name: idx_adm_billed; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_adm_billed ON public.patient_admission_records USING btree (billed);


--
-- Name: idx_adm_discharged; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_adm_discharged ON public.patient_admission_records USING btree (discharged_at);


--
-- Name: idx_adm_patient; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_adm_patient ON public.patient_admission_records USING btree (patient_id);


--
-- Name: idx_bills_appointment_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_bills_appointment_id ON public.bills USING btree (appointment_id);


--
-- Name: idx_bills_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_bills_created_at ON public.bills USING btree (created_at);


--
-- Name: idx_bills_paid_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_bills_paid_at ON public.bills USING btree (paid_at);


--
-- Name: idx_bills_patient_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_bills_patient_id ON public.bills USING btree (patient_id);


--
-- Name: idx_bills_patient_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_bills_patient_status ON public.bills USING btree (patient_id, payment_status);


--
-- Name: idx_bills_payment_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_bills_payment_status ON public.bills USING btree (payment_status);


--
-- Name: idx_bills_unique_patient; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_bills_unique_patient ON public.bills USING btree (unique_patient_id);


--
-- Name: idx_claims_bill; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_claims_bill ON public.insurance_claims USING btree (bill_id);


--
-- Name: idx_claims_patient; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_claims_patient ON public.insurance_claims USING btree (patient_id);


--
-- Name: idx_claims_provider; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_claims_provider ON public.insurance_claims USING btree (provider_name);


--
-- Name: idx_claims_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_claims_status ON public.insurance_claims USING btree (status);


--
-- Name: idx_claims_status_submitted; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_claims_status_submitted ON public.insurance_claims USING btree (status, submitted_at);


--
-- Name: idx_claims_submitted_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_claims_submitted_at ON public.insurance_claims USING btree (submitted_at);


--
-- Name: idx_dispense_billed; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dispense_billed ON public.patient_dispense_records USING btree (billed);


--
-- Name: idx_dispense_created; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dispense_created ON public.patient_dispense_records USING btree (dispensed_at);


--
-- Name: idx_dispense_patient; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dispense_patient ON public.patient_dispense_records USING btree (patient_id);


--
-- Name: idx_lab_abnormal; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_lab_abnormal ON public.lab_test_orders USING btree (abnormal_flag);


--
-- Name: idx_lab_appointment; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_lab_appointment ON public.lab_test_orders USING btree (appointment_id);


--
-- Name: idx_lab_category; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_lab_category ON public.lab_test_orders USING btree (category);


--
-- Name: idx_lab_doctor; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_lab_doctor ON public.lab_test_orders USING btree (doctor_id);


--
-- Name: idx_lab_ordered_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_lab_ordered_at ON public.lab_test_orders USING btree (ordered_at);


--
-- Name: idx_lab_patient; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_lab_patient ON public.lab_test_orders USING btree (patient_id);


--
-- Name: idx_lab_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_lab_status ON public.lab_test_orders USING btree (status);


--
-- Name: idx_lab_status_ordered; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_lab_status_ordered ON public.lab_test_orders USING btree (status, ordered_at);


--
-- Name: idx_payments_bill_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_payments_bill_id ON public.payments USING btree (bill_id);


--
-- Name: idx_payments_bill_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_payments_bill_status ON public.payments USING btree (bill_id, status);


--
-- Name: idx_payments_method; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_payments_method ON public.payments USING btree (payment_method);


--
-- Name: idx_payments_patient_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_payments_patient_id ON public.payments USING btree (patient_id);


--
-- Name: idx_payments_payment_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_payments_payment_date ON public.payments USING btree (payment_date);


--
-- Name: idx_payments_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_payments_status ON public.payments USING btree (status);


--
-- Name: idx_pharmacy_category; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pharmacy_category ON public.pharmacy_inventory USING btree (category);


--
-- Name: idx_pharmacy_expiry; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pharmacy_expiry ON public.pharmacy_inventory USING btree (expiry_date);


--
-- Name: idx_pharmacy_generic; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pharmacy_generic ON public.pharmacy_inventory USING btree (generic_name);


--
-- Name: idx_pharmacy_low_stock; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pharmacy_low_stock ON public.pharmacy_inventory USING btree (stock_quantity, reorder_threshold);


--
-- Name: idx_pharmacy_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pharmacy_name ON public.pharmacy_inventory USING btree (medicine_name);


--
-- PostgreSQL database dump complete
--

\unrestrict zaa7GlpHPsnsLN4GCZ2Y1uhDFSPsdx9iFa9uE0T7W8zSueTrssvatlQ2KuzBDpN

