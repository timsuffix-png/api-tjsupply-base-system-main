--
-- PostgreSQL database dump
--


-- Dumped from database version 15.19
-- Dumped by pg_dump version 15.19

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

ALTER TABLE IF EXISTS ONLY public.qc_script DROP CONSTRAINT IF EXISTS "FK_fa8f4c4718b7913ce34d42efee7";
ALTER TABLE IF EXISTS ONLY public.qc_record_status DROP CONSTRAINT IF EXISTS "FK_e7deee3e00aedbdd58ec810e947";
ALTER TABLE IF EXISTS ONLY public.qc_record DROP CONSTRAINT IF EXISTS "FK_d9c1f7239c30d9ad8264b2d469b";
ALTER TABLE IF EXISTS ONLY public.repair DROP CONSTRAINT IF EXISTS "FK_d92e0a9037dc052b2fb77b2ac5a";
ALTER TABLE IF EXISTS ONLY public.production_sub DROP CONSTRAINT IF EXISTS "FK_d7a793075d60e7ae22df51e718d";
ALTER TABLE IF EXISTS ONLY public.picknpay_goods DROP CONSTRAINT IF EXISTS "FK_d633ae35d9f519a4e471d27b90f";
ALTER TABLE IF EXISTS ONLY public.formula_project DROP CONSTRAINT IF EXISTS "FK_d0fac444550c5df1abac9bc206a";
ALTER TABLE IF EXISTS ONLY public.construct DROP CONSTRAINT IF EXISTS "FK_bd0307a81e42ab6afbacc83bd7b";
ALTER TABLE IF EXISTS ONLY public.formula_item DROP CONSTRAINT IF EXISTS "FK_b3b6791d9b69f7662e26aa31b71";
ALTER TABLE IF EXISTS ONLY public.repair DROP CONSTRAINT IF EXISTS "FK_88b4bd9d8efe8bb994754dff1a6";
ALTER TABLE IF EXISTS ONLY public.qc_record_status DROP CONSTRAINT IF EXISTS "FK_74e233dbf48342f50024d3cf89b";
ALTER TABLE IF EXISTS ONLY public.production_lot DROP CONSTRAINT IF EXISTS "FK_552fcf9c48bcab3e6f7bb953793";
ALTER TABLE IF EXISTS ONLY public.qc_item_project DROP CONSTRAINT IF EXISTS "FK_51a76e8f9eec97b6a35b45d3d1f";
ALTER TABLE IF EXISTS ONLY public.construct DROP CONSTRAINT IF EXISTS "FK_519c41b7d886dea4fdd03048c8b";
ALTER TABLE IF EXISTS ONLY public.formula_item DROP CONSTRAINT IF EXISTS "FK_4f71dd34cd32c8c2f30829b0f16";
ALTER TABLE IF EXISTS ONLY public.picknpay_goods DROP CONSTRAINT IF EXISTS "FK_4f5828ce5df272f5f4104122fd1";
ALTER TABLE IF EXISTS ONLY public.production_sub DROP CONSTRAINT IF EXISTS "FK_4390ad79948e9680360ffe4b8a5";
ALTER TABLE IF EXISTS ONLY public.user_action DROP CONSTRAINT IF EXISTS "FK_351a5fe07fdf95682db5a5b8956";
ALTER TABLE IF EXISTS ONLY public.qc_item_project DROP CONSTRAINT IF EXISTS "FK_33320951d7f6dcc44d82f3543bf";
ALTER TABLE IF EXISTS ONLY public.picknpay_goods DROP CONSTRAINT IF EXISTS "FK_2b8cc92855d9e3e588b35b5c118";
ALTER TABLE IF EXISTS ONLY public.qc_record DROP CONSTRAINT IF EXISTS "FK_26a59eb8071dd340f2820531081";
ALTER TABLE IF EXISTS ONLY public.order_number DROP CONSTRAINT IF EXISTS "FK_21f174959561c8ed561aea72456";
ALTER TABLE IF EXISTS ONLY public.item DROP CONSTRAINT IF EXISTS "FK_1e67f3d070fd236fe177ec0cbcc";
ALTER TABLE IF EXISTS ONLY public.qc_record DROP CONSTRAINT IF EXISTS "FK_185e3fd8d265b6a412b5b2a381b";
ALTER TABLE IF EXISTS ONLY public.order_number DROP CONSTRAINT IF EXISTS "FK_1318c4515474a806eeb8e2cb8c7";
ALTER TABLE IF EXISTS ONLY public.item_model DROP CONSTRAINT IF EXISTS "FK_120d019f7970d67107e7792cbb9";
ALTER TABLE IF EXISTS ONLY public.construct DROP CONSTRAINT IF EXISTS "FK_1189fe79605e56ade875e5ad28f";
ALTER TABLE IF EXISTS ONLY public.qc_main DROP CONSTRAINT IF EXISTS "FK_091ad42ebcd276e0f6880c96a06";
ALTER TABLE IF EXISTS ONLY public.item DROP CONSTRAINT IF EXISTS "UQ_c6ae12601fed4e2ee5019544ddf";
ALTER TABLE IF EXISTS ONLY public.users_producer DROP CONSTRAINT IF EXISTS "UQ_b50542107a274bba324f176ad7b";
ALTER TABLE IF EXISTS ONLY public.users_producer DROP CONSTRAINT IF EXISTS "UQ_690e8c3fc69fdc53a1a92aa72c4";
ALTER TABLE IF EXISTS ONLY public.qc_main DROP CONSTRAINT IF EXISTS "UQ_63f6ec4ebb519e21dfe7c906e62";
ALTER TABLE IF EXISTS ONLY public.qc_type DROP CONSTRAINT IF EXISTS "UQ_4e5adeb835d04a66f8c18b24560";
ALTER TABLE IF EXISTS ONLY public.item_type DROP CONSTRAINT IF EXISTS "UQ_35f9c99ae0d085f062a1da15961";
ALTER TABLE IF EXISTS ONLY public.qc_script DROP CONSTRAINT IF EXISTS "REL_fa8f4c4718b7913ce34d42efee";
ALTER TABLE IF EXISTS ONLY public.item_model DROP CONSTRAINT IF EXISTS "REL_120d019f7970d67107e7792cbb";
ALTER TABLE IF EXISTS ONLY public.users_producer DROP CONSTRAINT IF EXISTS "PK_fb58f5723854bda28f736b7913b";
ALTER TABLE IF EXISTS ONLY public.qc_type DROP CONSTRAINT IF EXISTS "PK_fb2d2404710d59e95ce6c9c3c0f";
ALTER TABLE IF EXISTS ONLY public.qc_record_status DROP CONSTRAINT IF EXISTS "PK_ec81ad443a7f1b1f3a5e8bec6df";
ALTER TABLE IF EXISTS ONLY public.production_lot DROP CONSTRAINT IF EXISTS "PK_ebd0bc3a7aecc97a0bca944323b";
ALTER TABLE IF EXISTS ONLY public.qc_project DROP CONSTRAINT IF EXISTS "PK_e2f41a933f113b4c194e5597a7a";
ALTER TABLE IF EXISTS ONLY public.counter DROP CONSTRAINT IF EXISTS "PK_df935c2bcc97378dee2f8bd7d14";
ALTER TABLE IF EXISTS ONLY public.picknpay_goods DROP CONSTRAINT IF EXISTS "PK_dc9446a989629445336d7727168";
ALTER TABLE IF EXISTS ONLY public.item DROP CONSTRAINT IF EXISTS "PK_d9ae8ca2e270e2f2236f3e4cb6b";
ALTER TABLE IF EXISTS ONLY public.user_action DROP CONSTRAINT IF EXISTS "PK_d339476c98e65be2d18cc8cd8bd";
ALTER TABLE IF EXISTS ONLY public.item_type DROP CONSTRAINT IF EXISTS "PK_d24043c80ae96b3f7a0fb49450c";
ALTER TABLE IF EXISTS ONLY public.repair DROP CONSTRAINT IF EXISTS "PK_cc577e6a2fcfec8067c76041db7";
ALTER TABLE IF EXISTS ONLY public.formula_project DROP CONSTRAINT IF EXISTS "PK_c15f26ec2e9001b20014ae61309";
ALTER TABLE IF EXISTS ONLY public.bank DROP CONSTRAINT IF EXISTS "PK_bbd11bd6bca7cbee11cdacaad6f";
ALTER TABLE IF EXISTS ONLY public.production_sub DROP CONSTRAINT IF EXISTS "PK_b6ca50aa59b33de82ae20693491";
ALTER TABLE IF EXISTS ONLY public.qc_item_project DROP CONSTRAINT IF EXISTS "PK_9224283994630abdcb20a36bead";
ALTER TABLE IF EXISTS ONLY public.qc_main DROP CONSTRAINT IF EXISTS "PK_815bcd1be9a9acee047d0cd0c07";
ALTER TABLE IF EXISTS ONLY public.qc_script DROP CONSTRAINT IF EXISTS "PK_7ec0b854c7c72dadcd96c50ce5e";
ALTER TABLE IF EXISTS ONLY public.qc_record DROP CONSTRAINT IF EXISTS "PK_7ea355fcdfd9bcd62f62a4df64a";
ALTER TABLE IF EXISTS ONLY public.item_model DROP CONSTRAINT IF EXISTS "PK_75355e4f8607ccf4da09323eec5";
ALTER TABLE IF EXISTS ONLY public.production_plan DROP CONSTRAINT IF EXISTS "PK_48bfef9f874331015df368dffe3";
ALTER TABLE IF EXISTS ONLY public.construct DROP CONSTRAINT IF EXISTS "PK_4427631d117646c275ab7d45811";
ALTER TABLE IF EXISTS ONLY public.order_number DROP CONSTRAINT IF EXISTS "PK_2f511a2197326499fbc75395a0a";
ALTER TABLE IF EXISTS ONLY public.formula_item DROP CONSTRAINT IF EXISTS "PK_0177182803e8e978d058631e9b2";
ALTER TABLE IF EXISTS public.item_type ALTER COLUMN "ID" DROP DEFAULT;
ALTER TABLE IF EXISTS public.item_model ALTER COLUMN "ID" DROP DEFAULT;
ALTER TABLE IF EXISTS public.counter ALTER COLUMN "ID" DROP DEFAULT;
DROP TABLE IF EXISTS public.users_producer;
DROP TABLE IF EXISTS public.user_action;
DROP TABLE IF EXISTS public.repair;
DROP TABLE IF EXISTS public.qc_type;
DROP TABLE IF EXISTS public.qc_script;
DROP TABLE IF EXISTS public.qc_record_status;
DROP TABLE IF EXISTS public.qc_record;
DROP TABLE IF EXISTS public.qc_project;
DROP TABLE IF EXISTS public.qc_main;
DROP TABLE IF EXISTS public.qc_item_project;
DROP TABLE IF EXISTS public.production_sub;
DROP TABLE IF EXISTS public.production_plan;
DROP TABLE IF EXISTS public.production_lot;
DROP TABLE IF EXISTS public.picknpay_goods;
DROP TABLE IF EXISTS public.order_number;
DROP SEQUENCE IF EXISTS public."item_type_ID_seq";
DROP TABLE IF EXISTS public.item_type;
DROP SEQUENCE IF EXISTS public."item_model_ID_seq";
DROP TABLE IF EXISTS public.item_model;
DROP TABLE IF EXISTS public.item;
DROP TABLE IF EXISTS public.formula_project;
DROP TABLE IF EXISTS public.formula_item;
DROP SEQUENCE IF EXISTS public."counter_ID_seq";
DROP TABLE IF EXISTS public.counter;
DROP TABLE IF EXISTS public.construct;
DROP TABLE IF EXISTS public.bank;
DROP EXTENSION IF EXISTS "uuid-ossp";
--
-- Name: uuid-ossp; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS "uuid-ossp" WITH SCHEMA public;


--
-- Name: EXTENSION "uuid-ossp"; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION "uuid-ossp" IS 'generate universally unique identifiers (UUIDs)';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: bank; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.bank (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    type bit(1) NOT NULL,
    value numeric NOT NULL,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: construct; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.construct (
    "ID" character varying(20) NOT NULL,
    "encryptIDValue" character varying(64) NOT NULL,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp without time zone DEFAULT now(),
    status character varying(20) DEFAULT 'waiting'::character varying NOT NULL,
    "itemID" uuid NOT NULL,
    "producedByID" uuid,
    "productionSubID" uuid NOT NULL
);


--
-- Name: counter; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.counter (
    "ID" integer NOT NULL,
    "itemCountPerDay" smallint NOT NULL
);


--
-- Name: counter_ID_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."counter_ID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: counter_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."counter_ID_seq" OWNED BY public.counter."ID";


--
-- Name: formula_item; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.formula_item (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    amount integer,
    "formulaProjectID" uuid NOT NULL,
    "itemID" uuid NOT NULL
);


--
-- Name: formula_project; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.formula_project (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    name character varying(50) NOT NULL,
    "costFormula" numeric NOT NULL,
    detail character varying(200),
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp without time zone DEFAULT now(),
    "toItemID" uuid NOT NULL
);


--
-- Name: item; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.item (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "isFavourite" boolean DEFAULT false NOT NULL,
    amount integer DEFAULT 0,
    "costPrice" numeric NOT NULL,
    "salePrice" integer NOT NULL,
    "insurancePeriod" smallint DEFAULT '12'::smallint NOT NULL,
    name character varying(50) NOT NULL,
    detail character varying(200) NOT NULL,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp without time zone DEFAULT now(),
    path2picture character varying(200),
    "itemTypeID" integer NOT NULL
);


--
-- Name: item_model; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.item_model (
    "ID" integer NOT NULL,
    "itemID" uuid NOT NULL
);


--
-- Name: item_model_ID_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."item_model_ID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: item_model_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."item_model_ID_seq" OWNED BY public.item_model."ID";


--
-- Name: item_type; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.item_type (
    "ID" integer NOT NULL,
    name character varying(50) NOT NULL
);


--
-- Name: item_type_ID_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public."item_type_ID_seq"
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: item_type_ID_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public."item_type_ID_seq" OWNED BY public.item_type."ID";


--
-- Name: order_number; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.order_number (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "costPerItem" numeric NOT NULL,
    amount integer NOT NULL,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp without time zone DEFAULT now(),
    status character varying(20) DEFAULT 'waiting'::character varying NOT NULL,
    "buyByID" uuid NOT NULL,
    "itemID" uuid NOT NULL
);


--
-- Name: picknpay_goods; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.picknpay_goods (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    amount integer NOT NULL,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp without time zone DEFAULT now(),
    status character varying(3) DEFAULT 'req'::character varying NOT NULL,
    "itemID" uuid NOT NULL,
    "borrowByID" uuid NOT NULL,
    "spendByID" uuid
);


--
-- Name: production_lot; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.production_lot (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    name character varying(50) NOT NULL,
    "productionPlanID" uuid NOT NULL
);


--
-- Name: production_plan; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.production_plan (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "planName" character varying(100) NOT NULL,
    "startDate" timestamp without time zone NOT NULL,
    "endDate" timestamp without time zone NOT NULL,
    detail character varying(200),
    status character varying(50) DEFAULT 'open'::character varying NOT NULL,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: production_sub; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.production_sub (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "amountRequire" integer NOT NULL,
    "amountCurrent" integer DEFAULT 0 NOT NULL,
    "productionLotID" uuid NOT NULL,
    "formulaProjectID" uuid NOT NULL
);


--
-- Name: qc_item_project; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qc_item_project (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "qcMainID" uuid NOT NULL,
    "qcProjectID" uuid NOT NULL
);


--
-- Name: qc_main; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qc_main (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "testName" character varying(100) NOT NULL,
    detail character varying(200),
    "qcTypeID" uuid NOT NULL
);


--
-- Name: qc_project; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qc_project (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "projectName" character varying(100) NOT NULL,
    detail character varying(200)
);


--
-- Name: qc_record; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qc_record (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "updatedAt" timestamp without time zone DEFAULT now(),
    "statusOverView" character varying(20) DEFAULT 'In progress'::character varying NOT NULL,
    "constructID" character varying(20) NOT NULL,
    "qcProjectID" uuid NOT NULL,
    "testByID" uuid NOT NULL
);


--
-- Name: qc_record_status; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qc_record_status (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    result character varying(200),
    status character varying(20) NOT NULL,
    detail character varying(200) NOT NULL,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "qcRecordID" uuid NOT NULL,
    "qcMainID" uuid NOT NULL
);


--
-- Name: qc_script; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qc_script (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    script json NOT NULL,
    "qcMainID" uuid NOT NULL
);


--
-- Name: qc_type; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qc_type (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    name character varying(20) NOT NULL
);


--
-- Name: repair; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.repair (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    "repairByID" uuid NOT NULL,
    "constructID" character varying(20) NOT NULL
);


--
-- Name: user_action; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_action (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL,
    detail character varying(20) NOT NULL,
    ip inet NOT NULL,
    "usersProducerID" uuid NOT NULL
);


--
-- Name: users_producer; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users_producer (
    "ID" uuid DEFAULT public.uuid_generate_v4() NOT NULL,
    username character varying(50) NOT NULL,
    password character varying(200) NOT NULL,
    name character varying(30) NOT NULL,
    surname character varying(30) NOT NULL,
    role character varying(10) DEFAULT '---w------'::character varying NOT NULL,
    email character varying(50) NOT NULL,
    gender character varying(20),
    path2picture character varying(200),
    phone character varying(10),
    address character varying(200),
    approve boolean DEFAULT false NOT NULL,
    birthday timestamp without time zone DEFAULT '2026-12-18 14:39:58'::timestamp without time zone NOT NULL,
    "dateEmployment" timestamp without time zone DEFAULT '2026-12-18 14:39:58'::timestamp without time zone NOT NULL,
    "createdAt" timestamp without time zone DEFAULT now() NOT NULL
);


--
-- Name: counter ID; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.counter ALTER COLUMN "ID" SET DEFAULT nextval('public."counter_ID_seq"'::regclass);


--
-- Name: item_model ID; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.item_model ALTER COLUMN "ID" SET DEFAULT nextval('public."item_model_ID_seq"'::regclass);


--
-- Name: item_type ID; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.item_type ALTER COLUMN "ID" SET DEFAULT nextval('public."item_type_ID_seq"'::regclass);


--
-- Data for Name: bank; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: construct; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.construct ("ID", "encryptIDValue", "createdAt", "updatedAt", status, "itemID", "producedByID", "productionSubID") VALUES ('CB95-0001', 'U2FsdGVkX19XOmHwZeebTXKHU4wNwgBReMUNLoH7lEg=', '2026-10-21 10:15:37.607537', '2026-10-21 10:15:37.607537', 'waiting', '0f5330ba-9d40-49a1-87a2-7177022d9bbf', NULL, '7bd10802-f8dd-4f85-8e97-bba4317d9b9f');
INSERT INTO public.construct ("ID", "encryptIDValue", "createdAt", "updatedAt", status, "itemID", "producedByID", "productionSubID") VALUES ('CB95-0002', 'U2FsdGVkX1/z1+QPgwL54+IlQs8gBW00mvHzHc5LAUs=', '2026-10-21 10:15:37.607537', '2026-10-21 10:15:37.607537', 'waiting', '0f5330ba-9d40-49a1-87a2-7177022d9bbf', NULL, '7bd10802-f8dd-4f85-8e97-bba4317d9b9f');
INSERT INTO public.construct ("ID", "encryptIDValue", "createdAt", "updatedAt", status, "itemID", "producedByID", "productionSubID") VALUES ('CB95-0003', 'U2FsdGVkX1965Ua78bOumceh1UuV5hK6+jo+N6tjpRs=', '2026-10-21 10:15:37.607537', '2026-10-21 10:15:37.607537', 'waiting', '0f5330ba-9d40-49a1-87a2-7177022d9bbf', NULL, '7bd10802-f8dd-4f85-8e97-bba4317d9b9f');
INSERT INTO public.construct ("ID", "encryptIDValue", "createdAt", "updatedAt", status, "itemID", "producedByID", "productionSubID") VALUES ('CB95-0004', 'U2FsdGVkX187AcqShjZlVj07issJVhxertHL9KUOyek=', '2026-10-21 10:15:37.607537', '2026-10-21 10:15:37.607537', 'waiting', '0f5330ba-9d40-49a1-87a2-7177022d9bbf', NULL, '7bd10802-f8dd-4f85-8e97-bba4317d9b9f');
INSERT INTO public.construct ("ID", "encryptIDValue", "createdAt", "updatedAt", status, "itemID", "producedByID", "productionSubID") VALUES ('CB95-0005', 'U2FsdGVkX18Iv2sMEyfJA+/lvY2XTBrJ9+ouIwVGxLo=', '2026-10-21 10:15:37.607537', '2026-10-21 10:15:37.607537', 'waiting', '0f5330ba-9d40-49a1-87a2-7177022d9bbf', NULL, '7bd10802-f8dd-4f85-8e97-bba4317d9b9f');
INSERT INTO public.construct ("ID", "encryptIDValue", "createdAt", "updatedAt", status, "itemID", "producedByID", "productionSubID") VALUES ('SN202610210001000101', 'U2FsdGVkX1+ZZidZovgNv6klkFsC0koHW8Ccd+4VhZXSMQ4sdolLja2qfgl7cICA', '2026-10-21 10:15:37.607537', '2026-10-21 10:15:37.607537', 'waiting', '0f5330ba-9d40-49a1-87a2-7177022d9bbf', NULL, '7bd10802-f8dd-4f85-8e97-bba4317d9b9f');
INSERT INTO public.construct ("ID", "encryptIDValue", "createdAt", "updatedAt", status, "itemID", "producedByID", "productionSubID") VALUES ('SN202610210001000201', 'U2FsdGVkX18OuU3S71RPnz3zx0PDGtIFnhOcS1B2Xr/YzYU+1gOJ//JA+5L75Vet', '2026-10-21 10:15:37.607537', '2026-10-21 10:15:37.607537', 'waiting', '0f5330ba-9d40-49a1-87a2-7177022d9bbf', NULL, '7bd10802-f8dd-4f85-8e97-bba4317d9b9f');
INSERT INTO public.construct ("ID", "encryptIDValue", "createdAt", "updatedAt", status, "itemID", "producedByID", "productionSubID") VALUES ('SN202610210001000301', 'U2FsdGVkX19HWg44KzYE6sahGUqUURDtQ3dVrAQJzTHcCP6veVTaUI1UAAytO3yT', '2026-10-21 10:15:37.607537', '2026-10-21 10:15:37.607537', 'waiting', '0f5330ba-9d40-49a1-87a2-7177022d9bbf', NULL, '7bd10802-f8dd-4f85-8e97-bba4317d9b9f');
INSERT INTO public.construct ("ID", "encryptIDValue", "createdAt", "updatedAt", status, "itemID", "producedByID", "productionSubID") VALUES ('SN202610210001000401', 'U2FsdGVkX1830pEJw8QKseeorDxvgL4fUb07i6Cj+caX2Ae1ClVyUcKAjO1767sy', '2026-10-21 10:15:37.607537', '2026-10-21 10:15:37.607537', 'waiting', '0f5330ba-9d40-49a1-87a2-7177022d9bbf', NULL, '7bd10802-f8dd-4f85-8e97-bba4317d9b9f');
INSERT INTO public.construct ("ID", "encryptIDValue", "createdAt", "updatedAt", status, "itemID", "producedByID", "productionSubID") VALUES ('SN202610210001000501', 'U2FsdGVkX1+8UoDXq9FWrjKrrQmsc/Ge8iLFj97lSbxcgoBh+xOp4oWMpz+DvS1t', '2026-10-21 10:15:37.607537', '2026-10-21 10:15:37.607537', 'waiting', '0f5330ba-9d40-49a1-87a2-7177022d9bbf', NULL, '7bd10802-f8dd-4f85-8e97-bba4317d9b9f');


--
-- Data for Name: counter; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.counter ("ID", "itemCountPerDay") VALUES (1, 0);


--
-- Data for Name: formula_item; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.formula_item ("ID", amount, "formulaProjectID", "itemID") VALUES ('b7c0f894-9243-4d66-b2b0-e2909540e527', 1, '0bd02286-64ac-4bdb-abbd-3d3ae62143bf', 'b288ce4d-cc22-4adc-b95f-357cfa4735a4');


--
-- Data for Name: formula_project; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.formula_project ("ID", name, "costFormula", detail, "createdAt", "updatedAt", "toItemID") VALUES ('0bd02286-64ac-4bdb-abbd-3d3ae62143bf', 'สูตรการผลิต CB95', 250, 'สูตรการประกอบเตารีด CB95', '2026-10-21 10:15:37.607537', '2026-10-21 10:15:37.607537', '0f5330ba-9d40-49a1-87a2-7177022d9bbf');


--
-- Data for Name: item; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.item ("ID", "isFavourite", amount, "costPrice", "salePrice", "insurancePeriod", name, detail, "createdAt", "updatedAt", path2picture, "itemTypeID") VALUES ('0f5330ba-9d40-49a1-87a2-7177022d9bbf', true, 100, 250, 590, 12, 'เตารีด CB95', 'เตารีดไอน้ำ CB95 สำหรับทดสอบ QC', '2026-10-21 10:15:37.607537', '2026-10-21 10:15:37.607537', NULL, 1);
INSERT INTO public.item ("ID", "isFavourite", amount, "costPrice", "salePrice", "insurancePeriod", name, detail, "createdAt", "updatedAt", path2picture, "itemTypeID") VALUES ('b288ce4d-cc22-4adc-b95f-357cfa4735a4', false, 500, 80, 0, 0, 'แผ่นความร้อน CB95', 'วัตถุดิบแผ่นความร้อน', '2026-10-21 10:15:37.607537', '2026-10-21 10:15:37.607537', NULL, 2);


--
-- Data for Name: item_model; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.item_model ("ID", "itemID") VALUES (1, '0f5330ba-9d40-49a1-87a2-7177022d9bbf');


--
-- Data for Name: item_type; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.item_type ("ID", name) VALUES (1, 'สินค้า');
INSERT INTO public.item_type ("ID", name) VALUES (2, 'วัตถุดิบ');


--
-- Data for Name: order_number; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: picknpay_goods; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: production_lot; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.production_lot ("ID", name, "productionPlanID") VALUES ('528814fb-0eec-4173-9fd8-6cb0c77764da', 'ล็อตการผลิต 01', 'a3220ccf-b258-4366-8c53-7696ba63ba83');


--
-- Data for Name: production_plan; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.production_plan ("ID", "planName", "startDate", "endDate", detail, status, "createdAt") VALUES ('a3220ccf-b258-4366-8c53-7696ba63ba83', 'แผนผลิต 2026/1', '2026-01-01 00:00:00', '2026-12-31 23:59:59', 'แผนการผลิตเตารีดจำลองสำหรับทดสอบ QC', 'in progress', '2026-10-21 10:15:37.607537');


--
-- Data for Name: production_sub; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.production_sub ("ID", "amountRequire", "amountCurrent", "productionLotID", "formulaProjectID") VALUES ('7bd10802-f8dd-4f85-8e97-bba4317d9b9f', 50, 50, '528814fb-0eec-4173-9fd8-6cb0c77764da', '0bd02286-64ac-4bdb-abbd-3d3ae62143bf');


--
-- Data for Name: qc_item_project; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.qc_item_project ("ID", "qcMainID", "qcProjectID") VALUES ('4ed137cd-0dc2-44d4-aab0-5b6b677a5736', 'd1306d4d-1946-4619-bdb1-1f2dd6750aa6', '5002f8fe-81fb-4353-9172-0bb4311869cd');


--
-- Data for Name: qc_main; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.qc_main ("ID", "testName", detail, "qcTypeID") VALUES ('15202630-715f-426a-b32a-07eb28f7d8ab', 'การทดสอบอุณหภูมิเตารีด_(Thermostat)', 'ตรวจสอบอุณหภูมิเตารีดตามค่ามาตรฐาน', 'b86017a0-f5ca-48cf-965b-d5aebfe37399');
INSERT INTO public.qc_main ("ID", "testName", detail, "qcTypeID") VALUES ('e2167ae2-0896-4043-83a8-47cc3dcf75c1', 'EBOND_50', 'ทดสอบสายดิน Earth Bond', '4373ff6e-4d9d-40ce-8409-caaeabb44bf8');
INSERT INTO public.qc_main ("ID", "testName", detail, "qcTypeID") VALUES ('d336c4ac-d3e3-4319-b29c-f187af072535', 'DCIR', 'ทดสอบความต้านทานฉนวน DCIR', '4373ff6e-4d9d-40ce-8409-caaeabb44bf8');
INSERT INTO public.qc_main ("ID", "testName", detail, "qcTypeID") VALUES ('1308dc6b-0f52-486f-8260-7c1873e80cdb', 'HIPOT_50', 'ทดสอบความเป็นฉนวนทางไฟฟ้า HIPOT', '4373ff6e-4d9d-40ce-8409-caaeabb44bf8');
INSERT INTO public.qc_main ("ID", "testName", detail, "qcTypeID") VALUES ('d1306d4d-1946-4619-bdb1-1f2dd6750aa6', 'cb95', '', 'b86017a0-f5ca-48cf-965b-d5aebfe37399');


--
-- Data for Name: qc_project; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.qc_project ("ID", "projectName", detail) VALUES ('0b415346-d9e8-4c02-80d4-27d7e77e6d9f', 'เตารีด Class 1 (3 ขา)', 'ชุดการทดสอบสำหรับเตารีด 3 ขา พร้อมวัดอุณหภูมิ');
INSERT INTO public.qc_project ("ID", "projectName", detail) VALUES ('3c5b0c18-cf3a-4749-a161-f44093b0b576', 'เตารีด Class 2 (2 ขา)', 'ชุดการทดสอบสำหรับเตารีด 2 ขา');
INSERT INTO public.qc_project ("ID", "projectName", detail) VALUES ('76fd5774-6639-4c44-81a1-7336437da299', 'เตารีด Class 1 (3 ขา)', 'ชุดการทดสอบสำหรับเตารีด 3 ขา พร้อมวัดอุณหภูมิ');
INSERT INTO public.qc_project ("ID", "projectName", detail) VALUES ('d5d9e384-b363-4e54-b7ba-5c615b7c99fb', 'เตารีด Class 2 (2 ขา)', 'ชุดการทดสอบสำหรับเตารีด 2 ขา');
INSERT INTO public.qc_project ("ID", "projectName", detail) VALUES ('5002f8fe-81fb-4353-9172-0bb4311869cd', 'wow888', '');


--
-- Data for Name: qc_record; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.qc_record ("ID", "createdAt", "updatedAt", "statusOverView", "constructID", "qcProjectID", "testByID") VALUES ('7082ca3c-25e1-493c-af40-5a1f000966d7', '2026-10-21 10:16:04.96797', '2026-10-21 10:16:20.060579', 'Failed', 'CB95-0001', '5002f8fe-81fb-4353-9172-0bb4311869cd', 'c3d9ee4a-88cb-4476-9812-b925c859cc87');
INSERT INTO public.qc_record ("ID", "createdAt", "updatedAt", "statusOverView", "constructID", "qcProjectID", "testByID") VALUES ('72bcfed0-715e-4b2a-bc1e-ab2157263ddd', '2026-10-21 10:19:34.927652', '2026-10-21 10:19:34.974286', 'Failed', 'SN202610210001000101', '5002f8fe-81fb-4353-9172-0bb4311869cd', 'c3d9ee4a-88cb-4476-9812-b925c859cc87');
INSERT INTO public.qc_record ("ID", "createdAt", "updatedAt", "statusOverView", "constructID", "qcProjectID", "testByID") VALUES ('c10e5eda-3fde-4b19-9c37-1d4613a45bf6', '2026-10-21 10:28:12.185991', '2026-10-21 10:28:12.217289', 'Failed', 'SN202610210001000201', '5002f8fe-81fb-4353-9172-0bb4311869cd', 'c3d9ee4a-88cb-4476-9812-b925c859cc87');


--
-- Data for Name: qc_record_status; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.qc_record_status ("ID", result, status, detail, "createdAt", "qcRecordID", "qcMainID") VALUES ('9382149e-42c0-4202-b1ce-d11df71938f0', 'Failed', 'Failed', '031', '2026-10-21 10:16:20.03439', '7082ca3c-25e1-493c-af40-5a1f000966d7', 'd1306d4d-1946-4619-bdb1-1f2dd6750aa6');
INSERT INTO public.qc_record_status ("ID", result, status, detail, "createdAt", "qcRecordID", "qcMainID") VALUES ('5baa241b-bcc1-4530-9037-d3b37719b273', 'Failed', 'Failed', '115.60,156.42,104.16,181.79,23.53,24.29,23.75,25.59,139.49,48,0.00,Failed,021', '2026-10-21 10:19:34.951317', '72bcfed0-715e-4b2a-bc1e-ab2157263ddd', 'd1306d4d-1946-4619-bdb1-1f2dd6750aa6');
INSERT INTO public.qc_record_status ("ID", result, status, detail, "createdAt", "qcRecordID", "qcMainID") VALUES ('0f4f8e63-b376-4da8-ba1f-31a696549e25', 'Failed', 'Failed', '69.58,156.42,104.16,119.21,24.27,24.29,23.75,27.57,112.34,0,3.80,Failed,020', '2026-10-21 10:28:12.209053', 'c10e5eda-3fde-4b19-9c37-1d4613a45bf6', 'd1306d4d-1946-4619-bdb1-1f2dd6750aa6');


--
-- Data for Name: qc_script; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.qc_script ("ID", script, "qcMainID") VALUES ('b5b82fea-a356-4166-8b49-162c4a321e59', '{"TemperatureMin":80,"TemperatureMax":150,"CurrentMax":5,"StartMoment":15,"EndMoment":60,"m1":3,"c1":-107.215175,"m2":1.303553,"c2":150,"k1":0.025162,"x01":54.910754,"m3":3,"c3":-147.789114,"m4":0.789323,"c4":149.999916,"k2":0.036467,"x02":30}', 'd1306d4d-1946-4619-bdb1-1f2dd6750aa6');


--
-- Data for Name: qc_type; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.qc_type ("ID", name) VALUES ('4373ff6e-4d9d-40ce-8409-caaeabb44bf8', 'seaward');
INSERT INTO public.qc_type ("ID", name) VALUES ('b86017a0-f5ca-48cf-965b-d5aebfe37399', 'thermostat');


--
-- Data for Name: repair; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: user_action; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('0b22d1e4-748d-40c5-b5ed-dcfbae3b17f9', '2026-10-06 08:21:22.832746', 'login', '::1', '113359bb-3567-40bc-96b6-3bbaaf990510');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('77b590da-91e9-45ba-b746-0cee0ef26781', '2026-10-06 08:27:11.944617', 'login', '::1', '113359bb-3567-40bc-96b6-3bbaaf990510');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('8b117bb2-8e99-4069-893e-aaddd77a473e', '2026-10-06 08:32:38.108883', 'logout', '::1', '113359bb-3567-40bc-96b6-3bbaaf990510');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('caf89f21-f281-4333-8327-6143a544eb47', '2026-10-06 08:33:08.861527', 'login', '::1', '113359bb-3567-40bc-96b6-3bbaaf990510');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('2cfa14a0-94f0-4ab9-bf5c-367af16b522d', '2026-10-16 11:08:03.96198', 'login', '::1', '113359bb-3567-40bc-96b6-3bbaaf990510');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('b559de2c-fd9c-4de9-895d-13b6680ce614', '2026-10-16 11:08:21.620609', 'login', '::1', 'c3d9ee4a-88cb-4476-9812-b925c859cc87');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('a453f882-1ad2-4d16-848e-21ba9486d432', '2026-10-16 11:16:56.333474', 'login', '::1', '113359bb-3567-40bc-96b6-3bbaaf990510');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('8235dcd8-881e-4086-9487-a77b9b1c1a21', '2026-10-20 05:53:52.815165', 'login', '::1', 'c3d9ee4a-88cb-4476-9812-b925c859cc87');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('bc14e432-8872-4368-930d-38a91f269e28', '2026-10-20 05:58:17.078983', 'logout', '::1', '113359bb-3567-40bc-96b6-3bbaaf990510');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('78efaeb3-0053-42a6-a428-49c236fcbf73', '2026-10-20 05:58:28.339301', 'login', '::1', 'c3d9ee4a-88cb-4476-9812-b925c859cc87');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('9f7f8cc7-5035-43d8-bd59-b5a7052e38d5', '2026-10-20 05:58:41.928441', 'login', '::1', 'c3d9ee4a-88cb-4476-9812-b925c859cc87');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('079b6bc8-fd27-4c6e-af4f-e3b337bc028c', '2026-10-20 05:58:41.963286', 'logout', '::1', 'c3d9ee4a-88cb-4476-9812-b925c859cc87');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('656cd143-d3f4-4103-9b96-ef55ff6b4572', '2026-10-20 06:21:25.000972', 'login', '::1', 'c3d9ee4a-88cb-4476-9812-b925c859cc87');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('a0770631-8156-44bb-baa4-19097d2b04d2', '2026-10-20 06:24:11.870698', 'login', '::1', 'c3d9ee4a-88cb-4476-9812-b925c859cc87');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('09bcba6a-49e0-49d6-8cb1-081e52c8b79c', '2026-10-20 06:25:55.34675', 'logout', '::1', 'c3d9ee4a-88cb-4476-9812-b925c859cc87');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('832a4e10-741c-4c9c-a406-26343ca43e1c', '2026-10-21 06:33:30.119675', 'login', '::1', 'c3d9ee4a-88cb-4476-9812-b925c859cc87');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('f7d45807-227b-4dc6-808a-80ea3a419bf9', '2026-12-08 15:07:45.463523', 'login', '::1', 'c3d9ee4a-88cb-4476-9812-b925c859cc87');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('bc4d8a57-27e6-47ac-8a48-2eedc8cbd97e', '2026-12-08 15:11:56.934498', 'login', '::1', 'c3d9ee4a-88cb-4476-9812-b925c859cc87');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('9725b21c-2c3a-4b71-92d9-c2653e1c3894', '2026-12-08 15:11:56.93508', 'login', '::1', '113359bb-3567-40bc-96b6-3bbaaf990510');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('ecf4ed8d-347e-40dc-a505-a00384ff3fa6', '2026-12-08 15:12:56.756277', 'logout', '::1', 'c3d9ee4a-88cb-4476-9812-b925c859cc87');
INSERT INTO public.user_action ("ID", "createdAt", detail, ip, "usersProducerID") VALUES ('baed7d5a-9848-4d1e-b2d1-46bad9b043c7', '2026-12-08 15:13:03.971341', 'login', '::1', '113359bb-3567-40bc-96b6-3bbaaf990510');


--
-- Data for Name: users_producer; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.users_producer ("ID", username, password, name, surname, role, email, gender, path2picture, phone, address, approve, birthday, "dateEmployment", "createdAt") VALUES ('113359bb-3567-40bc-96b6-3bbaaf990510', 'admin', 'a3785c73e7e43d5fbf6a7f5da4144d4232c7f15b6d18509c509f31dbd1b76e8eced6285cb29fa7e31250e5fdde86850b0726556f280b62b4d4b3efa4f57ccaeb1500312160f8ae545d525a3897160cfa70b672b49ebad23aacf4c502c71016a8147b4c0c', 'Admin', 'TJSupply', 'mstwaf----', 'admin@tjsupply.com', NULL, NULL, NULL, NULL, true, '2026-10-06 15:03:45', '2026-10-06 15:03:45', '2026-10-06 08:21:15.542317');
INSERT INTO public.users_producer ("ID", username, password, name, surname, role, email, gender, path2picture, phone, address, approve, birthday, "dateEmployment", "createdAt") VALUES ('c3d9ee4a-88cb-4476-9812-b925c859cc87', 'tester', 'a3785c73e7e43d5fbf6a7f5da4144d4232c7f15b6d18509c509f31dbd1b76e8eced6285cb29fa7e31250e5fdde86850b0726556f280b62b4d4b3efa4f57ccaeb1500312160f8ae545d525a3897160cfa70b672b49ebad23aacf4c502c71016a8147b4c0c', 'Tester', 'TJSupply', 'mstwaf----', 'tester@tjsupply.com', NULL, NULL, NULL, NULL, true, '2026-10-06 15:03:45', '2026-10-06 15:03:45', '2026-10-06 08:21:38.766717');


--
-- Name: counter_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."counter_ID_seq"', 1, true);


--
-- Name: item_model_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."item_model_ID_seq"', 1, false);


--
-- Name: item_type_ID_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public."item_type_ID_seq"', 2, true);


--
-- Name: formula_item PK_0177182803e8e978d058631e9b2; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.formula_item
    ADD CONSTRAINT "PK_0177182803e8e978d058631e9b2" PRIMARY KEY ("ID");


--
-- Name: order_number PK_2f511a2197326499fbc75395a0a; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_number
    ADD CONSTRAINT "PK_2f511a2197326499fbc75395a0a" PRIMARY KEY ("ID");


--
-- Name: construct PK_4427631d117646c275ab7d45811; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.construct
    ADD CONSTRAINT "PK_4427631d117646c275ab7d45811" PRIMARY KEY ("ID");


--
-- Name: production_plan PK_48bfef9f874331015df368dffe3; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.production_plan
    ADD CONSTRAINT "PK_48bfef9f874331015df368dffe3" PRIMARY KEY ("ID");


--
-- Name: item_model PK_75355e4f8607ccf4da09323eec5; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.item_model
    ADD CONSTRAINT "PK_75355e4f8607ccf4da09323eec5" PRIMARY KEY ("ID");


--
-- Name: qc_record PK_7ea355fcdfd9bcd62f62a4df64a; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_record
    ADD CONSTRAINT "PK_7ea355fcdfd9bcd62f62a4df64a" PRIMARY KEY ("ID");


--
-- Name: qc_script PK_7ec0b854c7c72dadcd96c50ce5e; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_script
    ADD CONSTRAINT "PK_7ec0b854c7c72dadcd96c50ce5e" PRIMARY KEY ("ID");


--
-- Name: qc_main PK_815bcd1be9a9acee047d0cd0c07; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_main
    ADD CONSTRAINT "PK_815bcd1be9a9acee047d0cd0c07" PRIMARY KEY ("ID");


--
-- Name: qc_item_project PK_9224283994630abdcb20a36bead; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_item_project
    ADD CONSTRAINT "PK_9224283994630abdcb20a36bead" PRIMARY KEY ("ID");


--
-- Name: production_sub PK_b6ca50aa59b33de82ae20693491; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.production_sub
    ADD CONSTRAINT "PK_b6ca50aa59b33de82ae20693491" PRIMARY KEY ("ID");


--
-- Name: bank PK_bbd11bd6bca7cbee11cdacaad6f; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bank
    ADD CONSTRAINT "PK_bbd11bd6bca7cbee11cdacaad6f" PRIMARY KEY ("ID");


--
-- Name: formula_project PK_c15f26ec2e9001b20014ae61309; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.formula_project
    ADD CONSTRAINT "PK_c15f26ec2e9001b20014ae61309" PRIMARY KEY ("ID");


--
-- Name: repair PK_cc577e6a2fcfec8067c76041db7; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.repair
    ADD CONSTRAINT "PK_cc577e6a2fcfec8067c76041db7" PRIMARY KEY ("ID");


--
-- Name: item_type PK_d24043c80ae96b3f7a0fb49450c; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.item_type
    ADD CONSTRAINT "PK_d24043c80ae96b3f7a0fb49450c" PRIMARY KEY ("ID");


--
-- Name: user_action PK_d339476c98e65be2d18cc8cd8bd; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_action
    ADD CONSTRAINT "PK_d339476c98e65be2d18cc8cd8bd" PRIMARY KEY ("ID");


--
-- Name: item PK_d9ae8ca2e270e2f2236f3e4cb6b; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.item
    ADD CONSTRAINT "PK_d9ae8ca2e270e2f2236f3e4cb6b" PRIMARY KEY ("ID");


--
-- Name: picknpay_goods PK_dc9446a989629445336d7727168; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.picknpay_goods
    ADD CONSTRAINT "PK_dc9446a989629445336d7727168" PRIMARY KEY ("ID");


--
-- Name: counter PK_df935c2bcc97378dee2f8bd7d14; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.counter
    ADD CONSTRAINT "PK_df935c2bcc97378dee2f8bd7d14" PRIMARY KEY ("ID");


--
-- Name: qc_project PK_e2f41a933f113b4c194e5597a7a; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_project
    ADD CONSTRAINT "PK_e2f41a933f113b4c194e5597a7a" PRIMARY KEY ("ID");


--
-- Name: production_lot PK_ebd0bc3a7aecc97a0bca944323b; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.production_lot
    ADD CONSTRAINT "PK_ebd0bc3a7aecc97a0bca944323b" PRIMARY KEY ("ID");


--
-- Name: qc_record_status PK_ec81ad443a7f1b1f3a5e8bec6df; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_record_status
    ADD CONSTRAINT "PK_ec81ad443a7f1b1f3a5e8bec6df" PRIMARY KEY ("ID");


--
-- Name: qc_type PK_fb2d2404710d59e95ce6c9c3c0f; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_type
    ADD CONSTRAINT "PK_fb2d2404710d59e95ce6c9c3c0f" PRIMARY KEY ("ID");


--
-- Name: users_producer PK_fb58f5723854bda28f736b7913b; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users_producer
    ADD CONSTRAINT "PK_fb58f5723854bda28f736b7913b" PRIMARY KEY ("ID");


--
-- Name: item_model REL_120d019f7970d67107e7792cbb; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.item_model
    ADD CONSTRAINT "REL_120d019f7970d67107e7792cbb" UNIQUE ("itemID");


--
-- Name: qc_script REL_fa8f4c4718b7913ce34d42efee; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_script
    ADD CONSTRAINT "REL_fa8f4c4718b7913ce34d42efee" UNIQUE ("qcMainID");


--
-- Name: item_type UQ_35f9c99ae0d085f062a1da15961; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.item_type
    ADD CONSTRAINT "UQ_35f9c99ae0d085f062a1da15961" UNIQUE (name);


--
-- Name: qc_type UQ_4e5adeb835d04a66f8c18b24560; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_type
    ADD CONSTRAINT "UQ_4e5adeb835d04a66f8c18b24560" UNIQUE (name);


--
-- Name: qc_main UQ_63f6ec4ebb519e21dfe7c906e62; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_main
    ADD CONSTRAINT "UQ_63f6ec4ebb519e21dfe7c906e62" UNIQUE ("testName");


--
-- Name: users_producer UQ_690e8c3fc69fdc53a1a92aa72c4; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users_producer
    ADD CONSTRAINT "UQ_690e8c3fc69fdc53a1a92aa72c4" UNIQUE (email);


--
-- Name: users_producer UQ_b50542107a274bba324f176ad7b; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users_producer
    ADD CONSTRAINT "UQ_b50542107a274bba324f176ad7b" UNIQUE (username);


--
-- Name: item UQ_c6ae12601fed4e2ee5019544ddf; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.item
    ADD CONSTRAINT "UQ_c6ae12601fed4e2ee5019544ddf" UNIQUE (name);


--
-- Name: qc_main FK_091ad42ebcd276e0f6880c96a06; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_main
    ADD CONSTRAINT "FK_091ad42ebcd276e0f6880c96a06" FOREIGN KEY ("qcTypeID") REFERENCES public.qc_type("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: construct FK_1189fe79605e56ade875e5ad28f; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.construct
    ADD CONSTRAINT "FK_1189fe79605e56ade875e5ad28f" FOREIGN KEY ("producedByID") REFERENCES public.users_producer("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: item_model FK_120d019f7970d67107e7792cbb9; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.item_model
    ADD CONSTRAINT "FK_120d019f7970d67107e7792cbb9" FOREIGN KEY ("itemID") REFERENCES public.item("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: order_number FK_1318c4515474a806eeb8e2cb8c7; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_number
    ADD CONSTRAINT "FK_1318c4515474a806eeb8e2cb8c7" FOREIGN KEY ("buyByID") REFERENCES public.users_producer("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: qc_record FK_185e3fd8d265b6a412b5b2a381b; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_record
    ADD CONSTRAINT "FK_185e3fd8d265b6a412b5b2a381b" FOREIGN KEY ("testByID") REFERENCES public.users_producer("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: item FK_1e67f3d070fd236fe177ec0cbcc; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.item
    ADD CONSTRAINT "FK_1e67f3d070fd236fe177ec0cbcc" FOREIGN KEY ("itemTypeID") REFERENCES public.item_type("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: order_number FK_21f174959561c8ed561aea72456; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.order_number
    ADD CONSTRAINT "FK_21f174959561c8ed561aea72456" FOREIGN KEY ("itemID") REFERENCES public.item("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: qc_record FK_26a59eb8071dd340f2820531081; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_record
    ADD CONSTRAINT "FK_26a59eb8071dd340f2820531081" FOREIGN KEY ("constructID") REFERENCES public.construct("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: picknpay_goods FK_2b8cc92855d9e3e588b35b5c118; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.picknpay_goods
    ADD CONSTRAINT "FK_2b8cc92855d9e3e588b35b5c118" FOREIGN KEY ("itemID") REFERENCES public.item("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: qc_item_project FK_33320951d7f6dcc44d82f3543bf; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_item_project
    ADD CONSTRAINT "FK_33320951d7f6dcc44d82f3543bf" FOREIGN KEY ("qcMainID") REFERENCES public.qc_main("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: user_action FK_351a5fe07fdf95682db5a5b8956; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_action
    ADD CONSTRAINT "FK_351a5fe07fdf95682db5a5b8956" FOREIGN KEY ("usersProducerID") REFERENCES public.users_producer("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: production_sub FK_4390ad79948e9680360ffe4b8a5; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.production_sub
    ADD CONSTRAINT "FK_4390ad79948e9680360ffe4b8a5" FOREIGN KEY ("formulaProjectID") REFERENCES public.formula_project("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: picknpay_goods FK_4f5828ce5df272f5f4104122fd1; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.picknpay_goods
    ADD CONSTRAINT "FK_4f5828ce5df272f5f4104122fd1" FOREIGN KEY ("spendByID") REFERENCES public.users_producer("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: formula_item FK_4f71dd34cd32c8c2f30829b0f16; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.formula_item
    ADD CONSTRAINT "FK_4f71dd34cd32c8c2f30829b0f16" FOREIGN KEY ("itemID") REFERENCES public.item("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: construct FK_519c41b7d886dea4fdd03048c8b; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.construct
    ADD CONSTRAINT "FK_519c41b7d886dea4fdd03048c8b" FOREIGN KEY ("itemID") REFERENCES public.item("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: qc_item_project FK_51a76e8f9eec97b6a35b45d3d1f; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_item_project
    ADD CONSTRAINT "FK_51a76e8f9eec97b6a35b45d3d1f" FOREIGN KEY ("qcProjectID") REFERENCES public.qc_project("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: production_lot FK_552fcf9c48bcab3e6f7bb953793; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.production_lot
    ADD CONSTRAINT "FK_552fcf9c48bcab3e6f7bb953793" FOREIGN KEY ("productionPlanID") REFERENCES public.production_plan("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: qc_record_status FK_74e233dbf48342f50024d3cf89b; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_record_status
    ADD CONSTRAINT "FK_74e233dbf48342f50024d3cf89b" FOREIGN KEY ("qcRecordID") REFERENCES public.qc_record("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: repair FK_88b4bd9d8efe8bb994754dff1a6; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.repair
    ADD CONSTRAINT "FK_88b4bd9d8efe8bb994754dff1a6" FOREIGN KEY ("repairByID") REFERENCES public.users_producer("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: formula_item FK_b3b6791d9b69f7662e26aa31b71; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.formula_item
    ADD CONSTRAINT "FK_b3b6791d9b69f7662e26aa31b71" FOREIGN KEY ("formulaProjectID") REFERENCES public.formula_project("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: construct FK_bd0307a81e42ab6afbacc83bd7b; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.construct
    ADD CONSTRAINT "FK_bd0307a81e42ab6afbacc83bd7b" FOREIGN KEY ("productionSubID") REFERENCES public.production_sub("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: formula_project FK_d0fac444550c5df1abac9bc206a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.formula_project
    ADD CONSTRAINT "FK_d0fac444550c5df1abac9bc206a" FOREIGN KEY ("toItemID") REFERENCES public.item("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: picknpay_goods FK_d633ae35d9f519a4e471d27b90f; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.picknpay_goods
    ADD CONSTRAINT "FK_d633ae35d9f519a4e471d27b90f" FOREIGN KEY ("borrowByID") REFERENCES public.users_producer("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: production_sub FK_d7a793075d60e7ae22df51e718d; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.production_sub
    ADD CONSTRAINT "FK_d7a793075d60e7ae22df51e718d" FOREIGN KEY ("productionLotID") REFERENCES public.production_lot("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: repair FK_d92e0a9037dc052b2fb77b2ac5a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.repair
    ADD CONSTRAINT "FK_d92e0a9037dc052b2fb77b2ac5a" FOREIGN KEY ("constructID") REFERENCES public.construct("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: qc_record FK_d9c1f7239c30d9ad8264b2d469b; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_record
    ADD CONSTRAINT "FK_d9c1f7239c30d9ad8264b2d469b" FOREIGN KEY ("qcProjectID") REFERENCES public.qc_project("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: qc_record_status FK_e7deee3e00aedbdd58ec810e947; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_record_status
    ADD CONSTRAINT "FK_e7deee3e00aedbdd58ec810e947" FOREIGN KEY ("qcMainID") REFERENCES public.qc_main("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- Name: qc_script FK_fa8f4c4718b7913ce34d42efee7; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qc_script
    ADD CONSTRAINT "FK_fa8f4c4718b7913ce34d42efee7" FOREIGN KEY ("qcMainID") REFERENCES public.qc_main("ID") ON UPDATE RESTRICT ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--
