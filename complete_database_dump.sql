pg_dump: last built-in OID is 16383
pg_dump: reading extensions
pg_dump: identifying extension members
pg_dump: reading schemas
pg_dump: reading user-defined tables
pg_dump: reading user-defined functions
pg_dump: reading user-defined types
pg_dump: reading procedural languages
pg_dump: reading user-defined aggregate functions
pg_dump: reading user-defined operators
pg_dump: reading user-defined access methods
pg_dump: reading user-defined operator classes
pg_dump: reading user-defined operator families
pg_dump: reading user-defined text search parsers
pg_dump: reading user-defined text search templates
pg_dump: reading user-defined text search dictionaries
pg_dump: reading user-defined text search configurations
pg_dump: reading user-defined foreign-data wrappers
pg_dump: reading user-defined foreign servers
pg_dump: reading default privileges
pg_dump: reading user-defined collations
pg_dump: reading user-defined conversions
pg_dump: reading type casts
pg_dump: reading transforms
pg_dump: reading table inheritance information
pg_dump: reading event triggers
pg_dump: finding extension tables
pg_dump: finding inheritance relationships
pg_dump: reading column info for interesting tables
pg_dump: finding table default expressions
pg_dump: finding table check constraints
pg_dump: flagging inherited columns in subtables
pg_dump: reading partitioning data
pg_dump: reading indexes
pg_dump: flagging indexes in partitioned tables
pg_dump: reading extended statistics
pg_dump: reading constraints
pg_dump: reading triggers
pg_dump: reading rewrite rules
pg_dump: reading policies
pg_dump: reading row-level security policies
pg_dump: reading publications
pg_dump: reading publication membership of tables
pg_dump: reading publication membership of schemas
pg_dump: reading subscriptions
pg_dump: reading large objects
pg_dump: reading dependency data
pg_dump: saving encoding = UTF8
pg_dump: saving standard_conforming_strings = on
pg_dump: saving search_path = 
pg_dump: saving database definition
pg_dump: dropping DATABASE neondb
pg_dump: creating DATABASE "neondb"
pg_dump: connecting to new database "neondb"
pg_dump: creating SCHEMA "public"
pg_dump: creating COMMENT "SCHEMA public"
pg_dump: creating TYPE "public.access_level"
pg_dump: creating TYPE "public.app_role"
pg_dump: creating TYPE "public.module_name"
pg_dump: creating TABLE "public.audit_log"
pg_dump: creating TABLE "public.budget_alert_rules"
pg_dump: creating TABLE "public.budget_categories"
--
-- PostgreSQL database dump
--

-- Dumped from database version 16.9 (63f4182)
-- Dumped by pg_dump version 16.9

-- Started on 2025-09-20 12:54:15 UTC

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

DROP DATABASE neondb;
--
-- TOC entry 4008 (class 1262 OID 16391)
-- Name: neondb; Type: DATABASE; Schema: -; Owner: neondb_owner
--

CREATE DATABASE neondb WITH TEMPLATE = template0 ENCODING = 'UTF8' LOCALE_PROVIDER = libc LOCALE = 'C.UTF-8';


ALTER DATABASE neondb OWNER TO neondb_owner;

\connect neondb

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

--
-- TOC entry 5 (class 2615 OID 40960)
-- Name: public; Type: SCHEMA; Schema: -; Owner: neondb_owner
--

-- *not* creating schema, since initdb creates it


ALTER SCHEMA public OWNER TO neondb_owner;

--
-- TOC entry 4010 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: neondb_owner
--

COMMENT ON SCHEMA public IS '';


--
-- TOC entry 886 (class 1247 OID 122881)
-- Name: access_level; Type: TYPE; Schema: public; Owner: neondb_owner
--

CREATE TYPE public.access_level AS ENUM (
    'read',
    'write'
);


ALTER TYPE public.access_level OWNER TO neondb_owner;

--
-- TOC entry 889 (class 1247 OID 122886)
-- Name: app_role; Type: TYPE; Schema: public; Owner: neondb_owner
--

CREATE TYPE public.app_role AS ENUM (
    'admin',
    'project_coordinator'
);


ALTER TYPE public.app_role OWNER TO neondb_owner;

--
-- TOC entry 892 (class 1247 OID 122892)
-- Name: module_name; Type: TYPE; Schema: public; Owner: neondb_owner
--

CREATE TYPE public.module_name AS ENUM (
    'overview',
    'tasks_milestones',
    'roadmap',
    'kanban',
    'stakeholders',
    'risk_register',
    'discussions',
    'task_backlog',
    'team_capacity',
    'retrospectives',
    'budget'
);


ALTER TYPE public.module_name OWNER TO neondb_owner;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 215 (class 1259 OID 122915)
-- Name: audit_log; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.audit_log (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    user_id uuid NOT NULL,
    module public.module_name NOT NULL,
    action text NOT NULL,
    entity_type text NOT NULL,
    entity_id uuid,
    old_values jsonb,
    new_values jsonb,
    description text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.audit_log OWNER TO neondb_owner;

--
-- TOC entry 216 (class 1259 OID 122922)
-- Name: budget_alert_rules; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.budget_alert_rules (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_budget_id uuid NOT NULL,
    condition_type text NOT NULL,
    threshold_value numeric(10,2),
    severity text DEFAULT 'medium'::text NOT NULL,
    message text NOT NULL,
    is_active boolean DEFAULT true,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.budget_alert_rules OWNER TO neondb_owner;

--
-- TOC entry 217 (class 1259 OID 122932)
-- Name: budget_categories; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.budget_categories (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_budget_id uuid NOT NULL,
    budget_type_code text NOT NULL,
    name text NOT NULL,
    budget_allocated numeric(15,2) DEFAULT 0 NOT NULL,
    budget_receivedpg_dump: creating TABLE "public.budget_comments"
pg_dump: creating TABLE "public.budget_receipts"
pg_dump: creating TABLE "public.budget_spending"
pg_dump: creating TABLE "public.budget_type_config"
pg_dump: creating TABLE "public.departments"
pg_dump: creating TABLE "public.discussion_action_items"
pg_dump: creating TABLE "public.discussion_change_log"
 numeric(15,2) DEFAULT 0 NOT NULL,
    amount_spent numeric(15,2) DEFAULT 0 NOT NULL,
    comments text,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.budget_categories OWNER TO neondb_owner;

--
-- TOC entry 218 (class 1259 OID 122943)
-- Name: budget_comments; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.budget_comments (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_budget_id uuid NOT NULL,
    author uuid NOT NULL,
    text text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.budget_comments OWNER TO neondb_owner;

--
-- TOC entry 219 (class 1259 OID 122950)
-- Name: budget_receipts; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.budget_receipts (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_budget_id uuid NOT NULL,
    date date NOT NULL,
    source text NOT NULL,
    amount numeric(15,2) NOT NULL,
    received_by uuid,
    notes text,
    is_restricted boolean DEFAULT false,
    restricted_to_category uuid,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.budget_receipts OWNER TO neondb_owner;

--
-- TOC entry 220 (class 1259 OID 122959)
-- Name: budget_spending; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.budget_spending (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    budget_category_id uuid NOT NULL,
    date date NOT NULL,
    vendor text,
    description text NOT NULL,
    invoice_id text,
    amount numeric(15,2) NOT NULL,
    payment_method text,
    approved_by uuid,
    status text DEFAULT 'pending'::text NOT NULL,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.budget_spending OWNER TO neondb_owner;

--
-- TOC entry 221 (class 1259 OID 122968)
-- Name: budget_type_config; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.budget_type_config (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    code text NOT NULL,
    label text NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    default_allocation_percent numeric(5,2) DEFAULT 0 NOT NULL,
    dropdown_display_order integer DEFAULT 0 NOT NULL,
    notes text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.budget_type_config OWNER TO neondb_owner;

--
-- TOC entry 222 (class 1259 OID 122979)
-- Name: departments; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.departments (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.departments OWNER TO neondb_owner;

--
-- TOC entry 223 (class 1259 OID 122987)
-- Name: discussion_action_items; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.discussion_action_items (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    discussion_id uuid NOT NULL,
    task_description text NOT NULL,
    owner_id uuid,
    target_date date,
    status text DEFAULT 'open'::text NOT NULL,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.discussion_action_items OWNER TO neondb_owner;

--
-- TOC entry 224 (class 1259 OID 122996)
-- Name: discussion_change_log; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.discussion_change_log (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    discussion_id uuid,
    action_item_id uuid,
    change_type text NOT NULL,
    field_name text,
    oldpg_dump: creating TABLE "public.iteration_weeks"
pg_dump: creating TABLE "public.iterations"
pg_dump: creating TABLE "public.jira_integrations"
pg_dump: creating TABLE "public.jira_sync_history"
pg_dump: creating TABLE "public.member_weekly_availability"
pg_dump: creating TABLE "public.migration_jobs"
_value text,
    new_value text,
    changed_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.discussion_change_log OWNER TO neondb_owner;

--
-- TOC entry 225 (class 1259 OID 123003)
-- Name: iteration_weeks; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.iteration_weeks (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    iteration_id uuid NOT NULL,
    week_index integer NOT NULL,
    week_start date NOT NULL,
    week_end date NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.iteration_weeks OWNER TO neondb_owner;

--
-- TOC entry 226 (class 1259 OID 123009)
-- Name: iterations; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.iterations (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    team_id uuid NOT NULL,
    name text NOT NULL,
    type text NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    weeks_count integer NOT NULL,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.iterations OWNER TO neondb_owner;

--
-- TOC entry 227 (class 1259 OID 123017)
-- Name: jira_integrations; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.jira_integrations (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    jira_base_url text NOT NULL,
    jira_email text NOT NULL,
    jira_api_token text NOT NULL,
    jira_project_key text NOT NULL,
    jira_project_id text,
    enabled boolean DEFAULT true,
    sync_enabled boolean DEFAULT true,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    auto_sync boolean DEFAULT false,
    field_mapping text,
    last_sync timestamp with time zone,
    created_by uuid NOT NULL
);


ALTER TABLE public.jira_integrations OWNER TO neondb_owner;

--
-- TOC entry 228 (class 1259 OID 123028)
-- Name: jira_sync_history; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.jira_sync_history (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    task_id uuid,
    jira_issue_key text,
    sync_direction text NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    sync_details jsonb,
    error_message text,
    created_at timestamp with time zone DEFAULT now(),
    operation text DEFAULT 'create'::text NOT NULL,
    sync_data text,
    performed_by uuid,
    CONSTRAINT jira_sync_history_sync_direction_check CHECK ((sync_direction = ANY (ARRAY['to_jira'::text, 'from_jira'::text, 'bidirectional'::text]))),
    CONSTRAINT jira_sync_history_sync_status_check CHECK ((status = ANY (ARRAY['pending'::text, 'success'::text, 'failed'::text])))
);


ALTER TABLE public.jira_sync_history OWNER TO neondb_owner;

--
-- TOC entry 229 (class 1259 OID 123039)
-- Name: member_weekly_availability; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.member_weekly_availability (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    iteration_week_id uuid NOT NULL,
    team_member_id uuid NOT NULL,
    leaves integer DEFAULT 0,
    availability_percent integer DEFAULT 100,
    effective_capacity numeric DEFAULT 0,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    calculated_days_present integer DEFAULT 5,
    calculated_days_total integer DEFAULT 5,
    notes text
);


ALTER TABLE public.member_weekly_availability OWNER TO neondb_owner;

--
-- TOC entry 259 (class 1259 OID 147456)
-- Name: migration_jobs; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.migration_jobs (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    filename text NOT NULL,
    file_size integer NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    backup_info jspg_dump: creating TABLE "public.milestones"
pg_dump: creating TABLE "public.module_access_audit"
pg_dump: creating TABLE "public.module_permissions"
pg_dump: creating TABLE "public.profiles"
pg_dump: creating TABLE "public.project_budgets"
pg_dump: creating TABLE "public.project_discussions"
pg_dump: creating TABLE "public.project_members"
onb,
    config jsonb,
    progress integer DEFAULT 0,
    error_message text,
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.migration_jobs OWNER TO neondb_owner;

--
-- TOC entry 230 (class 1259 OID 123052)
-- Name: milestones; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.milestones (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    name text NOT NULL,
    description text,
    due_date date NOT NULL,
    status text DEFAULT 'planning'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by uuid NOT NULL,
    department_id uuid
);


ALTER TABLE public.milestones OWNER TO neondb_owner;

--
-- TOC entry 231 (class 1259 OID 123061)
-- Name: module_access_audit; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.module_access_audit (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    project_id uuid NOT NULL,
    module public.module_name NOT NULL,
    access_type text NOT NULL,
    access_level public.access_level,
    granted_by uuid,
    "timestamp" timestamp with time zone DEFAULT now(),
    metadata jsonb DEFAULT '{}'::jsonb
);


ALTER TABLE public.module_access_audit OWNER TO neondb_owner;

--
-- TOC entry 232 (class 1259 OID 123069)
-- Name: module_permissions; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.module_permissions (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    user_id uuid NOT NULL,
    module public.module_name NOT NULL,
    access_level public.access_level DEFAULT 'read'::public.access_level NOT NULL,
    granted_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.module_permissions OWNER TO neondb_owner;

--
-- TOC entry 233 (class 1259 OID 123076)
-- Name: profiles; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.profiles (
    id uuid NOT NULL,
    email text NOT NULL,
    full_name text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    department_id uuid
);


ALTER TABLE public.profiles OWNER TO neondb_owner;

--
-- TOC entry 234 (class 1259 OID 123083)
-- Name: project_budgets; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.project_budgets (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    currency text DEFAULT 'INR'::text NOT NULL,
    total_budget_allocated numeric(15,2) DEFAULT 0 NOT NULL,
    total_budget_received numeric(15,2) DEFAULT 0 NOT NULL,
    start_date date,
    end_date date,
    created_by uuid NOT NULL,
    department_id uuid,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.project_budgets OWNER TO neondb_owner;

--
-- TOC entry 235 (class 1259 OID 123094)
-- Name: project_discussions; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.project_discussions (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    meeting_title text NOT NULL,
    meeting_date date NOT NULL,
    summary_notes text,
    attendees jsonb DEFAULT '[]'::jsonb,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.project_discussions OWNER TO neondb_owner;

--
-- TOC entry 236 (class 1259 OID 123103)
-- Name: project_members; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.project_members (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    user_id uuid NOT NULL,
    role text DEFAULT 'member'::text,
    joined_at timestamp with time zonepg_dump: creating TABLE "public.projects"
pg_dump: creating TABLE "public.restoration_logs"
pg_dump: creating TABLE "public.retrospective_action_items"
pg_dump: creating TABLE "public.retrospective_card_votes"
pg_dump: creating TABLE "public.retrospective_cards"
pg_dump: creating TABLE "public.retrospective_columns"
pg_dump: creating TABLE "public.retrospectives"
 DEFAULT now(),
    department_id uuid,
    CONSTRAINT project_members_role_check CHECK ((role = ANY (ARRAY['lead'::text, 'member'::text])))
);


ALTER TABLE public.project_members OWNER TO neondb_owner;

--
-- TOC entry 237 (class 1259 OID 123112)
-- Name: projects; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.projects (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL,
    description text,
    status text DEFAULT 'planning'::text,
    priority text DEFAULT 'medium'::text,
    start_date date,
    end_date date,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    department_id uuid,
    CONSTRAINT projects_priority_check CHECK ((priority = ANY (ARRAY['low'::text, 'medium'::text, 'high'::text, 'critical'::text]))),
    CONSTRAINT projects_status_check CHECK ((status = ANY (ARRAY['planning'::text, 'active'::text, 'on_hold'::text, 'completed'::text, 'cancelled'::text])))
);


ALTER TABLE public.projects OWNER TO neondb_owner;

--
-- TOC entry 260 (class 1259 OID 147468)
-- Name: restoration_logs; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.restoration_logs (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    job_id uuid NOT NULL,
    level text NOT NULL,
    message text NOT NULL,
    "timestamp" timestamp without time zone DEFAULT now()
);


ALTER TABLE public.restoration_logs OWNER TO neondb_owner;

--
-- TOC entry 238 (class 1259 OID 123124)
-- Name: retrospective_action_items; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.retrospective_action_items (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    retrospective_id uuid NOT NULL,
    from_card_id uuid,
    what_task text NOT NULL,
    when_sprint text,
    who_responsible text,
    how_approach text,
    backlog_ref_id text,
    backlog_status text DEFAULT 'Open'::text,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    converted_to_task boolean DEFAULT false,
    task_id uuid,
    backlog_task_id uuid
);


ALTER TABLE public.retrospective_action_items OWNER TO neondb_owner;

--
-- TOC entry 239 (class 1259 OID 123134)
-- Name: retrospective_card_votes; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.retrospective_card_votes (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    card_id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    metadata jsonb DEFAULT '{}'::jsonb
);


ALTER TABLE public.retrospective_card_votes OWNER TO neondb_owner;

--
-- TOC entry 240 (class 1259 OID 123142)
-- Name: retrospective_cards; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.retrospective_cards (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    column_id uuid NOT NULL,
    text text NOT NULL,
    votes integer DEFAULT 0 NOT NULL,
    card_order integer DEFAULT 0 NOT NULL,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.retrospective_cards OWNER TO neondb_owner;

--
-- TOC entry 241 (class 1259 OID 123152)
-- Name: retrospective_columns; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.retrospective_columns (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    retrospective_id uuid NOT NULL,
    title text NOT NULL,
    subtitle text,
    column_order integer DEFAULT 0 NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.retrospective_columns OWNER TO neondb_owner;

--
-- TOC entry 242 (class 1259 OID 123161)
-- Name: retrospectives; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.retrospectives (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    iteration_id tepg_dump: creating VIEW "public.retrospective_analytics"
pg_dump: creating TABLE "public.risk_register"
pg_dump: creating TABLE "public.stakeholders"
pg_dump: creating TABLE "public.task_backlog"
xt,
    framework text DEFAULT 'Classic'::text NOT NULL,
    project_id uuid NOT NULL,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    department_id uuid,
    status text DEFAULT 'active'::text NOT NULL
);


ALTER TABLE public.retrospectives OWNER TO neondb_owner;

--
-- TOC entry 243 (class 1259 OID 123171)
-- Name: retrospective_analytics; Type: VIEW; Schema: public; Owner: neondb_owner
--

CREATE VIEW public.retrospective_analytics AS
 SELECT r.id AS retrospective_id,
    r.project_id,
    r.framework,
    r.status,
    r.created_at,
    r.created_by,
    count(DISTINCT rc.id) AS total_cards,
    sum(rc.votes) AS total_votes,
    count(DISTINCT rai.id) AS total_action_items,
    count(DISTINCT rai.id) FILTER (WHERE (rai.backlog_task_id IS NOT NULL)) AS converted_to_tasks,
    count(DISTINCT rcv.id) AS total_card_votes,
    count(DISTINCT rcv.user_id) AS unique_voters
   FROM ((((public.retrospectives r
     LEFT JOIN public.retrospective_columns rcol ON ((r.id = rcol.retrospective_id)))
     LEFT JOIN public.retrospective_cards rc ON ((rcol.id = rc.column_id)))
     LEFT JOIN public.retrospective_action_items rai ON ((r.id = rai.retrospective_id)))
     LEFT JOIN public.retrospective_card_votes rcv ON ((rc.id = rcv.card_id)))
  GROUP BY r.id, r.project_id, r.framework, r.status, r.created_at, r.created_by;


ALTER VIEW public.retrospective_analytics OWNER TO neondb_owner;

--
-- TOC entry 244 (class 1259 OID 123176)
-- Name: risk_register; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.risk_register (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    created_by uuid NOT NULL,
    department_id uuid,
    risk_code text NOT NULL,
    title text NOT NULL,
    description text,
    category text,
    cause text,
    consequence text,
    likelihood integer,
    impact integer,
    risk_score integer GENERATED ALWAYS AS ((likelihood * impact)) STORED,
    owner text,
    response_strategy text,
    mitigation_plan text[],
    contingency_plan text,
    status text DEFAULT 'open'::text,
    identified_date date,
    last_updated date,
    next_review_date date,
    residual_likelihood integer,
    residual_impact integer,
    residual_risk_score integer GENERATED ALWAYS AS ((residual_likelihood * residual_impact)) STORED,
    notes text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT risk_register_impact_check CHECK (((impact >= 1) AND (impact <= 5))),
    CONSTRAINT risk_register_likelihood_check CHECK (((likelihood >= 1) AND (likelihood <= 5))),
    CONSTRAINT risk_register_residual_impact_check CHECK (((residual_impact >= 1) AND (residual_impact <= 5))),
    CONSTRAINT risk_register_residual_likelihood_check CHECK (((residual_likelihood >= 1) AND (residual_likelihood <= 5)))
);


ALTER TABLE public.risk_register OWNER TO neondb_owner;

--
-- TOC entry 245 (class 1259 OID 123191)
-- Name: stakeholders; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.stakeholders (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    name text NOT NULL,
    email text,
    department text,
    raci text,
    influence_level text,
    notes text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by uuid NOT NULL,
    CONSTRAINT stakeholders_influence_level_check CHECK ((influence_level = ANY (ARRAY['Low'::text, 'Medium'::text, 'High'::text, 'Critical'::text]))),
    CONSTRAINT stakeholders_raci_check CHECK ((raci = ANY (ARRAY['Responsible'::text, 'Accountable'::text, 'Consulted'::text, 'Informed'::text])))
);


ALTER TABLE public.stakeholders OWNER TO neondb_owner;

--
-- TOC entry 246 (class 1259 OID 123201)
-- Name: task_backlog; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.task_backlog (
    id uuid DEFAULpg_dump: creating TABLE "public.task_status_history"
pg_dump: creating TABLE "public.tasks"
pg_dump: creating TABLE "public.team_capacity_iterations"
pg_dump: creating TABLE "public.team_capacity_members"
pg_dump: creating TABLE "public.team_capacity_settings"
T gen_random_uuid() NOT NULL,
    title text NOT NULL,
    description text,
    project_id uuid NOT NULL,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    priority text DEFAULT 'medium'::text,
    status text DEFAULT 'backlog'::text NOT NULL,
    owner_id uuid,
    target_date date,
    source_type text DEFAULT 'manual'::text,
    source_id uuid,
    department_id uuid,
    jira_synced boolean DEFAULT false NOT NULL,
    jira_issue_key text,
    jira_issue_id text,
    jira_sync_enabled boolean DEFAULT false NOT NULL,
    jira_last_sync timestamp with time zone
);


ALTER TABLE public.task_backlog OWNER TO neondb_owner;

--
-- TOC entry 247 (class 1259 OID 123214)
-- Name: task_status_history; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.task_status_history (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    task_id uuid NOT NULL,
    old_status text,
    new_status text NOT NULL,
    changed_by uuid NOT NULL,
    changed_at timestamp with time zone DEFAULT now() NOT NULL,
    notes text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.task_status_history OWNER TO neondb_owner;

--
-- TOC entry 248 (class 1259 OID 123222)
-- Name: tasks; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.tasks (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    milestone_id uuid,
    title text NOT NULL,
    description text,
    status text DEFAULT 'todo'::text NOT NULL,
    priority text DEFAULT 'medium'::text,
    owner_id uuid,
    due_date date,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    created_by uuid NOT NULL,
    department_id uuid,
    jira_synced boolean DEFAULT false NOT NULL,
    jira_issue_key text,
    jira_issue_id text,
    jira_sync_enabled boolean DEFAULT false NOT NULL,
    jira_last_sync timestamp with time zone
);


ALTER TABLE public.tasks OWNER TO neondb_owner;

--
-- TOC entry 249 (class 1259 OID 123234)
-- Name: team_capacity_iterations; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.team_capacity_iterations (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    iteration_name text NOT NULL,
    start_date date NOT NULL,
    end_date date NOT NULL,
    working_days integer NOT NULL,
    committed_story_points integer DEFAULT 0 NOT NULL,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    department_id uuid,
    team_id uuid
);


ALTER TABLE public.team_capacity_iterations OWNER TO neondb_owner;

--
-- TOC entry 250 (class 1259 OID 123243)
-- Name: team_capacity_members; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.team_capacity_members (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    iteration_id uuid NOT NULL,
    member_name text NOT NULL,
    role text NOT NULL,
    work_mode text NOT NULL,
    leaves integer DEFAULT 0 NOT NULL,
    availability_percent integer DEFAULT 100 NOT NULL,
    effective_capacity_days numeric DEFAULT 0 NOT NULL,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    department_id uuid,
    stakeholder_id uuid,
    team_id uuid,
    team_member_id uuid,
    CONSTRAINT team_capacity_members_availability_percent_check CHECK (((availability_percent >= 0) AND (availability_percent <= 100))),
    CONSTRAINT team_capacity_members_work_mode_check CHECK ((work_mode = ANY (ARRAY['office'::text, 'wfh'::text, 'hybrid'::text])))
);


ALTER TABLE public.team_capacity_members OWNER TO neondb_owner;

--
-- TOC entry 251 (class 1259 OID 123256)
-- Name: team_capacity_settings; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.team_capacity_settings (
    id upg_dump: creating TABLE "public.team_definitions"
pg_dump: creating TABLE "public.team_members"
pg_dump: creating TABLE "public.teams"
pg_dump: creating TABLE "public.user_roles"
pg_dump: creating TABLE "public.users"
pg_dump: creating TABLE "public.verification_results"
pg_dump: creating TABLE "public.weekly_availability"
uid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    iteration_basis text DEFAULT 'days'::text NOT NULL,
    work_week integer DEFAULT 5 NOT NULL,
    office_weight numeric DEFAULT 1.0 NOT NULL,
    wfh_weight numeric DEFAULT 0.9 NOT NULL,
    hybrid_weight numeric DEFAULT 0.95 NOT NULL,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.team_capacity_settings OWNER TO neondb_owner;

--
-- TOC entry 252 (class 1259 OID 123269)
-- Name: team_definitions; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.team_definitions (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    team_id uuid NOT NULL,
    stakeholder_id uuid NOT NULL,
    default_availability_percent integer DEFAULT 100 NOT NULL,
    default_leaves integer DEFAULT 0 NOT NULL,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.team_definitions OWNER TO neondb_owner;

--
-- TOC entry 253 (class 1259 OID 123277)
-- Name: team_members; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.team_members (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    team_id uuid NOT NULL,
    display_name text NOT NULL,
    role text,
    email text,
    work_mode text DEFAULT 'office'::text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.team_members OWNER TO neondb_owner;

--
-- TOC entry 254 (class 1259 OID 123286)
-- Name: teams; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.teams (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    name text NOT NULL,
    description text,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.teams OWNER TO neondb_owner;

--
-- TOC entry 255 (class 1259 OID 123294)
-- Name: user_roles; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.user_roles (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    role public.app_role NOT NULL,
    assigned_at timestamp with time zone DEFAULT now()
);


ALTER TABLE public.user_roles OWNER TO neondb_owner;

--
-- TOC entry 256 (class 1259 OID 123299)
-- Name: users; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.users (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    email text NOT NULL,
    password_hash text NOT NULL,
    role text DEFAULT 'user'::text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.users OWNER TO neondb_owner;

--
-- TOC entry 261 (class 1259 OID 147482)
-- Name: verification_results; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.verification_results (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    job_id uuid NOT NULL,
    schema_name text NOT NULL,
    table_name text NOT NULL,
    expected_count integer,
    actual_count integer,
    verified boolean DEFAULT false,
    created_at timestamp without time zone DEFAULT now()
);


ALTER TABLE public.verification_results OWNER TO neondb_owner;

--
-- TOC entry 257 (class 1259 OID 123308)
-- Name: weekly_availability; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.weekly_availability (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    iteration_id uuid NOT NULL,
    iteration_week_id uuid NOT NULL,
    team_member_id text NOT NULL,
    availability_percent integer DEFAULT 100 NOT NULL,
    leaves integer DEFAULT 0 NOT NULL,
    calculated_days_present integer DEFAULT 5 NOT NULL,
    calculated_days_total integer DEFAULT 5 NOT NULL,
    effective_capacity numeric(5,2) DEFAULT 5.00 NOT Npg_dump: creating TABLE "public.weekly_member_availability"
pg_dump: processing data for table "public.audit_log"
pg_dump: dumping contents of table "public.audit_log"
pg_dump: processing data for table "public.budget_alert_rules"
pg_dump: dumping contents of table "public.budget_alert_rules"
pg_dump: processing data for table "public.budget_categories"
pg_dump: dumping contents of table "public.budget_categories"
ULL,
    notes text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.weekly_availability OWNER TO neondb_owner;

--
-- TOC entry 258 (class 1259 OID 123321)
-- Name: weekly_member_availability; Type: TABLE; Schema: public; Owner: neondb_owner
--

CREATE TABLE public.weekly_member_availability (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    iteration_week_id uuid NOT NULL,
    team_member_id uuid NOT NULL,
    availability_percent integer DEFAULT 100 NOT NULL,
    leaves integer DEFAULT 0 NOT NULL,
    effective_capacity numeric,
    notes text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.weekly_member_availability OWNER TO neondb_owner;

--
-- TOC entry 3957 (class 0 OID 122915)
-- Dependencies: 215
-- Data for Name: audit_log; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.audit_log (id, project_id, user_id, module, action, entity_type, entity_id, old_values, new_values, description, created_at) FROM stdin;
\.


--
-- TOC entry 3958 (class 0 OID 122922)
-- Dependencies: 216
-- Data for Name: budget_alert_rules; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.budget_alert_rules (id, project_budget_id, condition_type, threshold_value, severity, message, is_active, created_by, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 3959 (class 0 OID 122932)
-- Dependencies: 217
-- Data for Name: budget_categories; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.budget_categories (id, project_budget_id, budget_type_code, name, budget_allocated, budget_received, amount_spent, comments, created_by, created_at, updated_at) FROM stdin;
b72732c9-915c-4b9e-955e-80bff4ac6f8a	56ace55f-92b1-4e9c-9d44-978f2307ffb1	development	AAAAWWW	200.00	0.00	0.00	\N	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-05 08:11:05.623361+00	2025-09-05 08:11:05.623361+00
e5674ed6-5241-4d5e-a777-0c79496ffe32	56ace55f-92b1-4e9c-9d44-978f2307ffb1	perfective_maintenance	pp title	2000.00	0.00	0.00	\N	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-05 08:11:05.623361+00	2025-09-05 08:11:05.623361+00
405fd5de-b940-4b10-801e-bb6e7bf325bd	7a19d6b7-c93a-459d-9ea5-142b30311bb5	DEV	Development	20000.00	18000.00	15000.00	Software development costs	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 12:19:36.200168+00	2025-09-07 12:19:36.200168+00
ac5a8ad0-fda4-4be2-9dd0-43ffff8846e7	7a19d6b7-c93a-459d-9ea5-142b30311bb5	INFRA	Infrastructure	15000.00	15000.00	8000.00	Server and hosting costs	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 12:19:36.200168+00	2025-09-07 12:19:36.200168+00
e3aa17b2-ee69-480e-8700-9fae05963960	7a19d6b7-c93a-459d-9ea5-142b30311bb5	MKT	Marketing	10000.00	8000.00	5000.00	Marketing and promotion	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 12:19:36.200168+00	2025-09-07 12:19:36.200168+00
8367c229-1507-4b1b-8bee-284be4e30bcc	7a19d6b7-c93a-459d-9ea5-142b30311bb5	OPS	Operations	5000.00	4000.00	2000.00	General operations	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 12:19:36.200168+00	2025-09-07 12:19:36.200168+00
2012f5ae-0655-4928-aaff-c96514111b90	d53d51fd-1068-414b-bc51-a3655b59d596	perfective_maintenance	BB1	50000.00	0.00	0.00		6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:31:59.326756+00	2025-09-07 16:32:09.795104+00
57802dbc-be2c-4790-ac72-0eb549199805	ea4fc4d7-ba54-4c8f-bd38-a9e10d1defc2	licensing	Software Development & Licensing	900000.00	0.00	0.00	(cockpit display software, HMI systems, integration tools)	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:14:31.974697+00	2025-09-07 18:14:31.974697+00
95efc285-247f-4cda-813f-54d74f64fb2b	ea4fc4d7-ba54-4c8f-bd38-a9e10d1defc2	adaptive_maintenance	Prototyping & Simulation	500000.00	0.00	0.00	(mock-up cockpit, pilot training simulators)	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:15:26.345335+00	2025-09-07 18:15:26.345335+00
5263730a-3cc0-416e-ab17-59568aeb8e33	ea4fc4d7-ba54-4c8f-bd38-a9e10d1defc2	perfectipg_dump: processing data for table "public.budget_comments"
pg_dump: dumping contents of table "public.budget_comments"
pg_dump: processing data for table "public.budget_receipts"
pg_dump: dumping contents of table "public.budget_receipts"
pg_dump: processing data for table "public.budget_spending"
pg_dump: dumping contents of table "public.budget_spending"
ve_maintenance	Testing & Certification	800000.00	0.00	0.00	(lab testing, flight testing, EASA/FAA certification compliance)	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:15:01.992314+00	2025-09-07 18:16:16.809865+00
506a20d3-1e28-46af-ab52-57c3c9412753	ea4fc4d7-ba54-4c8f-bd38-a9e10d1defc2	development	Avionics Hardware & Components	2200000.00	0.00	0.00	(new displays, avionics units, sensors, wiring harnesses)	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:14:04.697761+00	2025-09-07 18:16:30.622263+00
15644e77-509b-4738-9477-bf8f5eb5f5eb	8779a42a-2fec-45ef-a305-cb316d89e8eb	development	End to End Development- until Q1	50000.00	0.00	1000.00		6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:15:17.473086+00	2025-09-08 16:15:51.324555+00
efa9e350-b276-4e15-af25-341791cbdd0a	8a0d152d-7b7c-49c7-bc3f-da2b9d61cc20	development	Budget for Dev -Q1	90000.00	0.00	0.00		6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:28:36.497062+00	2025-09-11 06:29:30.018032+00
8092de4b-3746-4738-b828-04edada1d048	178a8e50-a1cc-4d5a-b58d-54b5b1abf2a3	development	Q120205	20000.00	0.00	200.00		6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:22:10.939947+00	2025-09-12 06:22:34.857426+00
72ce7510-03ce-4dd7-98fe-6a19bbc5e993	93b589e4-192a-473b-9a8a-ff9afcb44f71	development	Q1 Dev-2025	30000.00	0.00	0.00		6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:17:10.230893+00	2025-09-12 12:17:58.31242+00
ea37869b-c77c-4eba-914f-d2be7bffccf4	93b589e4-192a-473b-9a8a-ff9afcb44f71	licensing	Licensees for 2025	30000.00	0.00	10000.00		6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:17:32.779221+00	2025-09-12 12:18:17.281003+00
\.


--
-- TOC entry 3960 (class 0 OID 122943)
-- Dependencies: 218
-- Data for Name: budget_comments; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.budget_comments (id, project_budget_id, author, text, created_at) FROM stdin;
\.


--
-- TOC entry 3961 (class 0 OID 122950)
-- Dependencies: 219
-- Data for Name: budget_receipts; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.budget_receipts (id, project_budget_id, date, source, amount, received_by, notes, is_restricted, restricted_to_category, created_by, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 3962 (class 0 OID 122959)
-- Dependencies: 220
-- Data for Name: budget_spending; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.budget_spending (id, budget_category_id, date, vendor, description, invoice_id, amount, payment_method, approved_by, status, created_by, created_at, updated_at) FROM stdin;
7df8e99f-b62a-4ce2-b060-062ed848a43e	2012f5ae-0655-4928-aaff-c96514111b90	2025-09-10				5000.00		\N	pending	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:32:09.570896+00	2025-09-07 16:32:09.570896+00
8f9ff679-b696-4419-9b95-f53a8719a304	506a20d3-1e28-46af-ab52-57c3c9412753	2025-08-01				700000.00		\N	pending	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:15:56.984584+00	2025-09-07 18:15:56.984584+00
faf7993a-ce0a-4009-b920-c3277be641b1	5263730a-3cc0-416e-ab17-59568aeb8e33	2025-09-24				300000.00		\N	pending	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:16:16.646324+00	2025-09-07 18:16:16.646324+00
df19b936-6b43-4847-a48a-31026c9fe2c6	506a20d3-1e28-46af-ab52-57c3c9412753	2025-09-24				200000.00		\N	pending	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:16:30.41321+00	2025-09-07 18:16:30.41321+00
c8d6f7ec-ffdc-4f37-ae23-6c1b19630f40	15644e77-509b-4738-9477-bf8f5eb5f5eb	2025-09-16				1000.00		\N	paid	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:15:51.110331+00	2025-09-08 16:15:51.110331+00
2c4a97bf-90b5-42b3-971a-34184190150d	efa9e350-b276-4e15-af25-341791cbdd0a	2025-09-17	infosys			700.00		\N	pending	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:29:29.813157+00	2025-09-11 06:29:29.813157+00
d364937f-0606-4905-8646-a643e0a56aeb	8092de4b-3746-4738-b828-04edada1d048	2025-09-17	Infosys			200.00		\N	paid	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:22:34.667697+00	2025-09-12 06:22:34.667697+00
d3fe2031-7f98-4bac-aeba-523022eeaa41	72ce7510-03ce-4dd7-98fe-6a19bbc5e993	2025-09-17	Ipg_dump: processing data for table "public.budget_type_config"
pg_dump: dumping contents of table "public.budget_type_config"
pg_dump: processing data for table "public.departments"
pg_dump: dumping contents of table "public.departments"
nfosys			2000.00		\N	pending	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:17:58.124656+00	2025-09-12 12:17:58.124656+00
1efa865c-1a2c-4ab4-96e2-bba5a03fdc30	ea37869b-c77c-4eba-914f-d2be7bffccf4	2025-09-23	ABC			10000.00		\N	paid	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:18:17.098542+00	2025-09-12 12:18:17.098542+00
\.


--
-- TOC entry 3963 (class 0 OID 122968)
-- Dependencies: 221
-- Data for Name: budget_type_config; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.budget_type_config (id, code, label, enabled, default_allocation_percent, dropdown_display_order, notes, created_at, updated_at) FROM stdin;
8e62212b-80bf-4378-ac0d-ac84e0d1119c	obsolescence	Obsolescence & Decommissioning	t	2.00	1	Budget for safe retirement, data migration and disposal.	2025-09-05 04:40:42.078373+00	2025-09-05 04:40:42.078373+00
be46bf15-946d-4da5-98c7-397004017c53	preventive_maintenance	Preventive Maintenance	t	3.00	2	Routine maintenance to prevent failures (tests, cleanup).	2025-09-05 04:40:42.078373+00	2025-09-05 04:40:42.078373+00
9bc04c8b-bb42-4cd8-9a68-123b091387d5	perfective_maintenance	Perfective Maintenance	t	4.00	3	Improvements to performance/usability based on feedback.	2025-09-05 04:40:42.078373+00	2025-09-05 04:40:42.078373+00
ac9399db-4cd3-4335-bdb0-96cea43f0f35	development	Development	t	40.00	4	Core development work and feature implementation.	2025-09-05 04:40:42.078373+00	2025-09-05 04:40:42.078373+00
92d0ff7f-e806-41cc-bda2-9e3c9e8a6020	bug_fixing	Bug Fixing & Defect Resolution	t	5.00	5	Bug fixes and defect resolution activities.	2025-09-05 04:40:42.078373+00	2025-09-05 04:40:42.078373+00
8caabe65-160b-4ac0-9c87-e66a3bdc6f89	security	Security & Vulnerability Management	t	6.00	6	Security audits, vulnerability fixes, and compliance.	2025-09-05 04:40:42.078373+00	2025-09-05 04:40:42.078373+00
5c2b1205-614e-44f8-9b5c-c6f48b315165	export_control	Export Control & Compliance	t	2.00	7	Legal compliance and export control requirements.	2025-09-05 04:40:42.078373+00	2025-09-05 04:40:42.078373+00
876c429c-01f7-46be-b29b-d728562a55a9	adaptive_maintenance	Adaptive Maintenance	t	10.00	8	Adaptation to changing environments and requirements.	2025-09-05 04:40:42.078373+00	2025-09-05 04:40:42.078373+00
0746951f-aa7e-40a4-8e46-0bd389042803	infrastructure	Infrastructure & Hosting	t	20.00	9	Hosting, cloud services, and infrastructure costs.	2025-09-05 04:40:42.078373+00	2025-09-05 04:40:42.078373+00
c077499a-7512-4892-84e2-b3296da4613a	licensing	Licenses & Subscriptions	t	3.00	10	Third-party licenses and subscription services.	2025-09-05 04:40:42.078373+00	2025-09-05 04:40:42.078373+00
46d4fa0f-efa3-4c5e-b069-4caab299c571	contingency	Contingency / Risk Reserve	t	5.00	11	Emergency budget for unexpected costs and risks.	2025-09-05 04:40:42.078373+00	2025-09-05 04:40:42.078373+00
a3d5da55-b1f9-4a20-9756-63bd2882017b	CAPEX	Capital Expenditure	t	50.00	1	Equipment, infrastructure, and assets	2025-09-16 16:35:31.806271+00	2025-09-16 16:35:31.806271+00
83bfc0cd-25d9-42bc-80bb-d5f0169b0ba8	OPEX	Operational Expenditure	t	30.00	2	Day-to-day operational costs	2025-09-16 16:35:31.806271+00	2025-09-16 16:35:31.806271+00
43e0ab6c-beeb-45b6-8f32-9c73770cf9a2	LABOR	Labor Costs	t	20.00	3	Salaries, benefits, and contractor fees	2025-09-16 16:35:31.806271+00	2025-09-16 16:35:31.806271+00
\.


--
-- TOC entry 3964 (class 0 OID 122979)
-- Dependencies: 222
-- Data for Name: departments; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.departments (id, name, created_at, updated_at) FROM stdin;
25028c78-ff61-4cd5-80f1-2e245cf1a4ea	DPSA	2025-08-26 23:50:28.066123+00	2025-08-26 23:50:28.066123+00
fd462524-6cfb-4b7a-ac5b-5226e386fec8	DPSC	2025-08-26 23:50:40.175846+00	2025-08-26 23:50:40.175846+00
3af3b0f4-adca-4f11-826c-20ed36b31d46	DPST	2025-08-26 23:50:45.674829+00	2025-08-26 23:50:45.674829+00
20e21060-0918-4309-a9cf-f5c6709dd90c	SAG	2025-08-31 07:39:48.037802+00	2025-08-31 07:39:48.037802+00
\.


--
-- TOC entry 3965 (class 0 OID 122987)
-- Dependencies: 223
-- Data for Name: discussion_action_items; Type: TABLEpg_dump: processing data for table "public.discussion_action_items"
pg_dump: dumping contents of table "public.discussion_action_items"
 DATA; Schema: public; Owner: neondb_owner
--

COPY public.discussion_action_items (id, discussion_id, task_description, owner_id, target_date, status, created_by, created_at, updated_at) FROM stdin;
edb11e9b-516c-454b-911e-54c680b64a93	4519ed57-67b1-4ac8-9a35-18ef2effcec5	ABC 	86c310af-22d1-4831-8d2f-f89c06e7e218	2025-09-01	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 04:34:31.735826+00	2025-08-30 04:44:14.590022+00
aabc7475-f299-4f7b-9d1f-2c8a6ce1cf5e	4519ed57-67b1-4ac8-9a35-18ef2effcec5	ABC 	86c310af-22d1-4831-8d2f-f89c06e7e218	2025-09-01	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 04:34:17.147477+00	2025-08-30 04:44:15.94043+00
8a5fac8a-d733-42fc-b6e5-cc40c79738c4	4519ed57-67b1-4ac8-9a35-18ef2effcec5	AAA	86c310af-22d1-4831-8d2f-f89c06e7e218	2025-09-03	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 04:45:34.953585+00	2025-08-30 04:45:37.593858+00
c1b9a388-49a9-4e06-bdb6-20d8d1889439	9bfa24a1-724a-459a-8707-2ad5104710e3	Action 1	9673f292-528a-40eb-a11c-895fb671d045	2025-09-05	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 12:52:51.716885+00	2025-08-30 12:54:41.066347+00
4a4dd570-9988-4794-a570-2242da13418b	9bfa24a1-724a-459a-8707-2ad5104710e3	Action 2	9673f292-528a-40eb-a11c-895fb671d045	2025-09-04	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 13:02:16.399432+00	2025-08-30 13:02:33.753202+00
c0e09a6f-a072-4a32-a5ae-8521371013af	9bfa24a1-724a-459a-8707-2ad5104710e3	Action 2	9673f292-528a-40eb-a11c-895fb671d045	2025-09-04	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 13:02:17.383699+00	2025-08-30 13:15:43.938552+00
83bd92ce-65b5-4fc7-ab66-93ad214b7c3e	3096614b-325a-4eb8-955c-34b29830bc0d	AA	8f01ca4d-7a29-4b30-89e7-a2183bb5c8a0	2025-10-02	in-progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-02 12:58:54.492512+00	2025-09-02 12:58:54.492512+00
4a1cf45d-83cb-4fa2-a417-a9681c7fdf9a	3096614b-325a-4eb8-955c-34b29830bc0d	AA	8f01ca4d-7a29-4b30-89e7-a2183bb5c8a0	2025-09-16	open	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-02 14:12:59.392629+00	2025-09-02 14:12:59.392629+00
58e2b0c7-ef6b-40cb-b228-07b967905c59	3096614b-325a-4eb8-955c-34b29830bc0d	AA	8f01ca4d-7a29-4b30-89e7-a2183bb5c8a0	2025-09-16	open	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-02 14:12:59.520309+00	2025-09-02 14:12:59.520309+00
380f5d25-f9db-4063-9d6c-1ea642ac3854	3753c4e1-7c39-44ca-9b9e-1e44d460b9df	Some Action 1	99f0f589-9612-465b-bf8b-b8794cad3e8d	2025-09-16	in-progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:28:57.302134+00	2025-09-07 16:28:57.302134+00
7cc76477-daf4-483c-9bbc-55949699657c	3753c4e1-7c39-44ca-9b9e-1e44d460b9df	Action2	99f0f589-9612-465b-bf8b-b8794cad3e8d	2025-09-24	open	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:29:09.702301+00	2025-09-07 16:29:09.702301+00
84166665-f047-47cd-9d36-e3e58ade7f6c	02d851c7-4d14-409a-8694-e52ac0386e35	Adjust digital display brightness settings for high-sunlight conditions.	67e2e881-ab7b-4840-a40d-f1349dabb340	2025-10-04	open	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:27:19.356532+00	2025-09-07 18:27:19.356532+00
555671d1-6abb-4353-8a35-804f343194df	02d851c7-4d14-409a-8694-e52ac0386e35	Re-evaluate button placement ergonomics with Human Factors Specialist.	26294eb1-5f9d-47af-b884-19c35a291c55	2025-09-17	open	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:27:34.281573+00	2025-09-07 18:27:34.281573+00
f8fcf5c5-e4e7-4719-a87b-d39d0832d69f	02d851c7-4d14-409a-8694-e52ac0386e35	Conduct workload analysis in emergency scenarios and refine HMI accordingly.	2a48457f-4228-4a33-9b45-446f935e0476	2025-09-30	open	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:27:45.861869+00	2025-09-07 18:27:45.861869+00
59c67725-7a2d-4b6a-9948-f91b523d62d4	02d851c7-4d14-409a-8694-e52ac0386e35	Develop Prototype v2 incorporating pilot feedback.	3136e9de-f135-4682-a2db-8632e619e0f6	2025-09-27	open	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:27:57.927733+00	2025-09-07 18:27:57.927733+00
dc2bcf48-77e0-4f63-a3c7-fc39b40db46f	392789fc-8c5c-4af3-8c82-6f14e040f2f0	Organize a compliance workshop with Certification & Compliance Officer and pg_dump: processing data for table "public.discussion_change_log"
pg_dump: dumping contents of table "public.discussion_change_log"
external consultants.	26294eb1-5f9d-47af-b884-19c35a291c55	2025-09-17	open	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:28:15.501438+00	2025-09-07 18:28:15.501438+00
d3404efc-079d-48e1-9777-1a07966fa1d4	392789fc-8c5c-4af3-8c82-6f14e040f2f0	Prepare gap analysis document comparing project deliverables vs EASA/FAA standards.	67e2e881-ab7b-4840-a40d-f1349dabb340	2025-09-04	open	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:28:27.087594+00	2025-09-07 18:28:27.087594+00
f3ef096d-146c-4af5-b9ba-54d42cc968fe	392789fc-8c5c-4af3-8c82-6f14e040f2f0	Establish a compliance tracking matrix (owner: QA Manager).	67e2e881-ab7b-4840-a40d-f1349dabb340	2025-09-26	in-progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:28:44.330743+00	2025-09-07 18:28:44.330743+00
7045f810-1474-4f51-93f9-ba594f3c5d55	392789fc-8c5c-4af3-8c82-6f14e040f2f0	Engage with regulators early to clarify certification expectations.	2a48457f-4228-4a33-9b45-446f935e0476	2025-09-26	open	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:28:52.888694+00	2025-09-07 18:28:52.888694+00
1c440085-3c96-4c67-9ee1-fc71a1656839	4a70f6b7-a0af-4502-b3d4-908ead3d0edd	Do we need to extend dashboard analytics (e.g., trendline view)?	8958c7c6-5f79-4b29-a809-c7a69ef5ef97	2025-09-23	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:19:57.242852+00	2025-09-08 16:20:07.541505+00
9f63c583-79ad-4ddf-bdcd-adb276fca8ca	4a70f6b7-a0af-4502-b3d4-908ead3d0edd	Should we prioritize fixing login/auth or analytics first?	cde6f1f6-d7d3-4ae4-9d7c-2ea960634cac	2025-09-23	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:19:37.98646+00	2025-09-08 16:20:07.970037+00
474fd144-9739-48b9-8247-d950e8fe35e4	35e08024-6cc7-4a0a-8ed7-20ffd361b6c7	Find  another developer	9282cd32-6d1a-4999-89e4-a2dc4a36c1a4	2025-09-24	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:34:42.902617+00	2025-09-11 06:35:02.173227+00
b2a0c082-e81e-4b38-9546-998237fa91c6	35e08024-6cc7-4a0a-8ed7-20ffd361b6c7	Plan A	9282cd32-6d1a-4999-89e4-a2dc4a36c1a4	2025-09-17	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:34:14.310125+00	2025-09-11 06:35:06.584288+00
2365e78d-efb9-4284-910b-3d8e753e32ee	49be048e-26a3-4c18-88fe-66952b76964a	Action1	28a52e60-b35a-474f-a038-fb71d3ab8b23	2025-09-25	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:26:59.378079+00	2025-09-12 05:27:06.043068+00
58a95a52-809d-44ec-a80d-7c0efd88469a	f43391dc-e187-4d26-a52e-d5ea13611309	Action 1 Derived from a meeting	bc4c355c-04fc-4184-83a8-f76dab9058b9	2025-09-17	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:25:10.834216+00	2025-09-12 06:25:38.798099+00
1b520723-0cb7-405f-9cd4-c513b2c5bbea	bd7a8a93-61c7-4120-b484-02eb5dd259a8	Action 1=> to do finance health  check 	87a091f6-523a-430d-9854-3a94caf7bcc2	2025-09-19	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:28:26.055459+00	2025-09-12 12:28:35.988359+00
\.


--
-- TOC entry 3966 (class 0 OID 122996)
-- Dependencies: 224
-- Data for Name: discussion_change_log; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.discussion_change_log (id, discussion_id, action_item_id, change_type, field_name, old_value, new_value, changed_by, created_at) FROM stdin;
152d315e-726d-4807-937a-8e2efc4275f3	b7667703-8c99-4001-8b3e-c45f166266ef	\N	created	discussion	\N	Discussion created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 04:27:59.418541+00
6f19d287-a457-4ace-a3e5-0fb0849c9432	4519ed57-67b1-4ac8-9a35-18ef2effcec5	\N	created	discussion	\N	Discussion created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 04:32:28.600142+00
5119254b-be94-4aee-a673-9162788a6236	4519ed57-67b1-4ac8-9a35-18ef2effcec5	aabc7475-f299-4f7b-9d1f-2c8a6ce1cf5e	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 04:34:17.147477+00
4f2cb1bc-b037-4ff1-9394-92aaf58a1dd0	4519ed57-67b1-4ac8-9a35-18ef2effcec5	edb11e9b-516c-454b-911e-54c680b64a93	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 04:34:31.735826+00
35d59beb-166b-4a35-a478-4cfe9e99cd33	4519ed57-67b1-4ac8-9a35-18ef2effcec5	edb11e9b-516c-454b-911e-54c680b64a93	updated	status	in-progress	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 04:44:14.590022+00
b83ce923-5448-4a0e-bf71-a2e602fadf48	4519ed57-67b1-4ac8-9a35-18ef2effcec5	aabc7475-f299-4f7b-9d1f-2c8a6ce1cf5e	updated	status	open	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 04:44:15.94043+00
ef6807a5-4c77-490a-8f4e-0b85624e0f5e	4519ed57-67b1-4ac8-9a35-18ef2effcec5	8a5fac8a-d733-42fc-b6e5-cc40c79738c4	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 04:45:34.953585+00
699d45b4-28bd-4186-a4b7-466622813c86	4519ed57-67b1-4ac8-9a35-18ef2effcec5	8a5fac8a-d733-42fc-b6e5-cc40c79738c4	updated	status	in-progress	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 04:45:37.593858+00
2d19d95e-12a6-4dd0-b722-b4377c0567cf	9bfa24a1-724a-459a-8707-2ad5104710e3	\N	created	discussion	\N	Discussion created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 12:49:27.973161+00
bc760a4b-197f-48da-b104-4206b531b201	9bfa24a1-724a-459a-8707-2ad5104710e3	c1b9a388-49a9-4e06-bdb6-20d8d1889439	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 12:52:51.716885+00
9889d77b-0bed-4da9-96ed-3fd5638c7349	9bfa24a1-724a-459a-8707-2ad5104710e3	c1b9a388-49a9-4e06-bdb6-20d8d1889439	updated	status	in-progress	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 12:53:00.087979+00
be270d76-d5f5-48cc-9cab-c9316f38978f	9bfa24a1-724a-459a-8707-2ad5104710e3	4a4dd570-9988-4794-a570-2242da13418b	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 13:02:16.399432+00
f2937d9f-71bd-42d4-94a6-1300d38f1355	9bfa24a1-724a-459a-8707-2ad5104710e3	c0e09a6f-a072-4a32-a5ae-8521371013af	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 13:02:17.383699+00
6eef5192-8636-4bef-825d-423c161df5c4	9bfa24a1-724a-459a-8707-2ad5104710e3	4a4dd570-9988-4794-a570-2242da13418b	updated	status	open	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 13:02:33.753202+00
2ec136f7-12b5-4b99-9112-34166fb4399e	9bfa24a1-724a-459a-8707-2ad5104710e3	c0e09a6f-a072-4a32-a5ae-8521371013af	updated	status	open	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 13:15:43.938552+00
f9f41279-feae-4559-85c5-6a34e6408bd0	3096614b-325a-4eb8-955c-34b29830bc0d	\N	created	discussion	\N	Discussion created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-02 12:58:16.300085+00
9ef2f5fb-a178-4bdf-b12c-63536f7cd79c	0ca5c12f-4d5a-4e88-bd76-ea7f0d699a32	\N	created	discussion	\N	Discussion created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-02 12:58:16.501358+00
96618ba7-ef5d-4a5f-a47f-ca840f717b85	3096614b-325a-4eb8-955c-34b29830bc0d	83bd92ce-65b5-4fc7-ab66-93ad214b7c3e	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-02 12:58:54.492512+00
71a2e748-4215-4bf8-be2a-8bf85ffdd735	3096614b-325a-4eb8-955c-34b29830bc0d	4a1cf45d-83cb-4fa2-a417-a9681c7fdf9a	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-02 14:12:59.392629+00
bd98c0a3-1d65-4757-8c4d-7311e01b3149	3096614b-325a-4eb8-955c-34b29830bc0d	58e2b0c7-ef6b-40cb-b228-07b967905c59	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-02 14:12:59.520309+00
bb85b754-8dec-4167-a46d-d8a5b9aeb647	9cf0aa50-bd73-4b8b-84d1-dda9f81329d2	\N	created	discussion	\N	Discussion created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 15:02:47.918205+00
9cfbcf86-985a-460e-a43d-84c5503ad1f9	3753c4e1-7c39-44ca-9b9e-1e44d460b9df	\N	created	discussion	\N	Discussion created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:28:39.701133+00
6c563de5-1924-4712-970c-a535b93580a5	3753c4e1-7c39-44ca-9b9e-1e44d460b9df	380f5d25-f9db-4063-9d6c-1ea642ac3854	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:28:57.302134+00
32e8a179-98b4-4bed-860d-43da26622a4a	3753c4e1-7c39-44ca-9b9e-1e44d460b9df	7cc76477-daf4-483c-9bbc-55949699657c	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:29:09.702301+00
2b569ef3-34a9-4c4e-8137-4f003e5bb6bd	02d851c7-4d14-409a-8694-e52ac0386e35	\N	created	discussion	\N	Discussion created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:26:06.260949+00
1c4d0176-21ea-450a-97d6-cac4952eae4a	392789fc-8c5c-4af3-8c82-6f14e040f2f0	\N	created	discussion	\N	Discussion created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:26:33.454991+00
d408e653-a3d8-4936-b2a9-4a9895eb4f80	02d851c7-4d14-409a-8694-e52ac0386e35	84166665-f047-47cd-9d36-e3e58ade7f6c	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:27:19.356532+00
3562c107-0888-46e1-88dd-fe9277c20f87	02d851c7-4d14-409a-8694-e52ac0386e35	555671d1-6abb-4353-8a35-804f343194df	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:27:34.281573+00
97c9ca62-8be1-48c9-95d7-75a415fd4ec7	02d851c7-4d14-409a-8694-e52ac0386e35	f8fcf5c5-e4e7-4719-a87b-d39d0832d69f	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:27:45.861869+00
cb905aae-4289-49b2-a02e-a6bcb3085e0c	02d851c7-4d14-409a-8694-e52ac0386e35	59c67725-7a2d-4b6a-9948-f91b523d62d4	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:27:57.927733+00
f99181ad-26f3-4ff9-8a5c-6752b026bf2d	392789fc-8c5c-4af3-8c82-6f14e040f2f0	dc2bcf48-77e0-4f63-a3c7-fc39b40db46f	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:28:15.501438+00
6348dd3e-cc38-4723-ab94-a555585fb99a	392789fc-8c5c-4af3-8c82-6f14e040f2f0	d3404efc-079d-48e1-9777-1a07966fa1d4	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:28:27.087594+00
8131f4b3-1b0c-4ec3-82ce-f1b827d0a3b6	392789fc-8c5c-4af3-8c82-6f14e040f2f0	f3ef096d-146c-4af5-b9ba-54d42cc968fe	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:28:44.330743+00
c8e74098-61c9-45ed-b2c9-3909a6129e42	392789fc-8c5c-4af3-8c82-6f14e040f2f0	7045f810-1474-4f51-93f9-ba594f3c5d55	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:28:52.888694+00
4873fc24-bbe4-48f4-9825-9d910dd8e29a	4a70f6b7-a0af-4502-b3d4-908ead3d0edd	\N	created	discussion	\N	Discussion created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:19:08.639951+00
decaf1a0-6ed4-4f34-bef0-75156ca6e9af	4a70f6b7-a0af-4502-b3d4-908ead3d0edd	9f63c583-79ad-4ddf-bdcd-adb276fca8ca	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:19:37.98646+00
0a28d217-aabb-4659-8d3b-77c486887f1f	4a70f6b7-a0af-4502-b3d4-908ead3d0edd	1c440085-3c96-4c67-9ee1-fc71a1656839	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:19:57.242852+00
1076489b-6e33-4f56-a7d2-f5ccebf351a8	4a70f6b7-a0af-4502-b3d4-908ead3d0edd	1c440085-3c96-4c67-9ee1-fc71a1656839	updated	status	in-progress	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:20:07.541505+00
0380602e-4c70-438e-995f-22c988453019	4a70f6b7-a0af-4502-b3d4-908ead3d0edd	9f63c583-79ad-4ddf-bdcd-adb276fca8ca	updated	status	open	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:20:07.970037+00
494433a4-7db9-4f22-bb7c-f5ddb120d86c	35e08024-6cc7-4a0a-8ed7-20ffd361b6c7	\N	created	discussion	\N	Discussion created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:33:45.880935+00
14d2a877-e7be-4440-aabc-9615e81538c9	35e08024-6cc7-4a0a-8ed7-20ffd361b6c7	b2a0c082-e81e-4b38-9546-998237fa91c6	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:34:14.310125+00
a2622cde-8270-4da0-94b9-a0429c07e818	35e08024-6cc7-4a0a-8ed7-20ffd361b6c7	474fd144-9739-48b9-8247-d950e8fe35e4	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:34:42.902617+00
ce86a991-34b7-4cb3-93a3-23a534405c3d	35e08024-6cc7-4a0a-8ed7-20ffd361b6c7	474fd144-9739-48b9-8247-d950e8fe35e4	updated	status	open	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:35:02.173227+00
939c1812-ddda-4280-8805-30ff74545ea1	35e08024-6cc7-4pg_dump: processing data for table "public.iteration_weeks"
pg_dump: dumping contents of table "public.iteration_weeks"
a0a-8ed7-20ffd361b6c7	b2a0c082-e81e-4b38-9546-998237fa91c6	updated	status	open	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:35:06.584288+00
f4daf0a5-4849-4cd6-9d53-9381a255fde7	49be048e-26a3-4c18-88fe-66952b76964a	\N	created	discussion	\N	Discussion created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:26:15.685697+00
4879cab7-f271-4fc1-8cda-d507fc7c8a4f	49be048e-26a3-4c18-88fe-66952b76964a	2365e78d-efb9-4284-910b-3d8e753e32ee	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:26:59.378079+00
79a8e94d-ca29-4e3e-a0b5-f21bd174aa44	49be048e-26a3-4c18-88fe-66952b76964a	2365e78d-efb9-4284-910b-3d8e753e32ee	updated	status	open	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:27:06.043068+00
b8beee43-44bf-40a2-9408-cf446d30c4ed	f43391dc-e187-4d26-a52e-d5ea13611309	\N	created	discussion	\N	Discussion created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:24:49.92324+00
62ba0004-d616-4d18-b9f8-a84ee60c2214	f43391dc-e187-4d26-a52e-d5ea13611309	58a95a52-809d-44ec-a80d-7c0efd88469a	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:25:10.834216+00
1533482f-8f8b-4084-908b-eefcb10213be	f43391dc-e187-4d26-a52e-d5ea13611309	58a95a52-809d-44ec-a80d-7c0efd88469a	updated	status	open	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:25:38.798099+00
8158bd49-9ec9-4520-a8ab-839ed412a184	bd7a8a93-61c7-4120-b484-02eb5dd259a8	\N	created	discussion	\N	Discussion created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:27:44.147867+00
a0f41991-bf0a-437c-baff-6bc45507211a	bd7a8a93-61c7-4120-b484-02eb5dd259a8	1b520723-0cb7-405f-9cd4-c513b2c5bbea	created	action_item	\N	Action item created	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:28:26.055459+00
6d9fec85-7864-44aa-95ae-f86635ccb497	bd7a8a93-61c7-4120-b484-02eb5dd259a8	1b520723-0cb7-405f-9cd4-c513b2c5bbea	updated	status	in-progress	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:28:35.988359+00
\.


--
-- TOC entry 3967 (class 0 OID 123003)
-- Dependencies: 225
-- Data for Name: iteration_weeks; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.iteration_weeks (id, iteration_id, week_index, week_start, week_end, created_at, updated_at) FROM stdin;
62d2c351-888b-46d4-8dd8-b2e9108503bd	7e745b9b-6e75-4616-9df6-d51fb669738e	1	2025-09-09	2025-09-15	2025-09-07 18:32:29.045533+00	2025-09-07 18:32:29.045533+00
e66b42d0-96ac-4b3c-811b-7e0e8a842671	7e745b9b-6e75-4616-9df6-d51fb669738e	2	2025-09-16	2025-09-22	2025-09-07 18:32:29.045533+00	2025-09-07 18:32:29.045533+00
ecccf92a-5c85-45d0-90c6-258e72fcb897	7e745b9b-6e75-4616-9df6-d51fb669738e	3	2025-09-23	2025-09-23	2025-09-07 18:32:29.045533+00	2025-09-07 18:32:29.045533+00
b7beeffe-3a9c-4641-bfc8-464e1f93203f	2de9c56f-6bc6-4db6-908c-ef319ea43bd7	1	2025-09-09	2025-09-15	2025-09-08 16:22:38.008403+00	2025-09-08 16:22:38.008403+00
517712a0-8f7b-4c6f-a68d-510519982f8e	2de9c56f-6bc6-4db6-908c-ef319ea43bd7	2	2025-09-16	2025-09-22	2025-09-08 16:22:38.008403+00	2025-09-08 16:22:38.008403+00
c0f2ee6e-812a-4116-98a5-4f308811be02	2de9c56f-6bc6-4db6-908c-ef319ea43bd7	3	2025-09-23	2025-09-23	2025-09-08 16:22:38.008403+00	2025-09-08 16:22:38.008403+00
4753ffa2-e1cb-4c13-9f7b-902eccbe8ad5	7a147c51-9e58-4822-956f-2148015882c9	1	2025-09-18	2025-09-24	2025-09-11 03:59:24.054873+00	2025-09-11 03:59:24.054873+00
636bdcc7-3ade-41d3-b427-e1ac5dd7eea3	7a147c51-9e58-4822-956f-2148015882c9	2	2025-09-25	2025-09-25	2025-09-11 03:59:24.054873+00	2025-09-11 03:59:24.054873+00
b35f64c7-7f77-4962-8a52-87b3dac9da7f	e900bd14-dcdd-4fbf-8854-95b94a4fcee7	1	2025-09-11	2025-09-17	2025-09-11 06:37:20.362262+00	2025-09-11 06:37:20.362262+00
5da61ea3-3323-4884-b122-b777e5abbb1c	e900bd14-dcdd-4fbf-8854-95b94a4fcee7	2	2025-09-18	2025-09-24	2025-09-11 06:37:20.362262+00	2025-09-11 06:37:20.362262+00
d999247e-94bc-4135-9924-b7e159fc15c9	e900bd14-dcdd-4fbf-8854-95b94a4fcee7	3	2025-09-25	2025-09-25	2025-09-11 06:37:20.362262+00	2025-09-11 06:37:20.362262+00
27b2ffb8-eda3-4295-8248-84b6cc37efbb	7b71fce2-5bb9-4886-a716-b5e047cc6c54	1	pg_dump: processing data for table "public.iterations"
pg_dump: dumping contents of table "public.iterations"
pg_dump: processing data for table "public.jira_integrations"
pg_dump: dumping contents of table "public.jira_integrations"
2025-09-12	2025-09-18	2025-09-12 05:23:30.342746+00	2025-09-12 05:23:30.342746+00
fd3af584-2cc1-47eb-9ae5-4aa215fbd0c5	7b71fce2-5bb9-4886-a716-b5e047cc6c54	2	2025-09-19	2025-09-25	2025-09-12 05:23:30.342746+00	2025-09-12 05:23:30.342746+00
a4472330-6c05-4963-82c8-20f7bb1172a7	7b71fce2-5bb9-4886-a716-b5e047cc6c54	3	2025-09-26	2025-09-26	2025-09-12 05:23:30.342746+00	2025-09-12 05:23:30.342746+00
3d90fdc9-55fc-46cb-bd4d-170bfc5ea68c	805f3f05-8a4e-4180-bae7-833b644f01d7	1	2025-09-03	2025-09-09	2025-09-16 07:12:59.082465+00	2025-09-16 07:12:59.082465+00
c855ce08-14f1-420d-8907-24303826ef25	805f3f05-8a4e-4180-bae7-833b644f01d7	2	2025-09-10	2025-09-10	2025-09-16 07:12:59.082465+00	2025-09-16 07:12:59.082465+00
31067a04-fd97-4ee3-be74-495c3a32d49c	364cc703-70d6-4489-b552-b2e2592df99f	1	2025-09-09	2025-09-12	2025-09-16 07:18:04.535189+00	2025-09-16 07:18:04.535189+00
8c3210d7-c9fd-4d8c-8ba1-b24396816cd0	c114ba79-ad99-48a3-aaa2-04e0510cdb8c	1	2025-09-16	2025-09-19	2025-09-16 07:21:41.898499+00	2025-09-16 07:21:41.898499+00
0461b7e1-fc7c-4cb5-92db-2974f530ca77	fd860562-17b4-4fdc-9bd9-9f13f3d29a51	1	2025-01-01	2025-01-07	2025-09-16 07:26:07.286734+00	2025-09-16 07:26:07.286734+00
65030a40-39a6-4719-a7b7-2ca47b65f776	fd860562-17b4-4fdc-9bd9-9f13f3d29a51	2	2025-01-08	2025-01-14	2025-09-16 07:26:07.286734+00	2025-09-16 07:26:07.286734+00
f00b8a17-2174-4d55-bcfd-dfb284fb4a9b	cb0f865f-1868-40cc-86c2-0d19b48c9cb4	1	2025-09-17	2025-09-23	2025-09-20 05:19:36.367123+00	2025-09-20 05:19:36.367123+00
94593bde-5269-4111-a465-e57657d78ca7	cb0f865f-1868-40cc-86c2-0d19b48c9cb4	2	2025-09-24	2025-09-24	2025-09-20 05:19:36.367123+00	2025-09-20 05:19:36.367123+00
\.


--
-- TOC entry 3968 (class 0 OID 123009)
-- Dependencies: 226
-- Data for Name: iterations; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.iterations (id, project_id, team_id, name, type, start_date, end_date, weeks_count, created_by, created_at, updated_at) FROM stdin;
7e745b9b-6e75-4616-9df6-d51fb669738e	636c6d59-2c07-4e27-a789-9dd4f9db93d1	8e85eab6-9502-4959-bd81-4ca332dcd720	Iteration 1 – Prototype Design & Pilot Feedback	iteration	2025-09-09	2025-09-23	3	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:32:28.936687+00	2025-09-07 18:32:28.936687+00
2de9c56f-6bc6-4db6-908c-ef319ea43bd7	f4554466-37e2-4f52-afb7-174eafd9ac0f	8d1f91f2-b909-4240-ba19-e33f3ca1df87	Iteration Alpha	iteration	2025-09-09	2025-09-23	3	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:22:37.916618+00	2025-09-08 16:22:37.916618+00
7a147c51-9e58-4822-956f-2148015882c9	f4554466-37e2-4f52-afb7-174eafd9ac0f	8d1f91f2-b909-4240-ba19-e33f3ca1df87	Q1	iteration	2025-09-18	2025-09-25	2	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 03:59:23.946998+00	2025-09-11 03:59:23.946998+00
e900bd14-dcdd-4fbf-8854-95b94a4fcee7	c45fc909-075e-4c68-8471-14e78f438149	3e97c539-3b12-4fea-b0fb-a09583c0d33e	20025 Q1-It1	iteration	2025-09-11	2025-09-25	3	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:37:20.275418+00	2025-09-11 06:37:20.275418+00
7b71fce2-5bb9-4886-a716-b5e047cc6c54	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	81af0d12-183e-4a8e-b03b-77e5b27798d1	2024-Q1-PI	iteration	2025-09-12	2025-09-26	3	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:23:30.260232+00	2025-09-12 05:23:30.260232+00
\.


--
-- TOC entry 3969 (class 0 OID 123017)
-- Dependencies: 227
-- Data for Name: jira_integrations; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.jira_integrations (id, project_id, jira_base_url, jira_email, jira_api_token, jira_project_key, jira_project_id, enabled, sync_enabled, created_at, updated_at, auto_sync, field_mapping, last_sync, created_by) FROM stdin;
cc6b0ef4-8056-40d3-b4e2-089925a7fcec	636c6d59-2c07-4e27-a789-9dd4f9db93d1	https://ms86100.atlassian.net/	ms86100@gmail.com	ATATT3xFfGF0xhSg_L_ixEZyJAnv-DU_Vzhrs2o4tqaaq7bshoB-o_ypmgf_80MCF-hgk4eFgdU6oQKFG3I9sriWSR6ZbMPaT9B9XCeQT6yGP8cvnF82zaISZ-Ee85Tm4J4vy6JjgbIMk6LNw7WZvXRmR0DK41JLs32STqypdch2--ac2CZsMM4=2323A98F	SAG	\N	t	t	2025-09-19 14:32:57.284822+00	2025-09-20 12:16:14.335+00	f	{"statusMapping":{"todo":"To Do","in_progress":"Ipg_dump: processing data for table "public.jira_sync_history"
pg_dump: dumping contents of table "public.jira_sync_history"
n Progress","completed":"Done","blocked":"Blocked","on_hold":"On Hold"},"priorityMapping":{"low":"Low","medium":"Medium","high":"High","urgent":"Highest"},"issueType":"Task"}	2025-09-20 02:38:03.26+00	bfd6e612-f60c-49c4-b7ae-d7274930db6f
\.


--
-- TOC entry 3970 (class 0 OID 123028)
-- Dependencies: 228
-- Data for Name: jira_sync_history; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.jira_sync_history (id, project_id, task_id, jira_issue_key, sync_direction, status, sync_details, error_message, created_at, operation, sync_data, performed_by) FROM stdin;
eef64b8e-a97b-4d8a-a7d2-e732ee2d26f0	636c6d59-2c07-4e27-a789-9dd4f9db93d1	\N	SAG-1	from_jira	success	\N	\N	2025-09-19 15:07:59.233614+00	import	{"jira_issue_id":"10042","jira_summary":"Backlog1","jira_status":"To Do"}	6dc39f1e-2af3-4b78-8488-317d90f4f538
8e4506ab-0535-4241-87e7-2567e1d11362	636c6d59-2c07-4e27-a789-9dd4f9db93d1	\N	SAG-2	from_jira	success	\N	\N	2025-09-19 15:07:59.126802+00	import	{"jira_issue_id":"10043","jira_summary":"hi todo","jira_status":"To Do"}	6dc39f1e-2af3-4b78-8488-317d90f4f538
f6828a44-5713-4631-9ff9-034e863f2f23	636c6d59-2c07-4e27-a789-9dd4f9db93d1	\N	SAG-1	from_jira	success	\N	\N	2025-09-19 15:11:44.612131+00	import	{"jira_issue_id":"10042","jira_summary":"Backlog1","jira_status":"To Do"}	6dc39f1e-2af3-4b78-8488-317d90f4f538
fa35de5d-5950-4668-817a-fd2866065639	636c6d59-2c07-4e27-a789-9dd4f9db93d1	\N	SAG-2	from_jira	success	\N	\N	2025-09-19 15:11:44.503943+00	import	{"jira_issue_id":"10043","jira_summary":"hi todo","jira_status":"To Do"}	6dc39f1e-2af3-4b78-8488-317d90f4f538
bc94d986-3967-43fc-97be-c5ec0f829239	636c6d59-2c07-4e27-a789-9dd4f9db93d1	\N	SAG-1	from_jira	success	\N	\N	2025-09-19 15:12:21.571715+00	import	{"jira_issue_id":"10042","jira_summary":"Backlog1","jira_status":"To Do"}	6dc39f1e-2af3-4b78-8488-317d90f4f538
c8e3e381-9a8e-4a7a-ac12-8c3a8e86c264	636c6d59-2c07-4e27-a789-9dd4f9db93d1	\N	SAG-2	from_jira	success	\N	\N	2025-09-19 15:12:21.439378+00	import	{"jira_issue_id":"10043","jira_summary":"hi todo","jira_status":"To Do"}	6dc39f1e-2af3-4b78-8488-317d90f4f538
b0224ed1-e5d3-44b6-9c90-70c9a81ab87d	636c6d59-2c07-4e27-a789-9dd4f9db93d1	\N	SAG-2	from_jira	success	\N	\N	2025-09-19 15:15:24.132706+00	import	{"jira_issue_id":"10043","jira_summary":"hi todo","jira_status":"To Do"}	6dc39f1e-2af3-4b78-8488-317d90f4f538
ca520ca7-39ec-40b2-9b5d-f186dbcb7efc	636c6d59-2c07-4e27-a789-9dd4f9db93d1	\N	SAG-1	from_jira	success	\N	\N	2025-09-19 15:15:24.241199+00	import	{"jira_issue_id":"10042","jira_summary":"Backlog1","jira_status":"To Do"}	6dc39f1e-2af3-4b78-8488-317d90f4f538
dad85ba7-1474-4ef4-84f2-716529b77823	636c6d59-2c07-4e27-a789-9dd4f9db93d1	\N	SAG-12	to_jira	success	\N	\N	2025-09-19 15:01:17.498183+00	export	{"jira_issue_id":"10065","local_title":"Establish a compliance tracking matrix (owner: QA Manager).","local_status":"todo"}	6dc39f1e-2af3-4b78-8488-317d90f4f538
cf7c06a3-d3b7-4b7f-9a4a-85534117c2f9	636c6d59-2c07-4e27-a789-9dd4f9db93d1	\N	SAG-13	to_jira	success	\N	\N	2025-09-19 15:01:18.298309+00	export	{"jira_issue_id":"10066","local_title":"Test Replit","local_status":"todo"}	6dc39f1e-2af3-4b78-8488-317d90f4f538
56f6454e-12b3-45b7-943d-4900e0360338	636c6d59-2c07-4e27-a789-9dd4f9db93d1	\N	SAG-14	to_jira	success	\N	\N	2025-09-19 15:01:18.959438+00	export	{"jira_issue_id":"10067","local_title":"Requirements Gathering & Stakeholder Interviews","local_status":"in_progress"}	6dc39f1e-2af3-4b78-8488-317d90f4f538
343757fc-97c4-4402-bfd4-27fcafe425ee	636c6d59-2c07-4e27-a789-9dd4f9db93d1	\N	SAG-15	to_jira	success	\N	\N	2025-09-19 15:01:19.86764+00	export	{"jira_issue_id":"10068","local_title":"Test Task in Ms1","local_status":"todo"}	6dc39f1e-2af3-4b78-8488-317d90f4f538
6bfe6d76-6355-4247-a45c-bee0cb960ec7	636c6d59-2c07-4e27-a789-9dd4f9db93d1	\N	SAG-16	to_jira	success	\N	\N	2025-09-19 15:01:20.487667+00	export	{"jira_issue_id":"10069","local_title":"Allocate budget/time buffer for re-work if compliance gaps are identified.","local_status":"todo"}	6dc39f1e-2af3-4b78-8488-317d90f4f538
1afbf4ca-2df9-4b90-80a7-2b4fba7064a4pg_dump: processing data for table "public.member_weekly_availability"
pg_dump: dumping contents of table "public.member_weekly_availability"
	636c6d59-2c07-4e27-a789-9dd4f9db93d1	\N	SAG-17	to_jira	success	\N	\N	2025-09-19 15:01:21.346846+00	export	{"jira_issue_id":"10070","local_title":"Prepare gap analysis document comparing project deliverables vs EASA/FAA standards.","local_status":"todo"}	6dc39f1e-2af3-4b78-8488-317d90f4f538
df663ad0-a0d9-49ea-acbb-a648d1258504	636c6d59-2c07-4e27-a789-9dd4f9db93d1	c0bcb9ef-4994-4821-8bb9-6d5e90693fb2	SAG-18	to_jira	success	\N	\N	2025-09-19 15:40:36.548425+00	export	{"jira_issue_id":"10071","local_title":"hi todo","local_status":"todo"}	6dc39f1e-2af3-4b78-8488-317d90f4f538
\.


--
-- TOC entry 3971 (class 0 OID 123039)
-- Dependencies: 229
-- Data for Name: member_weekly_availability; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.member_weekly_availability (id, iteration_week_id, team_member_id, leaves, availability_percent, effective_capacity, created_at, updated_at, calculated_days_present, calculated_days_total, notes) FROM stdin;
5f04ba36-6522-4e4f-8227-87b1fc182469	4753ffa2-e1cb-4c13-9f7b-902eccbe8ad5	bf9bfae4-e77f-452e-8947-fcb6060e9201	0	80	0	2025-09-12 04:11:01.639667+00	2025-09-12 04:11:12.761523+00	4	5	\N
5cbebb13-3b6c-494e-885b-5d888ffc73a1	636bdcc7-3ade-41d3-b427-e1ac5dd7eea3	bf9bfae4-e77f-452e-8947-fcb6060e9201	0	100	0	2025-09-12 04:11:01.639667+00	2025-09-12 04:11:12.761523+00	5	5	\N
a822fc60-747b-4734-a961-9d27b290833a	4753ffa2-e1cb-4c13-9f7b-902eccbe8ad5	1d343068-5654-4218-93e7-002afda6f3c3	0	100	0	2025-09-12 04:11:01.639667+00	2025-09-12 04:11:12.761523+00	5	5	\N
956afaac-e42c-4117-9cf4-0cba42bb9f30	636bdcc7-3ade-41d3-b427-e1ac5dd7eea3	1d343068-5654-4218-93e7-002afda6f3c3	0	100	0	2025-09-12 04:11:01.639667+00	2025-09-12 04:11:12.761523+00	5	5	\N
4c4d79c8-835c-4b8f-9ed5-07d96ce92ed9	4753ffa2-e1cb-4c13-9f7b-902eccbe8ad5	08fd78f6-b161-4c94-bb9c-3a69b12be552	0	100	0	2025-09-12 04:11:01.639667+00	2025-09-12 04:11:12.761523+00	5	5	\N
733d2891-4f75-43e1-817d-52bed8c92635	636bdcc7-3ade-41d3-b427-e1ac5dd7eea3	08fd78f6-b161-4c94-bb9c-3a69b12be552	0	100	0	2025-09-12 04:11:01.639667+00	2025-09-12 04:11:12.761523+00	5	5	\N
aa1039f9-6bbc-4bfe-83e2-0f73829bb53d	27b2ffb8-eda3-4295-8248-84b6cc37efbb	cea646af-43b4-481f-899e-1f857d68935e	0	80	0	2025-09-12 05:24:14.277506+00	2025-09-12 05:24:14.256+00	4	5	\N
37c6f39e-e8e6-4b2a-b422-a66e22a65325	fd3af584-2cc1-47eb-9ae5-4aa215fbd0c5	cea646af-43b4-481f-899e-1f857d68935e	0	100	0	2025-09-12 05:24:14.277506+00	2025-09-12 05:24:14.256+00	5	5	\N
2a74f7f5-a690-44f1-840e-0c5914aa533f	a4472330-6c05-4963-82c8-20f7bb1172a7	cea646af-43b4-481f-899e-1f857d68935e	0	100	0	2025-09-12 05:24:14.277506+00	2025-09-12 05:24:14.256+00	5	5	\N
7f3a8a16-04f6-42f3-bb83-ef48b9124acd	27b2ffb8-eda3-4295-8248-84b6cc37efbb	9c35ed58-376e-418b-8c43-0eaca7917ae5	0	100	0	2025-09-12 05:24:14.277506+00	2025-09-12 05:24:14.256+00	5	5	\N
518710de-2e20-4492-a83e-ec7c65401de9	fd3af584-2cc1-47eb-9ae5-4aa215fbd0c5	9c35ed58-376e-418b-8c43-0eaca7917ae5	0	100	0	2025-09-12 05:24:14.277506+00	2025-09-12 05:24:14.256+00	5	5	\N
6ca9a239-89b8-4fb8-995d-43f99007dbf2	a4472330-6c05-4963-82c8-20f7bb1172a7	9c35ed58-376e-418b-8c43-0eaca7917ae5	0	100	0	2025-09-12 05:24:14.277506+00	2025-09-12 05:24:14.256+00	5	5	\N
a20c8221-4ae6-47da-8a7e-feafabb8f7c3	27b2ffb8-eda3-4295-8248-84b6cc37efbb	7b37e7c9-1acc-4da5-b26e-a2f2062b7dd6	0	60	0	2025-09-12 05:24:14.277506+00	2025-09-12 05:24:14.256+00	3	5	\N
c273b39c-d7c8-4356-bc3f-2f8661912b73	fd3af584-2cc1-47eb-9ae5-4aa215fbd0c5	7b37e7c9-1acc-4da5-b26e-a2f2062b7dd6	0	100	0	2025-09-12 05:24:14.277506+00	2025-09-12 05:24:14.256+00	5	5	\N
b9edb842-0e0a-4672-8742-b928e24bf650	a4472330-6c05-4963-82c8-20f7bb1172a7	7b37e7c9-1acc-4da5-b26e-a2f2062b7dd6	0	100	0	2025-09-12 05:24:14.277506+00	2025-09-12 05:24:14.256+00	5	5	\N
67c63a0e-badd-467d-916f-fe3c28e909f3	27b2ffb8-eda3-4295-8248-84b6cc37efbb	8df01a73-09a2-4ac4-b3bd-cc5817edceaf	0	100	0	2025-09-12 05:24:14.277506+00	2025-09-12 05:24:14.256+00	5	5	\N
27eea276-df39-4c46-8b51-762c004eef5b	fd3af584-2cc1-47eb-9ae5-4aa215fbd0c5	8df01a73-09a2-4ac4-b3bd-cc5817edceaf	0	100	0	2025-09-12 05:24:14.277506+00	2025-09-12 05:24:14.256+00	5	5	\N
pg_dump: processing data for table "public.migration_jobs"
pg_dump: dumping contents of table "public.migration_jobs"
pg_dump: processing data for table "public.milestones"
pg_dump: dumping contents of table "public.milestones"
pg_dump: processing data for table "public.module_access_audit"
pg_dump: dumping contents of table "public.module_access_audit"
1f34d3b6-7104-4e22-bf07-ec8488de3cd4	a4472330-6c05-4963-82c8-20f7bb1172a7	8df01a73-09a2-4ac4-b3bd-cc5817edceaf	0	100	0	2025-09-12 05:24:14.277506+00	2025-09-12 05:24:14.256+00	5	5	\N
\.


--
-- TOC entry 4000 (class 0 OID 147456)
-- Dependencies: 259
-- Data for Name: migration_jobs; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.migration_jobs (id, filename, file_size, status, backup_info, config, progress, error_message, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 3972 (class 0 OID 123052)
-- Dependencies: 230
-- Data for Name: milestones; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.milestones (id, project_id, name, description, due_date, status, created_at, updated_at, created_by, department_id) FROM stdin;
23637ae1-94be-4671-bb77-c6363351156e	636c6d59-2c07-4e27-a789-9dd4f9db93d1	Cockpit Modernization Design & Prototype Completion	\N	2025-12-06	planning	2025-09-07 18:12:35.695385+00	2025-09-07 18:12:35.695385+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	3af3b0f4-adca-4f11-826c-20ed36b31d46
029c0318-0ae0-4092-a988-44cbdfed136f	636c6d59-2c07-4e27-a789-9dd4f9db93d1	System Integration & Certification Readiness	\N	2025-12-06	planning	2025-09-07 18:12:35.695385+00	2025-09-07 18:12:35.695385+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	3af3b0f4-adca-4f11-826c-20ed36b31d46
7f6cb97b-fe0d-449a-b0a7-9c53b6ad3f9d	636c6d59-2c07-4e27-a789-9dd4f9db93d1	G3	\N	2025-09-30	planning	2025-09-20 06:08:42.741904+00	2025-09-20 06:08:42.741904+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N
3afe9c43-9574-4415-b6b8-99b0bfdd893c	90b82ce6-0a59-4527-9cdc-3cc2118b2837	Milestone 1		2025-12-19	planning	2025-09-20 11:58:06.469981+00	2025-09-20 11:58:06.469981+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N
\.


--
-- TOC entry 3973 (class 0 OID 123061)
-- Dependencies: 231
-- Data for Name: module_access_audit; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.module_access_audit (id, user_id, project_id, module, access_type, access_level, granted_by, "timestamp", metadata) FROM stdin;
a8062dfe-7fcb-4519-a984-3bbaa9a6f392	6dc39f1e-2af3-4b78-8488-317d90f4f538	f42f8463-7779-4439-9894-c237394ba57b	retrospectives	accessed	read	\N	2025-08-30 13:44:35.518156+00	{}
b5e6e4bc-5bdd-4223-89d9-675d4963aa75	6dc39f1e-2af3-4b78-8488-317d90f4f538	f42f8463-7779-4439-9894-c237394ba57b	roadmap	accessed	read	\N	2025-08-30 13:44:36.465264+00	{}
cd404c40-343b-4d89-a546-878b388ca618	6dc39f1e-2af3-4b78-8488-317d90f4f538	2d4540b1-25cd-4424-84fe-ba343a042eeb	roadmap	accessed	read	\N	2025-09-05 04:44:47.304672+00	{}
d85f2fb3-c947-4d21-b262-955e90d3dc3d	6dc39f1e-2af3-4b78-8488-317d90f4f538	2d4540b1-25cd-4424-84fe-ba343a042eeb	roadmap	accessed	read	\N	2025-09-05 05:13:10.252167+00	{}
cdb36e31-fb45-4c41-91b0-55cdb412facb	6dc39f1e-2af3-4b78-8488-317d90f4f538	2d4540b1-25cd-4424-84fe-ba343a042eeb	roadmap	accessed	read	\N	2025-09-05 05:26:05.029466+00	{}
c6a009e2-25f3-4936-a73e-234ce02650d4	6dc39f1e-2af3-4b78-8488-317d90f4f538	2d4540b1-25cd-4424-84fe-ba343a042eeb	roadmap	accessed	read	\N	2025-09-05 06:18:18.787137+00	{}
5494c7b0-e199-4d9d-ac29-bd9b342f616e	6dc39f1e-2af3-4b78-8488-317d90f4f538	2d4540b1-25cd-4424-84fe-ba343a042eeb	retrospectives	accessed	read	\N	2025-09-05 06:18:23.780548+00	{}
4639b16a-6cfb-4207-b573-8b07000a6b05	6dc39f1e-2af3-4b78-8488-317d90f4f538	2d4540b1-25cd-4424-84fe-ba343a042eeb	overview	accessed	read	\N	2025-09-05 06:22:15.784704+00	{}
225edb22-175a-422b-ae8a-0c1fd3e2a3be	6dc39f1e-2af3-4b78-8488-317d90f4f538	2d4540b1-25cd-4424-84fe-ba343a042eeb	roadmap	accessed	read	\N	2025-09-05 10:46:38.729594+00	{}
a319a66c-64b3-48eb-9466-a9eb972a7123	6dc39f1e-2af3-4b78-8488-317d90f4f538	2d4540b1-25cd-4424-84fe-ba343a042eeb	team_capacity	accessed	read	\N	2025-09-05 10:46:55.046973+00	{}
178693a3-5bbc-4638-9df0-9195b3e776c2	6dc39f1e-2af3-4b78-8488-317d90f4f538	2d4540b1-25cd-4424-84fe-ba343a042eeb	team_capacity	accessed	read	\N	2025-09-05 10:47:22.006307+00	{}
9b40113f-4d8a-40e5-914a-936e27437c58	6dc39f1e-2af3-4b78-8488-317d90f4f538	2d4540b1-25cd-4424-84fe-ba343a042eeb	team_capacity	accessed	read	\N	2025-09-05 10:49:01.849238+00	{}
24db97ee-2f49-4f76-b64e-6d6113aae02a	6dc39f1e-2af3-4b78-8488-317d90f4f538	2d4540b1-25cd-4424-84fe-ba343a042eeb	team_capacity	accessed	read	\N	2025-09-05 10:51:38.393119+00	{}
7ccb46e4-f827-4f74-acbe-fd75a777060c	6dc39f1e-2af3-4b78-8488-317d90f4f538	2d4540b1-25cd-4424-84fe-ba343a042eeb	team_capacity	accessed	read	\N	2025-09-05 10:55:16.117303+00	{}
4847b28f-cb39-426e-ac8d-e44dfc70f7bd	6dc39f1e-2af3-4b78-8488-317d90f4f538	2d4540b1-25cd-4424-84fe-ba343a042eeb	team_capacity	accessed	read	\N	2025-09-05 10:59:59.70967+00	{}
6049dd3c-a7b8-42f4-ba30-203e38143bfd	6dc39f1e-2af3-4b78-8488-317d90f4f538	2d4540b1-25cd-4424-84fe-ba343a042eeb	team_capacity	accessed	read	\N	2025-09-05 11:03:22.108567+00	{}
eaf9c900-6cf3-4869-8a35-5c4978131f9c	6dc39f1e-2af3-4b78-8488-317d90f4f538	2d4540b1-25cd-4424-84fe-ba343a042eeb	team_capacity	accessed	read	\N	2025-09-05 11:04:24.098474+00	{}
615453ae-e774-465d-bbad-adab5d35b8e6	6dc39f1e-2af3-4b78-8488-317d90f4f538	67c23315-401b-4c4d-9992-5bc3424e824a	overview	accessed	read	\N	2025-09-07 13:55:24.554871+00	{}
df3d30a0-498f-4d1d-be7f-1966f6f4f3c8	6dc39f1e-2af3-4b78-8488-317d90f4f538	cd271252-4110-4493-b79d-d202ef88e824	roadmap	accessed	read	\N	2025-09-07 13:57:44.265258+00	{}
b1386d99-8d8a-48e2-a8f0-5a5f347f5f5e	6dc39f1e-2af3-4b78-8488-317d90f4f538	cd271252-4110-4493-b79d-d202ef88e824	tasks_milestones	accessed	read	\N	2025-09-07 13:57:47.429944+00	{}
0179e675-748b-4fe1-8c65-74185bcf0bee	6dc39f1e-2af3-4b78-8488-317d90f4f538	cd271252-4110-4493-b79d-d202ef88e824	tasks_milestones	accessed	read	\N	2025-09-07 14:28:48.508802+00	{}
d148e425-1955-489f-a6e7-c436c599200d	6dc39f1e-2af3-4b78-8488-317d90f4f538	cd271252-4110-4493-b79d-d202ef88e824	roadmap	accessed	read	\N	2025-09-07 14:29:09.716505+00	{}
b07cde5e-bb6b-4073-b206-b352d72861cb	6dc39f1e-2af3-4b78-8488-317d90f4f538	cd271252-4110-4493-b79d-d202ef88e824	overview	accessed	read	\N	2025-09-07 14:29:15.682522+00	{}
062ca671-9d32-443c-9f9f-f8848578916a	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	roadmap	accessed	read	\N	2025-09-07 14:33:03.937548+00	{}
8ca87c2e-7c92-431b-8b5c-7d152d15449b	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	tasks_milestones	accessed	read	\N	2025-09-07 14:33:10.137042+00	{}
d7cb8539-6ad3-4b6a-be3d-c4acc44899e3	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	tasks_milestones	accessed	read	\N	2025-09-07 14:40:03.500399+00	{}
aabd3b6b-06db-4010-8611-80971a7c7969	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 14:40:13.121822+00	{}
d8b9fee3-1873-46db-8e1f-3353ac3eb922	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 14:40:18.856391+00	{}
d3e5f391-1554-4baa-9556-9b75efb80fe9	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	risk_register	accessed	read	\N	2025-09-07 14:40:37.16398+00	{}
b8dae264-cd70-45c3-b819-37a2af1ca214	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 14:40:41.271202+00	{}
0a7ec4f9-f710-474f-afed-134c1aa7d532	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 14:40:55.885003+00	{}
2f435e89-1db7-4906-b89f-5a181cdc7076	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 14:42:07.639753+00	{}
c907e1fd-5776-4567-9432-a0a1d1069532	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	budget	accessed	read	\N	2025-09-07 14:43:33.589699+00	{}
83620070-7d35-4dce-b1e8-e955bb863085	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 14:43:36.371519+00	{}
6d04f23c-be60-4e1f-82bd-723293b3f015	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	budget	accessed	read	\N	2025-09-07 14:43:41.167137+00	{}
3a397fc6-8c66-44fb-995c-9de02fc23b11	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	budget	accessed	read	\N	2025-09-07 14:54:09.414276+00	{}
613744de-9159-4ce3-a1c2-6e6bc51cc79e	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 14:54:50.252602+00	{}
78f7d5e5-9041-4abe-a5e7-328dc4da73d1	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 14:55:18.624626+00	{}
395db8f0-8883-4056-ae1c-5b6b1571a483	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 14:55:38.771991+00	{}
e6c0853c-d36f-448c-8dd4-a1e79cd5610b	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 14:55:57.967327+00	{}
1370eda0-db99-4f9d-9e26-af394bf3d9bd	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 14:56:05.782237+00	{}
2900495b-87fe-428b-a2ea-31747b5bc86b	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 14:56:30.010743+00	{}
ce96399a-19bf-4165-a1b5-6605a202f2dd	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 14:56:30.498906+00	{}
3b8ae504-9ce4-4675-9b55-3077286fa122	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 14:58:02.852968+00	{}
67f60d02-9dc2-4b7e-aaa2-63f8bec4b8ba	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 14:58:26.250786+00	{}
379d145b-71d2-4608-9913-a31276fc3102	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:00:08.931268+00	{}
f6304e42-16be-4e66-908d-f76ed6fd762c	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:00:18.945205+00	{}
7419be54-0581-4134-9fc8-55538067e9ec	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:00:54.618147+00	{}
7600d17e-7c8b-42fa-b82d-9b64116ba85a	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:01:10.656249+00	{}
f9aa1a7b-5a7b-4e7f-a3ac-f49620cb8b53	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:01:15.170348+00	{}
42af054d-706c-4e39-9225-d5779fb88052	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:01:58.912816+00	{}
dd04719f-6b13-44ba-9124-85f1272f1c15	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	roadmap	accessed	read	\N	2025-09-07 15:02:07.720186+00	{}
454e7d22-00cb-4ed4-a63f-8ec8f343416b	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:02:08.997804+00	{}
17dee9e8-c52f-44e5-8ee2-992de4c2f274	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	overview	accessed	read	\N	2025-09-07 15:02:13.191585+00	{}
9a2335eb-d5c5-4a8c-8f8f-0da18468e622	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:02:25.453179+00	{}
887f1521-5629-43ad-b4d9-09330b05a02d	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	risk_register	accessed	read	\N	2025-09-07 15:02:28.23092+00	{}
25b260c7-b1d3-449d-86bc-f39efbc46733	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	discussions	accessed	read	\N	2025-09-07 15:02:41.407482+00	{}
bdb91d82-986f-4f80-91a2-18c5a8fb47fe	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	task_backlog	accessed	read	\N	2025-09-07 15:03:06.253914+00	{}
9caffac2-d1d5-4445-acbe-a9655370fc84	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 15:03:17.943752+00	{}
c9e5a347-ae83-4037-8ac1-13b4d3096f39	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:04:28.593868+00	{}
59f51374-dbca-42cf-9d68-750e06d11afa	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	task_backlog	accessed	read	\N	2025-09-07 15:04:31.335932+00	{}
d6d792a3-aa50-489b-9c2d-d889b3434a03	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	discussions	accessed	read	\N	2025-09-07 15:04:35.744401+00	{}
f5aceaca-4ca6-4da5-91b6-d5460292664b	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:05:33.254772+00	{}
b7dc225b-d6a9-4dd5-8b1e-ebbee17f2a77	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:06:59.123425+00	{}
d2564716-d513-40ee-a73d-9acf883b456a	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:07:10.805357+00	{}
0d40f4b4-08a5-4236-90cb-991ca0cfb865	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:07:12.83758+00	{}
07cd10f7-bf15-4ce9-aa5b-5e27d85a4f3a	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:07:19.57528+00	{}
e96b5d08-e16f-4265-92e3-53ffc13d5e80	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:07:27.098329+00	{}
e82ed2bb-0f29-477e-b147-21bf6d2f2e6b	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:07:30.909264+00	{}
bda6f22c-135f-4007-b165-2bd10b238435	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:07:35.07947+00	{}
953cd662-e6ac-4163-909b-b616ef7d3963	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 15:07:58.547379+00	{}
75406450-1224-49d9-964f-5be3ce52237c	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:07:22.620205+00	{}
1d604c2e-7a6c-41b8-bf10-c5c2201529bb	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	discussions	accessed	read	\N	2025-09-07 15:07:47.037614+00	{}
14b48092-8371-4054-92ae-45e85987bf73	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:11:37.262961+00	{}
2eb3f8ce-5b44-412a-98f4-46f7bef20e22	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:11:47.345066+00	{}
0f2dbb33-510a-424e-8f0c-16303105d4b9	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:11:50.045833+00	{}
2fb6382c-e5db-4f31-a8db-ad22d98c9fcc	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:14:15.951117+00	{}
42cf74f3-083c-4d18-acae-9c10d53a2e31	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:14:26.157332+00	{}
eab58c60-aa29-4daa-a97f-a21f9b64b8e9	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:14:26.301625+00	{}
87f37699-56ca-4275-a994-77f0b9711df4	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:14:34.374966+00	{}
35fd47ad-f650-4ac0-9594-1c57642b1cd5	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:14:37.31628+00	{}
53d17aac-ef9b-457b-9aae-11d5fcb19b2e	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:14:41.171758+00	{}
4e2868c6-5c1f-4c9c-b8aa-52e246e83eaa	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:14:46.024371+00	{}
91036fe3-08da-41bc-9eb9-bee95e42f0aa	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:16:09.319337+00	{}
9214c6a4-403e-4148-aa3b-7afbaa58caec	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:16:22.612539+00	{}
b63e82e9-e5f9-4682-97c9-2f7f6f31ea8e	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:16:55.280274+00	{}
0a6c825d-e75a-4107-b923-63b6d397182a	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:16:56.508462+00	{}
64a7adb5-4f98-45e8-bc02-29585c8b991e	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:19:31.767944+00	{}
7913e348-0183-43b5-b10a-8bfaaa7f6d01	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 15:19:43.477904+00	{}
a7d36e76-9fb4-4b5b-a9d6-ba56d3101326	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:23:27.495707+00	{}
33a2ec39-8d2a-4206-aedb-faa8c25f9713	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:23:37.961473+00	{}
9ddb9ecf-7d13-44d0-9884-7ad73bbd27d4	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 15:23:47.927771+00	{}
fd6d134c-3aeb-4dd1-a213-4e16a9c27fa7	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:23:52.70723+00	{}
edc3392b-9907-4d6c-91ec-72cfd4947a8f	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:24:18.164551+00	{}
25e88777-5da9-44a9-9fe6-d435081ee1dc	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:27:29.187128+00	{}
5787a961-336c-49b3-9d46-7737c2c1a3da	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	overview	accessed	read	\N	2025-09-07 15:33:47.717898+00	{}
807acd5d-c602-4158-8ee0-8f872da85a82	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:34:43.960618+00	{}
86b50c2e-c4f1-4500-8dde-b362f722a807	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	overview	accessed	read	\N	2025-09-07 15:42:05.557136+00	{}
447bc7e1-6032-462f-9ee0-3aa252767abb	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	budget	accessed	read	\N	2025-09-07 15:45:03.52889+00	{}
5e4af2a9-6d31-42bb-ac69-167f94203263	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:46:53.805574+00	{}
7e3ecdc9-c8c2-473f-b82d-691e8ee6b69d	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:47:00.641157+00	{}
fe6309b6-4ef3-4810-ba21-3ee0d452887f	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:48:12.204938+00	{}
158c91e3-8f58-4232-99a8-de0666fe876b	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:50:15.41063+00	{}
2a5f1b97-5f56-44a5-8215-60b46460d1da	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	overview	accessed	read	\N	2025-09-07 15:50:40.028071+00	{}
8217ed3b-fe0a-4709-85f4-02877a18c5db	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:53:26.071974+00	{}
7efd8875-b717-4e2c-a9de-5fc1e6668a46	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	budget	accessed	read	\N	2025-09-07 15:54:10.018389+00	{}
cd87b7fe-9cb9-4fd3-a0a0-3f9cccf72851	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	budget	accessed	read	\N	2025-09-07 15:54:30.188049+00	{}
d6d4200a-729f-4e97-bda1-97650a3f4c17	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	roadmap	accessed	read	\N	2025-09-07 15:55:04.22101+00	{}
5002c706-95ff-4473-b7ef-28fdb1e75ae9	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	tasks_milestones	accessed	read	\N	2025-09-07 15:55:08.316754+00	{}
ee3c236f-dec6-4d2a-b5df-9db903e812a5	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	roadmap	accessed	read	\N	2025-09-07 15:55:13.869304+00	{}
f483fb96-434e-4e05-a5d3-208f27de2c7c	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	kanban	accessed	write	\N	2025-09-07 15:55:17.694523+00	{}
803179fc-1dcc-4716-8e7d-8e34aae7613b	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 15:55:25.486325+00	{}
92c0de58-6ae4-4409-99b0-dd820cfe298d	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	risk_register	accessed	read	\N	2025-09-07 15:55:29.49519+00	{}
d22e2e3f-431b-49c9-940e-cac51af42aab	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	discussions	accessed	read	\N	2025-09-07 15:55:33.029794+00	{}
83cc4769-e9f8-45f7-884b-1e10c7492399	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 16:02:28.381907+00	{}
d3e53333-3896-41c5-87b4-93c484246dd4	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	overview	accessed	read	\N	2025-09-07 16:02:31.877187+00	{}
fe3761ec-ae0c-4b72-9d1d-25a69483e7c2	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 16:05:53.489555+00	{}
ecb2b169-5802-4470-a836-380392cfe944	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	overview	accessed	read	\N	2025-09-07 16:08:56.399884+00	{}
99db6454-9637-4063-ad8b-a12e41ab535a	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	overview	accessed	read	\N	2025-09-07 16:09:15.712136+00	{}
e95a61b2-ec08-4d11-a58c-0f4d3e72e1b6	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	budget	accessed	read	\N	2025-09-07 16:10:12.208732+00	{}
37cdd7f9-bbd5-41e8-aa8f-8d931e2375d2	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	roadmap	accessed	read	\N	2025-09-07 16:10:22.321034+00	{}
05c5745e-6f91-4954-8edf-8bf5d734ad1d	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	kanban	accessed	write	\N	2025-09-07 16:10:27.85728+00	{}
c76f676a-4ac0-4939-a8b2-e24b3ca4a4ff	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	tasks_milestones	accessed	read	\N	2025-09-07 16:10:36.613973+00	{}
a2635fe6-05c7-4ec3-8b19-f5b04b5a368d	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 16:10:41.276732+00	{}
f2bca427-025c-4add-aa7e-860ff0921542	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	risk_register	accessed	read	\N	2025-09-07 16:10:45.303494+00	{}
b6bb9b92-4df9-463f-a26a-e64517198a97	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	overview	accessed	read	\N	2025-09-07 16:10:47.423849+00	{}
0dd624f4-e82d-4893-b065-195efa24255e	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	overview	accessed	read	\N	2025-09-07 16:11:43.100181+00	{}
49808625-7bd8-4d60-a436-ade8f6b6e3bd	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	budget	accessed	read	\N	2025-09-07 16:11:45.331389+00	{}
5cd13e57-be80-4b7e-bac8-1273401495ce	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	tasks_milestones	accessed	read	\N	2025-09-07 16:11:49.329668+00	{}
6f9ce622-bf5f-4882-b392-692e04031742	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	roadmap	accessed	read	\N	2025-09-07 16:11:51.44891+00	{}
a2356553-3f19-4ee6-bdfd-8a0d8092233d	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	kanban	accessed	write	\N	2025-09-07 16:11:53.942283+00	{}
5d028fa3-4868-4b73-8ab2-cd9cfa48392d	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 16:11:57.337444+00	{}
4bfc94db-5cca-47c5-aac6-29ec165b78af	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	risk_register	accessed	read	\N	2025-09-07 16:12:01.59753+00	{}
92c112e9-77a8-4276-af74-13639e3379db	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	discussions	accessed	read	\N	2025-09-07 16:12:05.07444+00	{}
19e6b4de-7e6d-476e-ba83-8274716e1e17	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	task_backlog	accessed	read	\N	2025-09-07 16:12:06.269819+00	{}
474f3862-563d-4a58-b08d-a8c513a90361	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 16:12:07.790484+00	{}
1ef393ac-578d-43e0-a9ae-1fcafcd016c6	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	retrospectives	accessed	read	\N	2025-09-07 16:12:08.611473+00	{}
e6ab25ed-dbe3-477a-8c19-993df5306b1e	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	overview	accessed	read	\N	2025-09-07 16:12:11.213605+00	{}
6e8625ff-f18f-4f7c-9bdd-0a81d0b5f7fc	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	budget	accessed	read	\N	2025-09-07 16:12:28.64904+00	{}
0aba97fa-e8d3-4c74-bfa7-2a21f99dc78e	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	overview	accessed	read	\N	2025-09-07 16:23:39.974103+00	{}
d1becb29-ee6f-4e6f-8afc-d11fe68e870c	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	budget	accessed	read	\N	2025-09-07 16:25:03.236602+00	{}
7bea795f-2d27-4013-8f3b-53f716bf7595	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	tasks_milestones	accessed	read	\N	2025-09-07 16:26:11.774611+00	{}
a207ac85-1955-43b4-beb3-3d40def6d5a8	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	kanban	accessed	write	\N	2025-09-07 16:26:50.315804+00	{}
2ae73a6e-e5e7-46b7-95f2-7af7e9707783	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	stakeholders	accessed	read	\N	2025-09-07 16:27:09.445135+00	{}
7342c863-fcfd-4d38-bdc3-a996611bb94a	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	overview	accessed	read	\N	2025-09-07 16:27:25.564371+00	{}
ee2e5a8c-13ba-4343-91ba-201892fccace	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	risk_register	accessed	read	\N	2025-09-07 16:27:27.213177+00	{}
db7a71d9-92f8-4ff0-a9e1-b616329ce177	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	discussions	accessed	read	\N	2025-09-07 16:28:24.314354+00	{}
66edbe3e-5420-4adf-89dd-28660f64126f	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	task_backlog	accessed	read	\N	2025-09-07 16:29:13.553003+00	{}
507513ae-55be-4217-8520-c60165eed856	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 16:29:27.37784+00	{}
e54b43c9-cd38-4a69-ab5b-2bec4ee86faf	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	budget	accessed	read	\N	2025-09-07 16:31:47.801244+00	{}
a9503dce-c851-4311-be41-c4fc3ed4dc50	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	retrospectives	accessed	read	\N	2025-09-07 16:33:08.606819+00	{}
75733414-59e6-430b-849b-7858d3613922	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	budget	accessed	read	\N	2025-09-07 16:33:10.199535+00	{}
674eddfc-dcc1-491b-8c48-3f9b4f3ff06a	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 16:33:51.405628+00	{}
c799a89b-0254-46aa-a682-afa530dc4100	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	retrospectives	accessed	read	\N	2025-09-07 16:33:52.191732+00	{}
34870c1e-1337-4206-bed2-71bdde6872c8	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	risk_register	accessed	read	\N	2025-09-07 16:33:59.519133+00	{}
a85fe78f-4265-4d3e-94fb-33e4c006b039	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	retrospectives	accessed	read	\N	2025-09-07 16:34:02.16445+00	{}
84769d7f-19be-4f82-b220-81beaf3c202c	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	task_backlog	accessed	read	\N	2025-09-07 16:34:14.892081+00	{}
5aa8a6cf-f249-4fe9-aa50-d4ee3e000828	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	budget	accessed	read	\N	2025-09-07 16:34:51.118601+00	{}
57f2b387-9148-4d96-ac1b-41a9bc92db85	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	budget	accessed	read	\N	2025-09-07 16:37:40.768195+00	{}
c59f64b8-06a5-4be0-a956-2b8f0b502a33	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 16:37:43.729734+00	{}
6f854fda-5e68-4296-b42b-be7cdb947bac	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 16:39:38.525187+00	{}
b95fe9d4-015f-4fa3-81b2-9959501087af	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 16:43:12.184523+00	{}
3fb50257-4429-4687-b5f8-7bb171a16204	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 16:52:47.655955+00	{}
5ac20e19-1cc0-46b7-ab79-dd143c093c3b	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 16:54:03.406045+00	{}
31ab836b-d891-4141-9a95-e3c10950006a	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 16:54:24.76613+00	{}
a1ed5b50-c717-45e3-bed0-72cb1669b2af	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	tasks_milestones	accessed	read	\N	2025-09-07 16:56:06.988092+00	{}
4a7ff921-b175-4470-9ede-87ddb06a4a5b	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 16:57:14.467827+00	{}
7dc68995-3f7d-4ce5-ab8d-60f640786506	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 16:57:51.304307+00	{}
c1857928-2eeb-4a7a-aaef-ae0687e6107f	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 17:01:23.993432+00	{}
305ad1e3-542f-4c26-84e8-d6a1a4633db2	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 17:02:01.650964+00	{}
00e7b6ea-8f38-4ca2-9cfd-ad052a360635	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 17:02:22.580226+00	{}
59bccef4-cce3-4c4d-9739-4a3d9a81cb7a	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	tasks_milestones	accessed	read	\N	2025-09-07 17:03:56.835843+00	{}
ea163db7-4a2c-4845-ae23-0265231f4bf1	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 17:06:49.344629+00	{}
83a1af01-91a0-4a30-88cf-e4c12f930a8e	6dc39f1e-2af3-4b78-8488-317d90f4f538	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	team_capacity	accessed	read	\N	2025-09-07 17:07:00.578184+00	{}
3825297a-9b27-4d84-92ce-2a2d8bad35f1	6dc39f1e-2af3-4b78-8488-317d90f4f538	c42b25ec-0e4f-41ed-9f0e-749d893170a9	tasks_milestones	accessed	read	\N	2025-09-07 17:31:34.917237+00	{}
0941437f-955a-4db4-9b32-e4a090459214	6dc39f1e-2af3-4b78-8488-317d90f4f538	c42b25ec-0e4f-41ed-9f0e-749d893170a9	roadmap	accessed	read	\N	2025-09-07 17:31:36.270906+00	{}
398b5b58-45b7-4d5b-be02-fad2b6b3e9fc	6dc39f1e-2af3-4b78-8488-317d90f4f538	c42b25ec-0e4f-41ed-9f0e-749d893170a9	overview	accessed	read	\N	2025-09-07 17:31:45.096248+00	{}
d048a2b9-29dd-4b93-84fa-13317ead8f95	6dc39f1e-2af3-4b78-8488-317d90f4f538	2f6c090a-7905-4282-be1e-d0ee5af4bfab	budget	accessed	read	\N	2025-09-07 17:32:09.823506+00	{}
6fe5ed15-33c5-4109-a89c-f732150b9573	6dc39f1e-2af3-4b78-8488-317d90f4f538	2f6c090a-7905-4282-be1e-d0ee5af4bfab	stakeholders	accessed	read	\N	2025-09-07 17:32:16.001105+00	{}
220fc4be-a4e0-4e25-a981-4ffea3305e83	6dc39f1e-2af3-4b78-8488-317d90f4f538	2f6c090a-7905-4282-be1e-d0ee5af4bfab	risk_register	accessed	read	\N	2025-09-07 17:32:18.48381+00	{}
8f6e48e9-b24f-4c55-966f-fb524398191e	6dc39f1e-2af3-4b78-8488-317d90f4f538	2f6c090a-7905-4282-be1e-d0ee5af4bfab	discussions	accessed	read	\N	2025-09-07 17:32:20.13738+00	{}
69896b3c-ce84-42c5-b395-be1a40a84389	6dc39f1e-2af3-4b78-8488-317d90f4f538	2f6c090a-7905-4282-be1e-d0ee5af4bfab	tasks_milestones	accessed	read	\N	2025-09-07 17:32:23.449175+00	{}
684c7629-0c88-4c24-9f24-875dbf1b151a	6dc39f1e-2af3-4b78-8488-317d90f4f538	2f6c090a-7905-4282-be1e-d0ee5af4bfab	overview	accessed	read	\N	2025-09-07 17:32:27.940856+00	{}
8fcfce79-6150-4fb6-a928-ef0b30f3dca4	6dc39f1e-2af3-4b78-8488-317d90f4f538	45c4b68e-6741-437c-b204-72f3252e3ba6	tasks_milestones	accessed	read	\N	2025-09-07 18:06:12.504114+00	{}
ff99128a-b561-4806-9ff9-25cca7fe44c5	6dc39f1e-2af3-4b78-8488-317d90f4f538	45c4b68e-6741-437c-b204-72f3252e3ba6	roadmap	accessed	read	\N	2025-09-07 18:06:13.508497+00	{}
d4706473-29c5-4446-a81c-a1bcbf26bb73	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	budget	accessed	read	\N	2025-09-07 18:13:13.304888+00	{}
2101c6af-a27a-447b-9c1c-bff4bd1341b7	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	tasks_milestones	accessed	read	\N	2025-09-07 18:16:59.294858+00	{}
7ba2f202-0a85-42b5-a933-fe811a8e87ad	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	roadmap	accessed	read	\N	2025-09-07 18:17:01.353358+00	{}
c86ce1b1-7b70-4057-bc36-22eed2ac2785	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	stakeholders	accessed	read	\N	2025-09-07 18:17:18.067966+00	{}
0bc98a30-5bfa-4ea0-b06a-5c87fe211897	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	risk_register	accessed	read	\N	2025-09-07 18:20:23.769782+00	{}
dd5ae5ef-4b78-4f9e-88fe-dd1e61abaa1b	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	discussions	accessed	read	\N	2025-09-07 18:24:57.758553+00	{}
51bde8a1-fb2b-4ed2-a83b-d7f0909157af	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	task_backlog	accessed	read	\N	2025-09-07 18:28:59.869296+00	{}
c579734a-1e40-4e18-be31-47d438f20aa7	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	team_capacity	accessed	read	\N	2025-09-07 18:29:27.9712+00	{}
61518b5d-6b11-4af8-9ce2-f260a0478da6	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	overview	accessed	read	\N	2025-09-07 18:33:02.531347+00	{}
0e0671c7-a4bf-48e8-b334-bece33f8907a	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	budget	accessed	read	\N	2025-09-07 18:33:20.748403+00	{}
f3d712be-953f-46a1-b402-1e38f71a8ddb	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	tasks_milestones	accessed	read	\N	2025-09-07 18:33:27.019109+00	{}
389eba51-d041-4bf5-b090-acb7ab7f7e57	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	overview	accessed	read	\N	2025-09-07 18:33:37.648083+00	{}
d3a609b7-25be-40d0-8918-7bbb429006cb	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	roadmap	accessed	read	\N	2025-09-07 18:35:02.855108+00	{}
e24faa57-734f-4ba3-afc5-265e923ac732	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	tasks_milestones	accessed	read	\N	2025-09-07 18:35:05.97601+00	{}
4d77b9fc-e0c4-458e-8c3b-4727c43132ba	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	roadmap	accessed	read	\N	2025-09-07 18:35:11.47782+00	{}
c4e85471-6334-4853-88fd-347e3753a3a6	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	tasks_milestones	accessed	read	\N	2025-09-07 18:35:38.130689+00	{}
f3f40de9-98ee-4e6a-9cc5-5804675a557f	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	tasks_milestones	accessed	read	\N	2025-09-07 18:36:26.290044+00	{}
bf56960c-499b-45b4-b2c0-a539bb154ac7	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	roadmap	accessed	read	\N	2025-09-08 15:20:53.823731+00	{}
fefe2733-1225-4f7f-ae13-27cfbae93a22	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	tasks_milestones	accessed	read	\N	2025-09-08 15:20:57.760499+00	{}
7c0a7a09-f77b-42bb-bd32-b8be78a4c567	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	retrospectives	accessed	read	\N	2025-09-08 15:24:56.012737+00	{}
26717e67-30fb-438d-8dc5-69bdbf51019d	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	stakeholders	accessed	read	\N	2025-09-08 15:24:15.976571+00	{}
9370faa6-6db7-4751-af9f-bbf6c94ebfb3	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	team_capacity	accessed	read	\N	2025-09-08 15:24:30.358095+00	{}
809c5a44-fc05-41cb-9485-b2c9b3794c3e	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	overview	accessed	read	\N	2025-09-08 15:25:05.905508+00	{}
8ffc32ef-0ee6-4d3f-b280-97aabe8ec5b2	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	roadmap	accessed	read	\N	2025-09-08 15:43:27.274278+00	{}
8aa00ba7-9174-42cd-8470-42726b8b68d3	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	tasks_milestones	accessed	read	\N	2025-09-08 15:43:32.226171+00	{}
b0dd762c-8511-4a7a-b393-fd10046d5c55	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	overview	accessed	read	\N	2025-09-08 15:44:41.122213+00	{}
a11ad7a8-035f-4165-be08-2199ff33dc2a	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	tasks_milestones	accessed	read	\N	2025-09-08 15:44:51.259658+00	{}
f778442f-485a-4e4d-801e-6923b1d7df5a	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	roadmap	accessed	read	\N	2025-09-08 15:45:08.912863+00	{}
cf25268d-8d98-4bab-936e-f5bc523fad17	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	overview	accessed	read	\N	2025-09-08 15:45:12.154232+00	{}
fb38e8cb-03d2-4d50-94fc-522da1d98384	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	budget	accessed	read	\N	2025-09-08 15:46:15.467712+00	{}
1145ebd5-b329-495f-9025-e31cda461d5a	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	overview	accessed	read	\N	2025-09-08 15:47:08.244258+00	{}
8b2dcf85-1646-45ba-83cd-e1d0c0bb4785	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	roadmap	accessed	read	\N	2025-09-08 15:51:02.860111+00	{}
2c1fc6f1-a81b-4661-be09-0c12639834d1	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	tasks_milestones	accessed	read	\N	2025-09-08 15:51:05.901379+00	{}
4613f2fb-8393-49b3-ae57-b43908d261e1	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	overview	accessed	read	\N	2025-09-08 15:53:07.977067+00	{}
cebfc064-3149-4352-9677-dd909388cd2f	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	overview	accessed	read	\N	2025-09-08 15:53:21.165817+00	{}
fc7adebe-dd50-41b7-b4b3-279bc54895dc	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	overview	accessed	read	\N	2025-09-08 15:54:44.959665+00	{}
48291ad8-3fd8-4d7b-99c3-08049c68072d	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	roadmap	accessed	read	\N	2025-09-08 15:57:17.230543+00	{}
fe4596fc-d599-4157-a490-96c9e56ee782	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	tasks_milestones	accessed	read	\N	2025-09-08 15:57:26.649247+00	{}
577464a3-781b-46be-b273-db50ac4d6853	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	overview	accessed	read	\N	2025-09-08 15:57:54.055186+00	{}
4a06c280-eb31-4448-89bc-7a7728bc06d8	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	tasks_milestones	accessed	read	\N	2025-09-08 15:58:22.481333+00	{}
feb14fd2-e944-4d89-8cf6-dfdd39fe6b7a	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	overview	accessed	read	\N	2025-09-08 15:58:47.298486+00	{}
8666dbf9-6f5c-401b-be99-bb9a074784f6	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	risk_register	accessed	read	\N	2025-09-08 15:59:16.277619+00	{}
2307d9d7-bfd5-4989-aa3e-d1daaba066d9	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	team_capacity	accessed	read	\N	2025-09-08 15:59:36.538911+00	{}
d7170e2f-690a-45db-823b-3b6002a56b05	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	roadmap	accessed	read	\N	2025-09-08 16:09:44.174+00	{}
64cce574-a3c3-4515-a12a-b3ec578d1ddf	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	tasks_milestones	accessed	read	\N	2025-09-08 16:09:47.336288+00	{}
bd544f59-eba7-4e4c-9cc1-a13e5aef36c5	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	roadmap	accessed	read	\N	2025-09-08 16:09:48.826925+00	{}
172b5dc7-9a0a-4789-8ad8-0fbdce2d895e	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	tasks_milestones	accessed	read	\N	2025-09-08 16:10:52.370833+00	{}
2011bf8f-d5c6-4cb3-8ff5-a866516ba165	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	kanban	accessed	write	\N	2025-09-08 16:10:53.018095+00	{}
fbbb50db-79c9-4cef-a56b-b9c146004ec6	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-08 16:11:41.479514+00	{}
8d0073eb-2da6-4636-a71d-6421b0f48bc5	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	stakeholders	accessed	read	\N	2025-09-08 16:11:52.929287+00	{}
7b955b8c-e9ee-4a6a-96e8-bfe7d8b89032	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	tasks_milestones	accessed	read	\N	2025-09-08 16:13:22.094773+00	{}
9b849115-2754-4f03-bad6-b209753f4428	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-08 16:14:10.486166+00	{}
aa11353a-15d9-4c3c-a971-ebd34bda78ac	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	budget	accessed	read	\N	2025-09-08 16:14:37.23314+00	{}
9b0e3176-ae4a-4fb2-9325-94f7330c41e6	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-08 16:15:24.274176+00	{}
670527ae-445e-4da8-995a-25273124c2b8	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-08 16:15:58.035485+00	{}
894f3bee-2d7c-4a68-b7a4-df6fcd4c5410	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	risk_register	accessed	read	\N	2025-09-08 16:16:36.545077+00	{}
799db095-5bf9-4011-a340-669329f087c3	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	budget	accessed	read	\N	2025-09-08 16:17:41.45353+00	{}
3de553a7-34e7-4e77-9c8f-3e03292fa599	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-08 16:17:42.854904+00	{}
71c730a1-0c43-49c3-81a6-9a8ff2003d42	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	risk_register	accessed	read	\N	2025-09-08 16:18:00.245309+00	{}
67e66632-1a3d-46e9-98cf-1a5bbb538959	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-08 16:18:13.05691+00	{}
19f33415-9bb9-43eb-95d9-aa3bf3a51acb	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	discussions	accessed	read	\N	2025-09-08 16:18:21.8452+00	{}
ccbccbf1-a5e9-4bda-84ed-f72af354b172	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	task_backlog	accessed	read	\N	2025-09-08 16:20:06.50556+00	{}
37d7e5cb-3806-4839-8d96-aa5a76cb2803	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	discussions	accessed	read	\N	2025-09-08 16:20:10.599657+00	{}
5b43be61-c11d-41b1-a941-67868bde77f3	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	task_backlog	accessed	read	\N	2025-09-08 16:20:15.071607+00	{}
f45e5eb7-f82c-465c-bb44-c5f7679f0e3d	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	tasks_milestones	accessed	read	\N	2025-09-08 16:20:28.475907+00	{}
f5425736-1554-48f3-8be3-64c32e6f349b	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-08 16:20:41.239319+00	{}
04ce7454-f5c7-4ca7-92d0-3c7abfeceaaf	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	retrospectives	accessed	read	\N	2025-09-08 16:24:27.041822+00	{}
17cf2860-a10b-438f-9d6d-3392d09bd895	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	retrospectives	accessed	read	\N	2025-09-08 16:26:09.888165+00	{}
70990781-6215-47f5-bbbc-c69525e21b03	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	task_backlog	accessed	read	\N	2025-09-08 16:27:21.873274+00	{}
1baa5c44-ab2b-47f5-a051-a9d462eb3565	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-08 16:28:33.456958+00	{}
bd753f2e-03d0-4fd2-8005-b11f68150142	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-08 16:29:45.329859+00	{}
5d5f3dca-6367-4340-b527-33113621eb47	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-09 03:50:24.659095+00	{}
021357aa-da44-4a54-9f8c-e036317ae2ef	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-09 03:50:25.290874+00	{}
98d7a8c2-c760-4c63-9a0e-74b5a0e962fc	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-09 03:50:41.05247+00	{}
91274881-ff98-4700-80b2-5ae39731d096	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-09 04:27:57.234393+00	{}
7a1e77cc-1484-4b88-918d-32f552d896c2	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-09 04:28:36.334705+00	{}
0446e8e2-57a5-4ba1-9d51-b7615b1477c1	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-09 04:29:49.272949+00	{}
cd4b23cd-c416-4137-b2d1-6035e7d2fde8	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-09 04:30:33.776356+00	{}
a2145eab-182f-4563-ac65-d7cb6cdfa98f	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-09 04:33:08.553383+00	{}
3041fe87-86ce-468e-8618-dcf745ea1619	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-09 04:33:10.73287+00	{}
d3c2dc1a-dbc2-4185-89e6-fafb6ce48110	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-09 04:34:02.329128+00	{}
ea4f3a44-dfe9-4579-8a4b-9ee5cad31455	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-09 04:34:12.619062+00	{}
f1cd1265-d743-4ced-b35e-cd20c2126d3d	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-09 04:34:16.237204+00	{}
16585d06-77a3-4025-8790-d95fcebe51ad	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	roadmap	accessed	read	\N	2025-09-09 04:36:39.440248+00	{}
c54a41d0-f2d1-417c-a747-9b052b36e277	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-09 04:36:57.84452+00	{}
24373a6c-1453-4e59-ac70-c6586a129674	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	roadmap	accessed	read	\N	2025-09-09 06:20:48.491073+00	{}
efa095dc-83a0-4b25-a64e-eb044d892ed6	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	tasks_milestones	accessed	read	\N	2025-09-09 06:20:50.037896+00	{}
0d4b2e25-c9b6-427f-ac3b-644bd88fdd48	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-09 06:21:18.55203+00	{}
a3d47262-a887-4436-b192-8294d1c23d22	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	retrospectives	accessed	read	\N	2025-09-09 06:22:15.191821+00	{}
45f99a45-8e87-4a6b-892c-22f35d0cd0f1	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-09 06:26:37.706539+00	{}
1118bded-6eb8-4899-a222-33561d7690fd	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	roadmap	accessed	read	\N	2025-09-09 08:27:55.979397+00	{}
5e5cb479-1d34-4e96-b36c-9911d6d784f2	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	kanban	accessed	write	\N	2025-09-09 08:28:38.228563+00	{}
aedd8285-be82-4a39-9240-bbd054702f98	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	risk_register	accessed	read	\N	2025-09-09 08:29:05.881916+00	{}
24d29e72-6439-46ad-8411-51d98e32d4ff	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	stakeholders	accessed	read	\N	2025-09-09 08:29:06.160666+00	{}
31c3ab86-c930-45b9-8bb4-0a104c538d97	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	risk_register	accessed	read	\N	2025-09-09 08:29:11.55061+00	{}
af7ccb06-ea9b-41d1-9893-21328767756d	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	discussions	accessed	read	\N	2025-09-09 08:29:18.827289+00	{}
294734aa-0ec3-405f-b4be-c97f39863c2b	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	task_backlog	accessed	read	\N	2025-09-09 08:29:31.019925+00	{}
0a6263c6-46b8-47b3-9b5f-ae7f0d1fbea8	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-09 08:29:42.211298+00	{}
abf83542-0e9a-4d17-b2f7-49c7f7bdf41c	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	retrospectives	accessed	read	\N	2025-09-09 08:30:21.906576+00	{}
d0978c41-f543-4d68-aa1f-0e0e15d90bac	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-09 08:30:51.729353+00	{}
df1fbb75-2160-489e-978f-16dad09c0b64	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	budget	accessed	read	\N	2025-09-09 08:30:52.769955+00	{}
6c43b1ef-b90f-4456-940e-02f4f3a0d154	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-09 08:31:08.246086+00	{}
3d414157-2422-4247-aab0-eeb49d34d886	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-10 12:40:52.924584+00	{}
6b956b1f-30fa-4d82-94c5-b6e829c24b91	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-10 12:41:58.501805+00	{}
cd8b7f13-2efd-4ad1-834b-316c0c7e9d2d	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-10 12:43:56.629651+00	{}
e95d7611-86cd-4aea-bc6d-4a4a179cc071	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-10 12:44:09.240337+00	{}
8164af2e-73de-49dd-9d60-63c057f09273	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-10 12:45:15.923759+00	{}
e655fff8-592e-42da-8f2b-d96d6fe14fe4	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-10 12:48:34.491259+00	{}
38763a5d-c182-40f0-b74d-9e5110eee4d5	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-10 12:51:12.475045+00	{}
96c880b5-6bec-445e-bed7-f9bfbbea98a8	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-10 12:53:40.242189+00	{}
13e5568e-9f3e-4bfd-b17d-77671678171c	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-10 13:01:11.001328+00	{}
eda4d7b6-f504-4f32-a8a3-1d106ffdcee6	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-10 13:04:52.608992+00	{}
4a4b9a0a-dbf8-4e3f-822e-2e67c38e5c5a	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	stakeholders	accessed	read	\N	2025-09-10 13:08:18.819107+00	{}
1c969089-96d0-40e4-ad14-37d0c687872c	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-10 13:08:48.129031+00	{}
d3115052-be58-46aa-bd0e-92acef79ef33	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-10 13:08:55.678583+00	{}
2f8decad-ab76-4d62-b45d-7444553ec789	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-10 13:09:16.600692+00	{}
a62d56c3-5e51-48a6-881d-1d25726639d0	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-11 03:47:36.735263+00	{}
0641e437-135f-487a-b1b7-13c17234e350	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-11 03:49:41.765673+00	{}
5eeee588-132b-4110-8d50-09f8e8c8eecf	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	tasks_milestones	accessed	read	\N	2025-09-11 03:49:50.845467+00	{}
d0c75868-adfc-4b1d-9890-e25e5ae5816e	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-11 03:49:55.682984+00	{}
fc3ab9b9-3abe-4965-8eda-6654df57581f	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-11 03:51:50.613454+00	{}
0624a55e-3710-4392-bc9d-ef774106a741	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-11 03:52:25.982163+00	{}
56967b3e-6b23-45bb-8aa5-54abfae05188	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-11 03:52:30.572022+00	{}
706ef8a5-464c-4fd0-97e4-e4caebde9ab1	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-11 03:54:15.079352+00	{}
21b9f7bc-5bef-4e72-a63e-130ce296005a	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-11 03:54:35.814895+00	{}
12cf3632-bbd7-44dd-862f-036cdc279f3d	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-11 03:58:51.184011+00	{}
751aaa3a-1433-4d12-ac5a-0c6734090a3b	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	task_backlog	accessed	read	\N	2025-09-11 03:59:34.980357+00	{}
260bbe06-14ec-42d7-a50c-4a4f38ebe508	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-11 03:59:36.822399+00	{}
353eadd5-0a63-4b45-98fc-8b7237a8ac3d	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	roadmap	accessed	read	\N	2025-09-11 06:26:06.914376+00	{}
5d9383dd-ea41-470b-8fe7-01e3332d16e7	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	tasks_milestones	accessed	read	\N	2025-09-11 06:26:13.456147+00	{}
bfc78107-87bb-4826-8cc7-94dac96080d3	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	stakeholders	accessed	read	\N	2025-09-11 06:26:28.030217+00	{}
4a3d0838-ac72-482b-9e0a-ff5d89dd07aa	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	tasks_milestones	accessed	read	\N	2025-09-11 06:27:16.215983+00	{}
77cb5f30-1e78-4e65-871a-03ae0b9dd978	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	roadmap	accessed	read	\N	2025-09-11 06:27:41.775906+00	{}
f9d44889-bf8a-49dc-9c9f-878f49a97e3f	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	overview	accessed	read	\N	2025-09-11 06:27:45.854396+00	{}
94f9dced-6570-4446-8e8c-34b3f0ce1de6	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	budget	accessed	read	\N	2025-09-11 06:27:59.256666+00	{}
95f85478-5465-4737-9a81-e12832906a13	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	roadmap	accessed	read	\N	2025-09-11 06:29:58.333462+00	{}
3acb0ba6-6493-4706-a1ea-2bcb0b829bb7	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	kanban	accessed	write	\N	2025-09-11 06:30:44.242731+00	{}
abbbd0b0-115e-449e-bd5c-14f7557208dc	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	risk_register	accessed	read	\N	2025-09-11 06:31:31.16469+00	{}
b261e713-9501-456f-b7ae-ca12f71ccfa7	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	discussions	accessed	read	\N	2025-09-11 06:32:51.829536+00	{}
396f1c23-9d68-48f9-8d9f-84098864981f	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	task_backlog	accessed	read	\N	2025-09-11 06:34:51.83972+00	{}
46aa5f92-37e5-4d4a-9e47-f3a90ec00ccb	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	discussions	accessed	read	\N	2025-09-11 06:34:55.670365+00	{}
9f2799cc-2551-4a4a-81bd-263088bfe885	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	task_backlog	accessed	read	\N	2025-09-11 06:35:10.311837+00	{}
224b7ae4-e97a-4d53-9d25-193e5548737c	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	tasks_milestones	accessed	read	\N	2025-09-11 06:35:25.27412+00	{}
d315a46c-170b-4460-94ab-d4b941952b8d	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	team_capacity	accessed	read	\N	2025-09-11 06:36:14.322729+00	{}
8e799afb-a3a8-49ab-962e-9b7c62cb8a1e	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	task_backlog	accessed	read	\N	2025-09-11 06:38:37.670045+00	{}
e9b6dce6-7e2a-4ca3-8610-5683b52433fc	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	team_capacity	accessed	read	\N	2025-09-11 06:38:38.573613+00	{}
b5403055-944b-41e5-9926-02ee911b38d6	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	retrospectives	accessed	read	\N	2025-09-11 06:39:08.420998+00	{}
d7c17cab-6d54-4498-a6cd-5ea477949843	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	task_backlog	accessed	read	\N	2025-09-11 06:40:47.952165+00	{}
35f0f730-c0c0-4fc7-887b-2af887aa3131	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	tasks_milestones	accessed	read	\N	2025-09-11 06:41:18.718859+00	{}
de17f1b8-2dc6-4996-a17a-7259813da26a	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	overview	accessed	read	\N	2025-09-11 06:41:27.944559+00	{}
142b26d7-4f4f-47a0-9dbc-5ebdd4cff73f	6dc39f1e-2af3-4b78-8488-317d90f4f538	c45fc909-075e-4c68-8471-14e78f438149	roadmap	accessed	read	\N	2025-09-11 06:43:45.596659+00	{}
d4fdde8f-d793-4602-aaee-0313a8eb886e	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-12 04:05:04.002718+00	{}
f6b47d18-3ed6-40fb-8976-8e3facd482dd	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	team_capacity	accessed	read	\N	2025-09-12 04:10:55.819421+00	{}
bbefc681-c7e7-422a-b462-34af0060e744	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	roadmap	accessed	read	\N	2025-09-12 04:12:00.924149+00	{}
97207ea9-12d4-4c7c-9a26-94eef850c8f9	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	roadmap	accessed	read	\N	2025-09-12 04:12:15.486162+00	{}
4faae92e-37d8-45ce-b484-6dfe0aa05f61	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	overview	accessed	read	\N	2025-09-12 04:12:23.60448+00	{}
6e0e935d-6119-407a-a421-60780e30de6f	6dc39f1e-2af3-4b78-8488-317d90f4f538	f4554466-37e2-4f52-afb7-174eafd9ac0f	roadmap	accessed	read	\N	2025-09-12 04:33:35.508222+00	{}
cb366ac9-6a1a-4b7f-b341-d5c6e1420e03	6dc39f1e-2af3-4b78-8488-317d90f4f538	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	kanban	accessed	write	\N	2025-09-12 05:20:37.365817+00	{}
96c51385-1ef7-4106-9acf-56a6b95ec60b	6dc39f1e-2af3-4b78-8488-317d90f4f538	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	overview	accessed	read	\N	2025-09-12 05:20:55.582981+00	{}
1948befd-ce2b-40ca-b77c-ed09c50f42fa	6dc39f1e-2af3-4b78-8488-317d90f4f538	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	roadmap	accessed	read	\N	2025-09-12 05:21:04.849656+00	{}
40e8a13c-0767-4f98-87ec-ebc67eca71f1	6dc39f1e-2af3-4b78-8488-317d90f4f538	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	stakeholders	accessed	read	\N	2025-09-12 05:21:34.819665+00	{}
4273305a-970f-4ec5-b2ad-ed661cbd02cf	6dc39f1e-2af3-4b78-8488-317d90f4f538	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	tasks_milestones	accessed	read	\N	2025-09-12 05:21:42.095904+00	{}
74ea40fc-a6e9-4f1e-9519-bf71fb51d094	6dc39f1e-2af3-4b78-8488-317d90f4f538	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	team_capacity	accessed	read	\N	2025-09-12 05:22:25.92325+00	{}
5a0b3de9-1715-4a84-900d-6d9a870f2bb0	6dc39f1e-2af3-4b78-8488-317d90f4f538	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	retrospectives	accessed	read	\N	2025-09-12 05:25:02.686365+00	{}
2cfe42cc-856a-464e-8a37-85f3e846e055	6dc39f1e-2af3-4b78-8488-317d90f4f538	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	discussions	accessed	read	\N	2025-09-12 05:25:55.322571+00	{}
7a1de2d7-2d76-4d09-b53a-672bbd4079b2	6dc39f1e-2af3-4b78-8488-317d90f4f538	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	stakeholders	accessed	read	\N	2025-09-12 05:26:25.859363+00	{}
cc0b3346-2bb6-4851-a0de-34206c9d24ef	6dc39f1e-2af3-4b78-8488-317d90f4f538	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	team_capacity	accessed	read	\N	2025-09-12 05:26:42.1994+00	{}
0006a1a7-5f62-49e4-8317-fcc7c2a3d2d4	6dc39f1e-2af3-4b78-8488-317d90f4f538	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	discussions	accessed	read	\N	2025-09-12 05:26:45.110249+00	{}
1024c222-d942-4deb-9387-2514f1025060	6dc39f1e-2af3-4b78-8488-317d90f4f538	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	task_backlog	accessed	read	\N	2025-09-12 05:27:11.96951+00	{}
78abcff0-cddc-47a6-89e3-591fb0b087ba	6dc39f1e-2af3-4b78-8488-317d90f4f538	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	tasks_milestones	accessed	read	\N	2025-09-12 05:27:33.031108+00	{}
db6ee044-48d8-4bde-ade4-7d49ddc1a154	6dc39f1e-2af3-4b78-8488-317d90f4f538	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	overview	accessed	read	\N	2025-09-12 05:28:41.433455+00	{}
0dc3262c-6e8f-421b-b425-1ee7b621a194	6dc39f1e-2af3-4b78-8488-317d90f4f538	0dda829d-8923-4b93-9f24-a728d198803d	kanban	accessed	write	\N	2025-09-12 06:20:40.230621+00	{}
e1ed8e30-e350-4901-85b6-4c89f6adf05c	6dc39f1e-2af3-4b78-8488-317d90f4f538	0dda829d-8923-4b93-9f24-a728d198803d	stakeholders	accessed	read	\N	2025-09-12 06:21:19.064742+00	{}
7dd82e88-08d7-4b38-b860-b6f5654013d5	6dc39f1e-2af3-4b78-8488-317d90f4f538	0dda829d-8923-4b93-9f24-a728d198803d	budget	accessed	read	\N	2025-09-12 06:21:49.038493+00	{}
02a0a054-68ac-4446-bd96-2487a4db2075	6dc39f1e-2af3-4b78-8488-317d90f4f538	0dda829d-8923-4b93-9f24-a728d198803d	risk_register	accessed	read	\N	2025-09-12 06:22:56.917498+00	{}
3486bc31-c859-4e9e-b049-c632efcfa397	6dc39f1e-2af3-4b78-8488-317d90f4f538	0dda829d-8923-4b93-9f24-a728d198803d	discussions	accessed	read	\N	2025-09-12 06:24:10.100587+00	{}
64ddf159-9993-448f-82a4-727fa3d9b3c1	6dc39f1e-2af3-4b78-8488-317d90f4f538	0dda829d-8923-4b93-9f24-a728d198803d	task_backlog	accessed	read	\N	2025-09-12 06:25:45.983858+00	{}
79e3b165-83fc-40ea-9cfc-44dd02fadd3a	6dc39f1e-2af3-4b78-8488-317d90f4f538	0dda829d-8923-4b93-9f24-a728d198803d	tasks_milestones	accessed	read	\N	2025-09-12 06:26:28.547104+00	{}
9742262d-2009-4f71-8978-07fa6e39c638	6dc39f1e-2af3-4b78-8488-317d90f4f538	0dda829d-8923-4b93-9f24-a728d198803d	roadmap	accessed	read	\N	2025-09-12 06:26:49.237813+00	{}
b67ebbff-414e-4f64-9d91-884945765b74	6dc39f1e-2af3-4b78-8488-317d90f4f538	0dda829d-8923-4b93-9f24-a728d198803d	retrospectives	accessed	read	\N	2025-09-12 06:29:04.872737+00	{}
92db0475-4868-4271-83f9-8ac7e2f4e641	6dc39f1e-2af3-4b78-8488-317d90f4f538	0dda829d-8923-4b93-9f24-a728d198803d	task_backlog	accessed	read	\N	2025-09-12 06:30:31.709038+00	{}
17aaeb7c-5d1b-48db-a627-1f8ab01440ed	6dc39f1e-2af3-4b78-8488-317d90f4f538	0dda829d-8923-4b93-9f24-a728d198803d	tasks_milestones	accessed	read	\N	2025-09-12 06:31:02.662487+00	{}
2000558e-c268-4a03-b6ac-b7869e411f09	6dc39f1e-2af3-4b78-8488-317d90f4f538	0dda829d-8923-4b93-9f24-a728d198803d	overview	accessed	read	\N	2025-09-12 06:31:28.876268+00	{}
ee0261e8-4470-4e12-b54e-4d565805f49a	6dc39f1e-2af3-4b78-8488-317d90f4f538	0dda829d-8923-4b93-9f24-a728d198803d	tasks_milestones	accessed	read	\N	2025-09-12 06:32:03.241214+00	{}
b5faabaf-87b6-4988-be58-6f7c8ecd6ddc	6dc39f1e-2af3-4b78-8488-317d90f4f538	0dda829d-8923-4b93-9f24-a728d198803d	overview	accessed	read	\N	2025-09-12 06:32:17.58543+00	{}
70ba2cad-cd18-4db1-baa0-cac90fa7b12d	6dc39f1e-2af3-4b78-8488-317d90f4f538	37e8b9a1-5209-4428-804f-6a879d557bd6	budget	accessed	read	\N	2025-09-12 12:16:29.289491+00	{}
17d3f1b5-2b28-4712-adb7-9b4a37acea2e	6dc39f1e-2af3-4b78-8488-317d90f4f538	37e8b9a1-5209-4428-804f-6a879d557bd6	stakeholders	accessed	read	\N	2025-09-12 12:18:38.959973+00	{}
876dd402-e0df-41b5-88c9-4831dc601334	6dc39f1e-2af3-4b78-8488-317d90f4f538	37e8b9a1-5209-4428-804f-6a879d557bd6	roadmap	accessed	read	\N	2025-09-12 12:19:48.043428+00	{}
069013d5-9331-4d30-b97a-754bf4a883a1	6dc39f1e-2af3-4b78-8488-317d90f4f538	37e8b9a1-5209-4428-804f-6a879d557bd6	tasks_milestones	accessed	read	\N	2025-09-12 12:19:50.208693+00	{}
90f24867-19e2-4a4e-8f6f-4b6c051e059d	6dc39f1e-2af3-4b78-8488-317d90f4f538	37e8b9a1-5209-4428-804f-6a879d557bd6	overview	accessed	read	\N	2025-09-12 12:20:31.064667+00	{}
72ca01c6-3230-488e-8b97-b45cda1333ce	6dc39f1e-2af3-4b78-8488-317d90f4f538	37e8b9a1-5209-4428-804f-6a879d557bd6	tasks_milestones	accessed	read	\N	2025-09-12 12:20:46.994457+00	{}
779f7a3f-b39e-4bb3-b06c-1bf8771f6e47	6dc39f1e-2af3-4b78-8488-317d90f4f538	37e8b9a1-5209-4428-804f-6a879d557bd6	roadmap	accessed	read	\N	2025-09-12 12:20:47.951987+00	{}
3782942a-3301-49e4-896f-bfa997c852d1	6dc39f1e-2af3-4b78-8488-317d90f4f538	37e8b9a1-5209-4428-804f-6a879d557bd6	kanban	accessed	write	\N	2025-09-12 12:21:23.410477+00	{}
c084c028-e4c6-4c80-ab57-bf2c374b6880	6dc39f1e-2af3-4b78-8488-317d90f4f538	37e8b9a1-5209-4428-804f-6a879d557bd6	tasks_milestones	accessed	read	\N	2025-09-12 12:21:48.548253+00	{}
4503a48a-ccbe-4916-b4ed-131663054b1a	6dc39f1e-2af3-4b78-8488-317d90f4f538	37e8b9a1-5209-4428-804f-6a879d557bd6	overview	accessed	read	\N	2025-09-12 12:21:54.777953+00	{}
1a2f94be-0785-4fe0-b63f-4a0604f4d852	6dc39f1e-2af3-4b78-8488-317d90f4f538	37e8b9a1-5209-4428-804f-6a879d557bd6	tasks_milestones	accessed	read	\N	2025-09-12 12:22:03.343437+00	{}
52bbc661-5296-4897-bac1-48d9e54d49f7	6dc39f1e-2af3-4b78-8488-317d90f4f538	37e8b9a1-5209-4428-804f-6a879d557bd6	overview	accessed	read	\N	2025-09-12 12:22:22.294976+00	{}
f7c41e8c-ad32-40fa-b4c5-bb78295a6659	6dc39f1e-2af3-4b78-8488-317d90f4f538	37e8b9a1-5209-4428-804f-6a879d557bd6	risk_register	accessed	read	\N	2025-09-12 12:22:55.795487+00	{}
c34fee49-e7d4-4332-8308-581d631cc3de	6dc39f1e-2af3-4b78-8488-317d90f4f538	37e8b9a1-5209-4428-804f-6a879d557bd6	discussions	accessed	read	\N	2025-09-12 12:24:53.594912+00	{}
dd8a5a9a-3d5d-4fdc-9f26-4dd49c3c6552	6dc39f1e-2af3-4b78-8488-317d90f4f538	37e8b9a1-5209-4428-804f-6a879d557bd6	task_backlog	accessed	read	\N	2025-09-12 12:28:41.495531+00	{}
8ab46b9b-ad71-4dfb-92f9-9090e72196e7	6dc39f1e-2af3-4b78-8488-317d90f4f538	37e8b9a1-5209-4428-804f-6a879d557bd6	retrospectives	accessed	read	\N	2025-09-12 12:29:15.140744+00	{}
7820fe0d-bd1b-4680-8c30-c1497637eaf9	e6b08ef2-7ea8-4037-9350-eeca33a3e896	636c6d59-2c07-4e27-a789-9dd4f9db93d1	task_backlog	accessed	read	\N	2025-09-19 11:05:56.96745+00	{}
2966367d-2508-4099-897e-e3821e3455f9	e6b08ef2-7ea8-4037-9350-eeca33a3e896	636c6d59-2c07-4e27-a789-9dd4f9db93d1	task_backlog	accessed	read	\N	2025-09-19 11:12:15.055699+00	{}
02a87697-620c-40fe-a146-da1f5d3c0696	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	overview	accessed	read	\N	2025-09-19 11:15:31.370621+00	{}
9a4e8a72-8976-4b12-8e6e-d84c25eb0780	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	stakeholders	accessed	read	\N	2025-09-19 11:15:31.652143+00	{}
2646eed3-0139-4aa0-9f8a-499efe67c279	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	risk_register	accessed	read	\pg_dump: processing data for table "public.module_permissions"
pg_dump: dumping contents of table "public.module_permissions"
pg_dump: processing data for table "public.profiles"
pg_dump: dumping contents of table "public.profiles"
pg_dump: processing data for table "public.project_budgets"
pg_dump: dumping contents of table "public.project_budgets"
N	2025-09-19 11:15:32.105194+00	{}
27347d32-0a90-4660-ba95-680b7b5e3e81	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	discussions	accessed	read	\N	2025-09-19 11:15:33.017379+00	{}
4c918d57-13cb-4b5d-9cd6-65fe4987cc79	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	task_backlog	accessed	read	\N	2025-09-19 11:15:34.113916+00	{}
a636857d-5437-4d26-a496-a467da4f073f	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	overview	accessed	read	\N	2025-09-19 11:15:38.229414+00	{}
a17f8748-2fe5-44cd-bb8c-edf12866da47	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	tasks_milestones	accessed	read	\N	2025-09-19 11:15:40.051987+00	{}
7522b385-8f62-470c-8e07-83f105bd645b	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	budget	accessed	read	\N	2025-09-19 11:15:40.632332+00	{}
01f28ab6-47cc-4c2d-a34f-e8fac5cd7a13	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	roadmap	accessed	read	\N	2025-09-19 11:15:41.054759+00	{}
70d2a2d7-92f1-43fb-bb4c-1807c92d557f	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	task_backlog	accessed	read	\N	2025-09-19 11:16:00.741403+00	{}
b65cf567-4d23-4607-80d0-c0d83b7cb7a8	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	discussions	accessed	read	\N	2025-09-19 11:16:27.418857+00	{}
e4921caa-dc0e-4ccd-8067-f9ee7adb742d	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	risk_register	accessed	read	\N	2025-09-19 11:16:56.614209+00	{}
352693ed-f89d-4fc1-ad80-3360a1fff98d	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	stakeholders	accessed	read	\N	2025-09-19 11:17:23.578444+00	{}
564539d8-3fa7-4d00-9ce7-9c195bc4947e	6dc39f1e-2af3-4b78-8488-317d90f4f538	636c6d59-2c07-4e27-a789-9dd4f9db93d1	team_capacity	accessed	read	\N	2025-09-19 11:17:46.852459+00	{}
\.


--
-- TOC entry 3974 (class 0 OID 123069)
-- Dependencies: 232
-- Data for Name: module_permissions; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.module_permissions (id, project_id, user_id, module, access_level, granted_by, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 3975 (class 0 OID 123076)
-- Dependencies: 233
-- Data for Name: profiles; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.profiles (id, email, full_name, created_at, updated_at, department_id) FROM stdin;
aa3ceb36-97df-4b82-856c-a74d2b233de3	ms86100@gmail.com	ms86100@gmail.com	2025-08-26 17:41:13.68615+00	2025-08-26 17:41:13.68615+00	\N
48667d27-66e4-41e1-ad80-08005288ea08	admin@admin.com	admin@admin.com	2025-08-26 17:43:22.18629+00	2025-08-26 17:43:22.18629+00	\N
6dc39f1e-2af3-4b78-8488-317d90f4f538	ms861000@gmail.com	Sag	2025-08-26 17:31:16.026661+00	2025-08-26 23:51:42.684474+00	3af3b0f4-adca-4f11-826c-20ed36b31d46
57e5b843-afee-400d-8cd5-6a0b362c6d93	sagarsharma.pm@gmail.com	Sagar Sharma	2025-08-30 08:37:25.763195+00	2025-08-30 08:38:21.830843+00	fd462524-6cfb-4b7a-ac5b-5226e386fec8
\.


--
-- TOC entry 3976 (class 0 OID 123083)
-- Dependencies: 234
-- Data for Name: project_budgets; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.project_budgets (id, project_id, currency, total_budget_allocated, total_budget_received, start_date, end_date, created_by, department_id, created_at, updated_at) FROM stdin;
56ace55f-92b1-4e9c-9d44-978f2307ffb1	2d4540b1-25cd-4424-84fe-ba343a042eeb	INR	2200.00	0.00	\N	\N	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	2025-09-05 08:11:05.623361+00	2025-09-05 08:11:05.623361+00
7a19d6b7-c93a-459d-9ea5-142b30311bb5	67c23315-401b-4c4d-9992-5bc3424e824a	INR	50000.00	45000.00	2025-09-01	2025-12-31	6dc39f1e-2af3-4b78-8488-317d90f4f538	3af3b0f4-adca-4f11-826c-20ed36b31d46	2025-09-07 12:19:36.200168+00	2025-09-07 12:19:36.200168+00
d53d51fd-1068-414b-bc51-a3655b59d596	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	INR	0.00	0.00	\N	\N	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	2025-09-07 16:31:58.411107+00	2025-09-07 16:31:58.411107+00
ea4fc4d7-ba54-4c8f-bd38-a9e10d1defpg_dump: processing data for table "public.project_discussions"
pg_dump: dumping contents of table "public.project_discussions"
c2	636c6d59-2c07-4e27-a789-9dd4f9db93d1	INR	0.00	0.00	\N	\N	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	2025-09-07 18:14:03.972227+00	2025-09-07 18:14:03.972227+00
8779a42a-2fec-45ef-a305-cb316d89e8eb	f4554466-37e2-4f52-afb7-174eafd9ac0f	INR	0.00	0.00	\N	\N	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	2025-09-08 16:15:16.316516+00	2025-09-08 16:15:16.316516+00
8a0d152d-7b7c-49c7-bc3f-da2b9d61cc20	c45fc909-075e-4c68-8471-14e78f438149	INR	0.00	0.00	\N	\N	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	2025-09-11 06:28:35.116276+00	2025-09-11 06:28:35.116276+00
178a8e50-a1cc-4d5a-b58d-54b5b1abf2a3	0dda829d-8923-4b93-9f24-a728d198803d	INR	0.00	0.00	\N	\N	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	2025-09-12 06:22:09.459795+00	2025-09-12 06:22:09.459795+00
93b589e4-192a-473b-9a8a-ff9afcb44f71	37e8b9a1-5209-4428-804f-6a879d557bd6	INR	0.00	0.00	\N	\N	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	2025-09-12 12:17:08.941998+00	2025-09-12 12:17:08.941998+00
\.


--
-- TOC entry 3977 (class 0 OID 123094)
-- Dependencies: 235
-- Data for Name: project_discussions; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.project_discussions (id, project_id, meeting_title, meeting_date, summary_notes, attendees, created_by, created_at, updated_at) FROM stdin;
4519ed57-67b1-4ac8-9a35-18ef2effcec5	d1a18682-04ed-45ac-88ab-c30aab9752dc	ABC	2025-09-05	AA	"[\\"86c310af-22d1-4831-8d2f-f89c06e7e218\\"]"	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 04:32:28.600142+00	2025-08-30 04:32:28.600142+00
9bfa24a1-724a-459a-8707-2ad5104710e3	f42f8463-7779-4439-9894-c237394ba57b	Title 1	2025-09-05	AA	"[\\"c49b018d-02a4-4d88-937b-ef9fcb466ac1\\",\\"c2c3d17b-567c-41c0-9127-feed6f30641f\\",\\"48987c8b-b451-41a2-8ac8-aeb698d45d6b\\"]"	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 12:49:27.973161+00	2025-08-30 12:49:27.973161+00
3096614b-325a-4eb8-955c-34b29830bc0d	2d4540b1-25cd-4424-84fe-ba343a042eeb	D1	2025-09-04	AA	[]	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-02 12:58:16.300085+00	2025-09-02 12:58:16.300085+00
0ca5c12f-4d5a-4e88-bd76-ea7f0d699a32	2d4540b1-25cd-4424-84fe-ba343a042eeb	D1	2025-09-04	AA	[]	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-02 12:58:16.501358+00	2025-09-02 12:58:16.501358+00
9cf0aa50-bd73-4b8b-84d1-dda9f81329d2	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	WE	2025-09-10		[]	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 15:02:47.918205+00	2025-09-07 15:02:47.918205+00
3753c4e1-7c39-44ca-9b9e-1e44d460b9df	a6b6e575-6807-4e99-b9f9-1140fb1ccf57	SH Meeting	2025-09-17		["1e23878b-79ca-4382-ac9d-197652b32338"]	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:28:39.701133+00	2025-09-07 16:28:39.701133+00
02d851c7-4d14-409a-8694-e52ac0386e35	636c6d59-2c07-4e27-a789-9dd4f9db93d1	Pilot Feedback on Cockpit Prototype	2025-09-01	Test pilots provided initial feedback on the digital display mock-up. Key issues include brightness levels under sunlight, button placement ergonomics, and workload during emergency scenarios. Next steps: incorporate adjustments into prototype v2 and schedule another pilot session	["26294eb1-5f9d-47af-b884-19c35a291c55", "67e2e881-ab7b-4840-a40d-f1349dabb340", "2a48457f-4228-4a33-9b45-446f935e0476"]	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:26:06.260949+00	2025-09-07 18:26:06.260949+00
392789fc-8c5c-4af3-8c82-6f14e040f2f0	636c6d59-2c07-4e27-a789-9dd4f9db93d1	Certification Strategy Alignment	2025-07-30	Discussion on aligning modernization efforts with EASA and FAA requirements. The team debated certification pathways, documentation needs, and early engagement with regulators. Agreed action: organize a compliance workshop with Certification & Compliance Officer and external consultants	["f1318628-b66d-4bfc-9dfe-46a3374cef86", "2a48457f-4228-4a33-9b45-446f935e0476", "67e2e881-ab7b-4840-a40d-f1349dabb340", "3136e9de-f135-4682-a2db-8632e619e0f6", "26294eb1-5f9d-47af-b884-19c35a291c55"]	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:26:33.454991+00	2025-09-07 18:26:33.454991+00
4a70f6b7-a0af-4502-b3d4-908ead3d0edd	f4554466-37e2-4f52-afb7-174eafd9ac0f	Set up monitoring- P Stackholder	2025-09-16		["156c9b52-aa37-465f-9984-01d03pg_dump: processing data for table "public.project_members"
pg_dump: dumping contents of table "public.project_members"
pg_dump: processing data for table "public.projects"
pg_dump: dumping contents of table "public.projects"
pg_dump: processing data for table "public.restoration_logs"
pg_dump: dumping contents of table "public.restoration_logs"
pg_dump: processing data for table "public.retrospective_action_items"
pg_dump: dumping contents of table "public.retrospective_action_items"
58e70d3", "cde6f1f6-d7d3-4ae4-9d7c-2ea960634cac"]	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:19:08.639951+00	2025-09-08 16:19:08.639951+00
35e08024-6cc7-4a0a-8ed7-20ffd361b6c7	c45fc909-075e-4c68-8471-14e78f438149	Stackholder Discussion	2025-09-11		["9282cd32-6d1a-4999-89e4-a2dc4a36c1a4"]	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:33:45.880935+00	2025-09-11 06:33:45.880935+00
49be048e-26a3-4c18-88fe-66952b76964a	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	SM	2025-09-10		[]	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:26:15.685697+00	2025-09-12 05:26:15.685697+00
f43391dc-e187-4d26-a52e-d5ea13611309	0dda829d-8923-4b93-9f24-a728d198803d	Stackholder Review meeting	2025-09-16		["bc4c355c-04fc-4184-83a8-f76dab9058b9"]	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:24:49.92324+00	2025-09-12 06:24:49.92324+00
bd7a8a93-61c7-4120-b484-02eb5dd259a8	37e8b9a1-5209-4428-804f-6a879d557bd6	Stackholder Streeming 	2025-09-10		[]	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:27:44.147867+00	2025-09-12 12:27:44.147867+00
\.


--
-- TOC entry 3978 (class 0 OID 123103)
-- Dependencies: 236
-- Data for Name: project_members; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.project_members (id, project_id, user_id, role, joined_at, department_id) FROM stdin;
6b93c271-9420-42a9-bbbf-fadcbeea6118	636c6d59-2c07-4e27-a789-9dd4f9db93d1	6dc39f1e-2af3-4b78-8488-317d90f4f538	member	2025-09-19 12:13:18.798364+00	\N
8386a43a-a3db-4be6-bb54-f2f8aeb5ed2c	636c6d59-2c07-4e27-a789-9dd4f9db93d1	e6b08ef2-7ea8-4037-9350-eeca33a3e896	member	2025-09-19 12:15:35.361603+00	\N
\.


--
-- TOC entry 3979 (class 0 OID 123112)
-- Dependencies: 237
-- Data for Name: projects; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.projects (id, name, description, status, priority, start_date, end_date, created_by, created_at, updated_at, department_id) FROM stdin;
636c6d59-2c07-4e27-a789-9dd4f9db93d1	NextGen Cockpit Modernization	To modernize the Airbus cockpit architecture by integrating next-generation avionics, digital displays, and human-machine interface systems. The objective is to enhance pilot situational awareness, improve safety, reduce pilot workload, and ensure compliance with evolving aviation regulations, while preparing the aircraft for future operational and technological upgrades	planning	medium	2025-09-07	2025-12-06	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:12:35.588492+00	2025-09-07 18:12:35.588492+00	3af3b0f4-adca-4f11-826c-20ed36b31d46
90b82ce6-0a59-4527-9cdc-3cc2118b2837	up	hh	planning	medium	2025-09-20	2025-12-19	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-20 11:58:06.163773+00	2025-09-20 11:58:06.163773+00	3af3b0f4-adca-4f11-826c-20ed36b31d46
\.


--
-- TOC entry 4001 (class 0 OID 147468)
-- Dependencies: 260
-- Data for Name: restoration_logs; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.restoration_logs (id, job_id, level, message, "timestamp") FROM stdin;
\.


--
-- TOC entry 3980 (class 0 OID 123124)
-- Dependencies: 238
-- Data for Name: retrospective_action_items; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.retrospective_action_items (id, retrospective_id, from_card_id, what_task, when_sprint, who_responsible, how_approach, backlog_ref_id, backlog_status, created_by, created_at, updated_at, converted_to_task, task_id, backlog_task_id) FROM stdin;
0b1ddb5c-6945-4366-a9ee-b8bc3f21658e	40ac618a-7a6f-46b4-ad39-dcff102a7e7f	85c81658-bd42-4268-8d4a-dc2cd8ec8804	Avionics Integration & Testing	Q1 2024	Kiran	\N	\N	Open	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:27:14.792877+00	2025-09-08 16:27:14.792877+00	f	\N	\N
d80b2d0c-9d88-4a5b-afeb-aff6a57bcf0b	4d93ac22-8886-4197-8485-c07c81b13a84	95e02384-eca3-4d72-b237-1c0534020ce1	I like eating	Sprint 1	Anita	\N	\N	Open	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:40:37.425403+00	2025-09-11 06:40:37.425403+00	f	\N	\N
ebbc0853-ad51-49ad-b3ea-0f4ff8a3026f	87dd231c-54e4-4c6d-aa85-bdeaf6762ea7	71e94da6-8acd-4f2b-9b2f-654d5b35f6b4	Action 1 importnat 	Next Milestone 	Sagar	\N	\N	Openpg_dump: processing data for table "public.retrospective_card_votes"
pg_dump: dumping contents of table "public.retrospective_card_votes"
pg_dump: processing data for table "public.retrospective_cards"
pg_dump: dumping contents of table "public.retrospective_cards"
pg_dump: processing data for table "public.retrospective_columns"
pg_dump: dumping contents of table "public.retrospective_columns"
	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:30:26.293713+00	2025-09-12 06:30:26.293713+00	f	\N	\N
\.


--
-- TOC entry 3981 (class 0 OID 123134)
-- Dependencies: 239
-- Data for Name: retrospective_card_votes; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.retrospective_card_votes (id, card_id, user_id, created_at, metadata) FROM stdin;
01f028da-3c69-4711-8830-0c5343256f80	217f3106-07d8-4ff0-b671-239610ee0495	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:25:10.827756+00	{}
3db96fb3-8003-4478-8f23-2d10f2d27242	85c81658-bd42-4268-8d4a-dc2cd8ec8804	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:26:51.783225+00	{}
d9a222a3-fcc2-49c7-9c55-bfb1877e7202	95e02384-eca3-4d72-b237-1c0534020ce1	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:40:05.414854+00	{}
82f62e94-24aa-45e1-bfe0-14ad9ff99d53	71e94da6-8acd-4f2b-9b2f-654d5b35f6b4	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:30:06.312672+00	{}
\.


--
-- TOC entry 3982 (class 0 OID 123142)
-- Dependencies: 240
-- Data for Name: retrospective_cards; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.retrospective_cards (id, column_id, text, votes, card_order, created_by, created_at, updated_at) FROM stdin;
217f3106-07d8-4ff0-b671-239610ee0495	ca296363-056b-43ce-9fc5-73df965cf45f	Some Discussion	0	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:25:06.665179+00	2025-09-08 16:25:14.227428+00
85c81658-bd42-4268-8d4a-dc2cd8ec8804	3594f7c2-91d3-4b0d-8967-c8b7ecd893ce	Avionics Integration & Testing	1	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:26:17.927342+00	2025-09-08 16:26:51.905708+00
e9334f3d-7119-4df3-b545-3934a43ba2ed	01a341c6-4799-418f-bf85-618942dc3eda	Some training	0	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:40:00.636338+00	2025-09-11 06:40:00.636338+00
95e02384-eca3-4d72-b237-1c0534020ce1	374b7450-bc4c-4eea-8cca-5a517eb11b67	I like eating	1	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:39:47.895235+00	2025-09-11 06:40:05.53009+00
71e94da6-8acd-4f2b-9b2f-654d5b35f6b4	a45a2bd5-3370-419e-bec7-54ac96e9e691	Action 1 importnat 	1	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:30:01.571309+00	2025-09-12 06:30:06.452916+00
21026dd8-6c19-4b1b-84a4-efb8c3d4a683	611b7bb0-a0aa-430e-8491-3dea3d7d4fbc	rt	0	0	00000000-0000-0000-0000-000000000000	2025-09-20 05:21:45.011487+00	2025-09-20 05:21:45.011487+00
\.


--
-- TOC entry 3983 (class 0 OID 123152)
-- Dependencies: 241
-- Data for Name: retrospective_columns; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.retrospective_columns (id, retrospective_id, title, subtitle, column_order, created_at, updated_at) FROM stdin;
ca296363-056b-43ce-9fc5-73df965cf45f	40ac618a-7a6f-46b4-ad39-dcff102a7e7f	Keep	What should we continue doing?	0	2025-09-08 16:24:45.028364+00	2025-09-08 16:24:45.028364+00
3594f7c2-91d3-4b0d-8967-c8b7ecd893ce	40ac618a-7a6f-46b4-ad39-dcff102a7e7f	Improve	What could be improved?	1	2025-09-08 16:24:45.028364+00	2025-09-08 16:24:45.028364+00
7f3de3e5-1493-4063-8d71-3ddbbfa7b32f	40ac618a-7a6f-46b4-ad39-dcff102a7e7f	Start	What should we try next?	2	2025-09-08 16:24:45.028364+00	2025-09-08 16:24:45.028364+00
ba56b2f5-a5ff-4bb5-a5dd-2a480dc91f3a	40ac618a-7a6f-46b4-ad39-dcff102a7e7f	Stop	What should we avoid?	3	2025-09-08 16:24:45.028364+00	2025-09-08 16:24:45.028364+00
374b7450-bc4c-4eea-8cca-5a517eb11b67	4d93ac22-8886-4197-8485-c07c81b13a84	Liked	What did we like?	0	2025-09-11 06:39:30.137535+00	2025-09-11 06:39:30.137535+00
01a341c6-4799-418f-bf85-618942dc3eda	4d93ac22-8886-4197-8485-c07c81b13a84	Learned	What did we learn?	1	2025-09-11 06:39:30.137535+00	2025-09-11 06:39:30.137535+00
aac004d2-e8df-41d4-b6e0-4e60d7940e40	4d93ac22-8886-4197-8485-c07c81b13a84	Lacked	What was missing or lacking?	2	2025-09-11 06:39:30.137535+00	2025-09-11 06:39:30.137535+00
c69c2d6b-2600-4b92-b533-0d16b0effee7	4d93ac22-8886-4197-8485-c07c81b13a84	Longed For	What did we long for?	3	2025-09-11 06:39:30.137535+00	2025-09-11 06:39:30.137535+00
652e6cc0-e343-4c01-ba6d-ae868e40545a	7be3d165-e2db-40fc-90cf-0afc21f54bf5	Liked	What did we pg_dump: processing data for table "public.retrospectives"
pg_dump: dumping contents of table "public.retrospectives"
pg_dump: processing data for table "public.risk_register"
pg_dump: dumping contents of table "public.risk_register"
like?	0	2025-09-12 05:25:29.969085+00	2025-09-12 05:25:29.969085+00
56af00e8-3641-44e8-9db6-aee3244c8147	7be3d165-e2db-40fc-90cf-0afc21f54bf5	Learned	What did we learn?	1	2025-09-12 05:25:29.969085+00	2025-09-12 05:25:29.969085+00
ec640864-9aa0-4626-9144-17f3cbc6e372	7be3d165-e2db-40fc-90cf-0afc21f54bf5	Lacked	What was missing or lacking?	2	2025-09-12 05:25:29.969085+00	2025-09-12 05:25:29.969085+00
ef7b9bf8-884b-4d3c-8b34-588937ffd269	7be3d165-e2db-40fc-90cf-0afc21f54bf5	Longed For	What did we long for?	3	2025-09-12 05:25:29.969085+00	2025-09-12 05:25:29.969085+00
a45a2bd5-3370-419e-bec7-54ac96e9e691	87dd231c-54e4-4c6d-aa85-bdeaf6762ea7	Keep	What should we continue doing?	0	2025-09-12 06:29:42.158582+00	2025-09-12 06:29:42.158582+00
d51471fc-d183-4274-9032-9d9c5baaa33a	87dd231c-54e4-4c6d-aa85-bdeaf6762ea7	Improve	What could be improved?	1	2025-09-12 06:29:42.158582+00	2025-09-12 06:29:42.158582+00
49edc1ae-0194-4508-a9a4-9de67178194b	87dd231c-54e4-4c6d-aa85-bdeaf6762ea7	Start	What should we try next?	2	2025-09-12 06:29:42.158582+00	2025-09-12 06:29:42.158582+00
a34233d7-ac6c-461b-9612-1e0456225d14	87dd231c-54e4-4c6d-aa85-bdeaf6762ea7	Stop	What should we avoid?	3	2025-09-12 06:29:42.158582+00	2025-09-12 06:29:42.158582+00
611b7bb0-a0aa-430e-8491-3dea3d7d4fbc	76647831-7e1f-4dc5-ae49-74e9ebcdcafa	Liked	What did we like?	0	2025-09-19 13:40:07.465722+00	2025-09-19 13:40:07.465722+00
16376262-482a-41ab-a4b1-4b8bef219d25	76647831-7e1f-4dc5-ae49-74e9ebcdcafa	Learned	What did we learn?	1	2025-09-19 13:40:07.465722+00	2025-09-19 13:40:07.465722+00
0e5a7256-2dff-45bd-b838-ddd95b192cb9	76647831-7e1f-4dc5-ae49-74e9ebcdcafa	Lacked	What was missing or lacking?	2	2025-09-19 13:40:07.465722+00	2025-09-19 13:40:07.465722+00
8e1a74a7-1d77-4db4-851a-b9f5da980d55	76647831-7e1f-4dc5-ae49-74e9ebcdcafa	Longed For	What did we long for?	3	2025-09-19 13:40:07.465722+00	2025-09-19 13:40:07.465722+00
\.


--
-- TOC entry 3984 (class 0 OID 123161)
-- Dependencies: 242
-- Data for Name: retrospectives; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.retrospectives (id, iteration_id, framework, project_id, created_by, created_at, updated_at, department_id, status) FROM stdin;
40ac618a-7a6f-46b4-ad39-dcff102a7e7f	Q1 2024	kiss	f4554466-37e2-4f52-afb7-174eafd9ac0f	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:24:44.900132+00	2025-09-08 16:24:44.900132+00	3af3b0f4-adca-4f11-826c-20ed36b31d46	active
4d93ac22-8886-4197-8485-c07c81b13a84	Q1-it1	4ls	c45fc909-075e-4c68-8471-14e78f438149	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:39:30.030946+00	2025-09-11 06:39:30.030946+00	3af3b0f4-adca-4f11-826c-20ed36b31d46	active
7be3d165-e2db-40fc-90cf-0afc21f54bf5	Q1-I1	4ls	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:25:29.860009+00	2025-09-12 05:25:29.860009+00	3af3b0f4-adca-4f11-826c-20ed36b31d46	active
87dd231c-54e4-4c6d-aa85-bdeaf6762ea7	Q1 It1	kiss	0dda829d-8923-4b93-9f24-a728d198803d	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:29:42.045445+00	2025-09-12 06:29:42.045445+00	3af3b0f4-adca-4f11-826c-20ed36b31d46	active
76647831-7e1f-4dc5-ae49-74e9ebcdcafa	yy	4ls	636c6d59-2c07-4e27-a789-9dd4f9db93d1	00000000-0000-0000-0000-000000000000	2025-09-19 13:40:07.43059+00	2025-09-19 13:40:07.43059+00	\N	active
\.


--
-- TOC entry 3985 (class 0 OID 123176)
-- Dependencies: 244
-- Data for Name: risk_register; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.risk_register (id, project_id, created_by, department_id, risk_code, title, description, category, cause, consequence, likelihood, impact, owner, response_strategy, mitigation_plan, contingency_plan, status, identified_date, last_updated, next_review_date, residual_likelihood, residual_impact, notes, created_at, updated_at) FROM stdin;
053881d9-2cc9-4656-87f5-b050e6b7b818	f4554466-37e2-4f52-afb7-174eafd9ac0f	6dc39f1e-2af3-4b78-8488-317d90f4f538	3af3b0f4-adca-4f11-826c-20ed36b31d46	R1	Auth loop persists after fix	\N	Technical	\N	\N	4	3	Dev Lead	Avoid	{"Add fallback handling"}	\N	Closed	2025-09-08	2025-09-08	\N	\N	\N	\N	2pg_dump: processing data for table "public.stakeholders"
pg_dump: dumping contents of table "public.stakeholders"
025-09-08 16:17:33.030752+00	2025-09-08 16:18:09.319207+00
f8e2026e-17fc-45e7-aeea-f4e973f5842a	c45fc909-075e-4c68-8471-14e78f438149	6dc39f1e-2af3-4b78-8488-317d90f4f538	3af3b0f4-adca-4f11-826c-20ed36b31d46	Roo1	Devlopment Dealy	\N	Technical	\N	\N	2	3	\N	Transfer	\N	\N	Open	2025-09-11	2025-09-11	2025-09-17	\N	\N	\N	2025-09-11 06:32:41.334589+00	2025-09-11 06:32:41.334589+00
cff9d2ab-4661-45c3-a0ad-0976bc6b837e	0dda829d-8923-4b93-9f24-a728d198803d	6dc39f1e-2af3-4b78-8488-317d90f4f538	3af3b0f4-adca-4f11-826c-20ed36b31d46	R001	Technical Debt	\N	Technical	\N	\N	3	3	\N	\N	{"Action 1"}	\N	In Progress	2025-09-12	2025-09-12	2025-09-19	\N	\N	\N	2025-09-12 06:23:54.88736+00	2025-09-12 06:23:54.88736+00
c8e37b5e-fa5c-48f7-8793-b4c8c29868ef	37e8b9a1-5209-4428-804f-6a879d557bd6	6dc39f1e-2af3-4b78-8488-317d90f4f538	3af3b0f4-adca-4f11-826c-20ed36b31d46	R001	Development  Delay	Welcome on board!!!\n\nLet’s get you started with your new adventure within our company.\n\nYou will be soon joining us. You can already start the journey by connecting here to our employee portal.	Technical	Welcome on board!!!\n\nLet’s get you started with your new adventure within our company.\n\nYou will be soon joining us. You can already start the journey by connecting here to our employee portal.	Welcome on board!!!\n\nLet’s get you started with your new adventure within our company.\n\nYou will be soon joining us. You can already start the journey by connecting here to our employee portal.	3	3	\N	Transfer	{Action1}	\N	In Progress	2025-09-12	2025-09-12	2025-09-19	\N	\N	\N	2025-09-12 12:24:26.034064+00	2025-09-12 12:24:26.034064+00
0f91894a-93a2-4c10-b2fb-7f52e1161103	636c6d59-2c07-4e27-a789-9dd4f9db93d1	6dc39f1e-2af3-4b78-8488-317d90f4f538	3af3b0f4-adca-4f11-826c-20ed36b31d46	R-001s	Avionics Hardware Delivery Delayss	Supplier lead-time issues may delay delivery of critical cockpit display units.	\N	Limited supplier base and global semiconductor shortage.	Project schedule slippage by 4–6 weeks.	3	4	Procurement Manager	Mitigate	{"Identify alternate vendors, expedite shipping, buffer stock."}	Reschedule integration activities, allocate temporary test units.	Open	2025-09-07	2025-09-19	2025-09-30	\N	\N	\N	2025-09-07 18:23:09.278515+00	2025-09-19 11:17:05.358+00
b6f1c1fb-137b-4c82-875a-fc2a83815aaa	636c6d59-2c07-4e27-a789-9dd4f9db93d1	6dc39f1e-2af3-4b78-8488-317d90f4f538	3af3b0f4-adca-4f11-826c-20ed36b31d46	R-002	Certification Non-Compliances	New cockpit systems may fail to meet EASA/FAA certification standards.	\N	Design deviations from certified standards.	Rework effort, certification delays, cost increase.	4	4	Certification & Compliance Officer	Avoid	{"Early compliance checks, certification workshops, frequent audits."}	Allocate budget for redesign & documentation updates.	Open	2025-09-07	2025-09-19	2025-10-01	\N	\N	Regulatory	2025-09-07 18:24:49.08579+00	2025-09-19 11:17:15.362+00
\.


--
-- TOC entry 3986 (class 0 OID 123191)
-- Dependencies: 245
-- Data for Name: stakeholders; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.stakeholders (id, project_id, name, email, department, raci, influence_level, notes, created_at, updated_at, created_by) FROM stdin;
2a48457f-4228-4a33-9b45-446f935e0476	636c6d59-2c07-4e27-a789-9dd4f9db93d1	Chief Project Manager	\N	Program Management	Accountable	High	Oversees overall modernization project, budget, and deadlines.	2025-09-07 18:18:29.24515+00	2025-09-07 18:18:29.24515+00	6dc39f1e-2af3-4b78-8488-317d90f4f538
67e2e881-ab7b-4840-a40d-f1349dabb340	636c6d59-2c07-4e27-a789-9dd4f9db93d1	Lead Avionics Engineer	\N	Avionics & Electrical Systems	Responsible	High	\N	2025-09-07 18:18:49.916205+00	2025-09-07 18:18:49.916205+00	6dc39f1e-2af3-4b78-8488-317d90f4f538
3136e9de-f135-4682-a2db-8632e619e0f6	636c6d59-2c07-4e27-a789-9dd4f9db93d1	Certification & Compliance Officer	\N	: Airworthiness & Certification	Consulted	High	Ensures compliance with EASA/FAA standards for cockpit modernization.	2025-09-07 18:19:17.529909+00	2025-09-07 18:19:17.529909+00	6dc39f1e-2af3-4b78-8488-317d90f4f538
26294eb1-5f9d-47af-b884-1pg_dump: processing data for table "public.task_backlog"
pg_dump: dumping contents of table "public.task_backlog"
9c35a291c55	636c6d59-2c07-4e27-a789-9dd4f9db93d1	Test Pilot	\N	Flight Operations	Consulted	Medium	Provides operational feedback during mock-up and test flights.	2025-09-07 18:19:50.384924+00	2025-09-07 18:19:50.384924+00	6dc39f1e-2af3-4b78-8488-317d90f4f538
f1318628-b66d-4bfc-9dfe-46a3374cef86	636c6d59-2c07-4e27-a789-9dd4f9db93d1	Quality Assurance Manager	\N	Quality & Testing	\N	Medium	Oversees testing protocols, risk assessments, and QA documentation.	2025-09-07 18:20:20.593917+00	2025-09-07 18:20:20.593917+00	6dc39f1e-2af3-4b78-8488-317d90f4f538
232456e7-aa96-40bf-b888-25f2997db647	636c6d59-2c07-4e27-a789-9dd4f9db93d1	Sagar Sharma	\N	A	Accountable	Medium	\N	2025-09-16 03:41:32.031783+00	2025-09-16 03:41:32.031783+00	6dc39f1e-2af3-4b78-8488-317d90f4f538
0f69082d-9115-493d-b1ed-fc22ee0ab0ed	636c6d59-2c07-4e27-a789-9dd4f9db93d1	John Doe	test@fix.com	Project Management	Responsible	High	Testing the new stakeholder creation feature, ensuring all fields are correctly populated.	2025-09-16 04:08:34.000303+00	2025-09-16 04:08:34.000303+00	6dc39f1e-2af3-4b78-8488-317d90f4f538
1265d151-0108-4fb5-9c18-9be6c739e55f	636c6d59-2c07-4e27-a789-9dd4f9db93d1	John Doe	john.doe@example.com	Engineering	Responsible	\N	This is a test stakeholder added for automated testing.	2025-09-16 04:11:54.542679+00	2025-09-16 04:11:54.542679+00	6dc39f1e-2af3-4b78-8488-317d90f4f538
92a41961-428a-44c4-a9ec-502d157ec193	636c6d59-2c07-4e27-a789-9dd4f9db93d1	Test Stakeholder Fix	test@fix.com	Project Manager	Responsible	High	This is a test stakeholder added for automated testing.	2025-09-16 04:14:35.207384+00	2025-09-16 04:14:35.207384+00	6dc39f1e-2af3-4b78-8488-317d90f4f538
ff5a3a13-0f26-49d9-8e6c-3633d38ba638	636c6d59-2c07-4e27-a789-9dd4f9db93d1	Test Stakeholder Fix	test@fix.com	Project Manager	Responsible	High	Testing the fix for stakeholder creation and ensuring data persistence.	2025-09-16 04:24:59.052187+00	2025-09-16 04:24:59.052187+00	6dc39f1e-2af3-4b78-8488-317d90f4f538
e9fdd367-c4ca-4e46-b8f5-6d5404c544af	636c6d59-2c07-4e27-a789-9dd4f9db93d1	SagarS	ms86100@gmail.com	ABC	Accountable	Critical	\N	2025-09-20 03:21:07.995307+00	2025-09-20 06:29:49.054+00	6dc39f1e-2af3-4b78-8488-317d90f4f538
\.


--
-- TOC entry 3987 (class 0 OID 123201)
-- Dependencies: 246
-- Data for Name: task_backlog; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.task_backlog (id, title, description, project_id, created_by, created_at, updated_at, priority, status, owner_id, target_date, source_type, source_id, department_id, jira_synced, jira_issue_key, jira_issue_id, jira_sync_enabled, jira_last_sync) FROM stdin;
4e02f0d2-6b75-4719-8eec-0d1e87743996	Do we need to extend dashboard analytics (e.g., trendline view)?	Converted from action item - Discussion: Set up monitoring- P Stackholder	f4554466-37e2-4f52-afb7-174eafd9ac0f	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:20:06.792009+00	2025-09-08 16:20:06.792009+00	medium	backlog	8958c7c6-5f79-4b29-a809-c7a69ef5ef97	2025-09-23	action_item	\N	3af3b0f4-adca-4f11-826c-20ed36b31d46	f	\N	\N	f	\N
2e460757-15ca-4cde-8d91-b75a9c057775	Should we prioritize fixing login/auth or analytics first?	Converted from action item - Discussion: Set up monitoring- P Stackholder	f4554466-37e2-4f52-afb7-174eafd9ac0f	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:20:07.206846+00	2025-09-08 16:20:07.206846+00	medium	backlog	cde6f1f6-d7d3-4ae4-9d7c-2ea960634cac	2025-09-23	action_item	\N	3af3b0f4-adca-4f11-826c-20ed36b31d46	f	\N	\N	f	\N
db3f7a2c-4d63-475d-b21d-ca7f1381bdc1	Avionics Integration & Testing	Created from retrospective action item.\n\nOriginal card: "Avionics Integration & Testing"\nWhen: Q1 2024\nWho: Kiran	f4554466-37e2-4f52-afb7-174eafd9ac0f	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:27:15.864755+00	2025-09-08 16:27:15.864755+00	medium	backlog	\N	\N	manual	\N	3af3b0f4-adca-4f11-826c-20ed36b31d46	f	\N	\N	f	\N
f1349815-7d18-4c35-a63e-a42fc361d518	Plan A	Converted from action item - Discussion: Stackholder Discussion	c45fc909-075e-4c68-8471-14e78f438149	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:35:05.53pg_dump: processing data for table "public.task_status_history"
pg_dump: dumping contents of table "public.task_status_history"
2312+00	2025-09-11 06:35:05.532312+00	medium	backlog	9282cd32-6d1a-4999-89e4-a2dc4a36c1a4	2025-09-17	action_item	\N	3af3b0f4-adca-4f11-826c-20ed36b31d46	f	\N	\N	f	\N
40e38cd4-6e6a-4344-b172-f0e9f770af7d	Find  another developer	Converted from action item - Discussion: Stackholder Discussion	c45fc909-075e-4c68-8471-14e78f438149	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:35:00.862497+00	2025-09-11 06:35:36.285079+00	medium	done	9282cd32-6d1a-4999-89e4-a2dc4a36c1a4	2025-09-24	action_item	\N	3af3b0f4-adca-4f11-826c-20ed36b31d46	f	\N	\N	f	\N
7b24906f-62c1-4600-9df6-77e3a194747f	I like eating	Created from retrospective action item.\n\nOriginal card: "I like eating"\nWhen: Sprint 1\nWho: Anita	c45fc909-075e-4c68-8471-14e78f438149	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:40:39.047346+00	2025-09-11 06:40:39.047346+00	medium	backlog	\N	\N	manual	\N	3af3b0f4-adca-4f11-826c-20ed36b31d46	f	\N	\N	f	\N
fd7957f2-beb5-42fb-b7c5-2574cb089455	Action1	Converted from action item - Discussion: SM	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:27:05.224396+00	2025-09-12 05:28:29.387442+00	medium	done	28a52e60-b35a-474f-a038-fb71d3ab8b23	2025-09-25	action_item	\N	3af3b0f4-adca-4f11-826c-20ed36b31d46	f	\N	\N	f	\N
59dbc29e-3e91-4d3f-9ff0-d7eca825c57d	Action 1 Derived from a meeting	Converted from action item - Discussion: Stackholder Review meeting	0dda829d-8923-4b93-9f24-a728d198803d	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:25:37.549951+00	2025-09-12 06:26:39.421698+00	medium	done	bc4c355c-04fc-4184-83a8-f76dab9058b9	2025-09-17	action_item	\N	3af3b0f4-adca-4f11-826c-20ed36b31d46	f	\N	\N	f	\N
a709b230-bc99-48b3-a3a8-f5a366a081b6	Action 1 importnat 	Created from retrospective action item.\n\nOriginal card: "Action 1 importnat "\nWhen: Next Milestone \nWho: Sagar	0dda829d-8923-4b93-9f24-a728d198803d	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:30:27.603244+00	2025-09-12 06:30:57.284108+00	medium	done	\N	\N	manual	\N	3af3b0f4-adca-4f11-826c-20ed36b31d46	f	\N	\N	f	\N
dd8985cf-179c-4396-bd45-fa4774d281e4	Action 1=> to do finance health  check 	Converted from action item - Discussion: Stackholder Streeming 	37e8b9a1-5209-4428-804f-6a879d557bd6	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:28:35.032564+00	2025-09-12 12:29:09.230727+00	medium	done	87a091f6-523a-430d-9854-3a94caf7bcc2	2025-09-19	action_item	\N	3af3b0f4-adca-4f11-826c-20ed36b31d46	f	\N	\N	f	\N
e875a7b9-44b1-4541-bd73-df48bdc9bdbf	hi todo		3a37fa72-ac39-463c-a923-e475f1423373	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-20 10:21:16.223813+00	2025-09-20 10:21:16.223813+00	medium	todo	\N	\N	jira	\N	\N	t	SAG-18	10071	t	2025-09-20 10:21:16.186+00
16a1a242-cc36-43df-8075-0922d0e13340	Prepare gap analysis document comparing project deliverables vs EASA/FAA standards.	Converted from action item - Discussion: Certification Strategy Alignment	3a37fa72-ac39-463c-a923-e475f1423373	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-20 10:21:46.36345+00	2025-09-20 10:21:46.36345+00	medium	todo	\N	\N	jira	\N	\N	t	SAG-17	10070	t	2025-09-20 10:21:46.327+00
ef72a0b5-b5da-46c9-b2ef-0901b5743834	Allocate budget/time buffer for re-work if compliance gaps are identified.	compliance gaps are identified.	3a37fa72-ac39-463c-a923-e475f1423373	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-20 10:22:13.131426+00	2025-09-20 10:22:13.131426+00	high	todo	\N	\N	jira	\N	\N	t	SAG-16	10069	t	2025-09-20 10:22:13.095+00
\.


--
-- TOC entry 3988 (class 0 OID 123214)
-- Dependencies: 247
-- Data for Name: task_status_history; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.task_status_history (id, task_id, old_status, new_status, changed_by, changed_at, notes, created_at) FROM stdin;
35d500b8-f6f0-4d19-9a1b-d132c5310296	b27b01d0-c13a-4776-b61a-5941c67a249e	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-27 15:28:36.045172+00	\N	2025-08-27 15:28:36.045172+00
c9465fbc-6e47-47b2-9f47-b466473699a5	3575a8d5-5286-4737-8a06-ec6ab0a0c2a5	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-27 15:28:40.131732+00	\N	2025-08-27 15:28:40.131732+00
88082764-7ebe-4883-900f-fd8f13474d21	7664d5c3-6421-40e8-80a4-9756aac7d62b	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-27 15:30:25.404448+00	\N	2025-08-27 15:30:25.404448+00
f0b0b3e1-cb2e-4f77-83c3-c307b25cac43	8c3dea9f-d778-402e-8884-7e8b0b4f6cdf	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-27 15:30:39.118653+00	\N	2025-08-27 15:30:39.118653+00
5b6cd94a-d8f7-46cd-a9c0-d3f61ef0652f	3575a8d5-5286-4737-8a06-ec6ab0a0c2a5	in_progress	todo	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-27 15:35:24.179339+00	\N	2025-08-27 15:35:24.179339+00
2a20eeb5-4a43-4bdb-94b8-1a13c6fd36e6	7664d5c3-6421-40e8-80a4-9756aac7d62b	blocked	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-27 15:35:37.894434+00	\N	2025-08-27 15:35:37.894434+00
424921f8-1611-44df-9886-702d789bafc8	8f9d8999-60ac-4bad-bd20-119fe654bd43	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-27 15:35:48.640947+00	\N	2025-08-27 15:35:48.640947+00
856a0284-d731-442d-95b4-f58ca06f04f6	8f9d8999-60ac-4bad-bd20-119fe654bd43	blocked	todo	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 03:10:41.294026+00	\N	2025-08-30 03:10:41.294026+00
443b8628-4e04-4e01-b4f5-8baaba7b489a	b27b01d0-c13a-4776-b61a-5941c67a249e	blocked	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 03:10:48.440159+00	\N	2025-08-30 03:10:48.440159+00
ce88dc48-3537-49d9-8efc-3624d02e32a5	af38891f-8c2c-4ecd-acf4-a2df6abbd6af	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 12:36:05.532045+00	\N	2025-08-30 12:36:05.532045+00
39184847-d884-4636-b8eb-b7806d84bc45	e2264a07-dfed-4280-9e12-a277c8d37ec1	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 12:36:10.718116+00	\N	2025-08-30 12:36:10.718116+00
7344c134-5e38-431e-8365-e8c7d8ebb920	e58aab06-6e97-4270-8f31-cccd8af8b238	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 12:36:17.569552+00	\N	2025-08-30 12:36:17.569552+00
793964e3-92f6-42ec-a98f-9cf118e316ad	d006285d-1a0d-4ca9-a7b4-cfc654628185	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 13:07:08.853302+00	\N	2025-08-30 13:07:08.853302+00
38965274-1745-45c3-8327-a423f58e51af	bb4d81f2-a088-447f-96df-036b6490bb83	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 13:07:15.607936+00	\N	2025-08-30 13:07:15.607936+00
b86864ed-35ec-4ae7-a3e7-95f12aec2b6c	ddef89e5-02fd-4d6c-854c-e39f8caa1371	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:26:56.851456+00	\N	2025-09-07 16:26:56.851456+00
d57d3605-ae13-4968-b5d3-f653d30449f9	ddef89e5-02fd-4d6c-854c-e39f8caa1371	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:26:56.851456+00	\N	2025-09-07 16:26:56.851456+00
f6ec4252-5ece-407d-a8a2-b0147a81a8d9	ddef89e5-02fd-4d6c-854c-e39f8caa1371	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:26:56.961001+00	\N	2025-09-07 16:26:56.961001+00
1c60f452-8108-4806-a2e9-7eed470c1314	6ddeff4a-c9c8-4794-a31a-c34f69b80c65	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:26:58.707807+00	\N	2025-09-07 16:26:58.707807+00
a8b4b89c-9025-4354-9235-2c137b715463	6ddeff4a-c9c8-4794-a31a-c34f69b80c65	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:26:58.707807+00	\N	2025-09-07 16:26:58.707807+00
cf9aae7e-d1c5-48dd-a2b4-de9d58435b15	6ddeff4a-c9c8-4794-a31a-c34f69b80c65	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:26:58.793888+00	\N	2025-09-07 16:26:58.793888+00
cf209f32-02b1-4204-a41e-03e8e4266ec4	884f91f3-1ae7-4747-8b12-853c682b5a01	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:27:00.942151+00	\N	2025-09-07 16:27:00.942151+00
94118237-0283-408b-94b8-92ee649b7b1f	884f91f3-1ae7-4747-8b12-853c682b5a01	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:27:00.942151+00	\N	2025-09-07 16:27:00.942151+00
1c6afcfc-0141-4022-9a94-c334576ec1c7	884f91f3-1ae7-4747-8b12-853c682b5a01	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 16:27:01.035901+00	\N	2025-09-07 16:27:01.035901+00
f2195984-1500-4df7-973e-f64d00986be8	adf0d942-488a-4c35-8d64-08eaa79e8803	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 15:58:37.954923+00	\N	2025-09-08 15:58:37.954923+00
4d1cfac7-5dc6-4e9a-a091-80550497267b	adf0d942-488a-4c35-8d64-08eaa79e8803	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 15:58:37.954923+00	\N	2025-09-08 15:58:37.954923+00
4fe7f11d-d7b0-4996-848e-96ff064dc492	adf0d942-488a-4c35-8d64-08eaa79e8803	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 15:58:38.072218+00	\N	2025-09-08 15:58:38.072218+00
bb17bc97-40a0-4b1b-9bcf-dc8fedbf92df	1620f025-f7f8-4dc4-ad10-c6f141f9aabe	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:11:08.869607+00	\N	2025-09-08 16:11:08.869607+00
8c2e7ef9-4c9d-4c5d-a99b-a97e7dc92d27	1620f025-f7f8-4dc4-ad10-c6f141f9aabe	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:11:08.869607+00	\N	2025-09-08 16:11:08.869607+00
b010968c-9f9f-48a6-b8d2-ffecf2a2a3d1	1620f025-f7f8-4dc4-ad10-c6f141f9aabe	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:11:08.96959+00	\N	2025-09-08 16:11:08.96959+00
8619e73c-751c-468d-aa94-05759c094942	3e446909-6dbe-4652-aa71-67dc95545f22	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:11:18.574992+00	\N	2025-09-08 16:11:18.574992+00
64d3e167-8ff7-449e-9eb4-54945cbbba17	3e446909-6dbe-4652-aa71-67dc95545f22	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:11:18.574992+00	\N	2025-09-08 16:11:18.574992+00
cde04e27-058e-4deb-9070-5a22feeb5fbd	3e446909-6dbe-4652-aa71-67dc95545f22	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:11:18.712322+00	\N	2025-09-08 16:11:18.712322+00
568a57ee-9c63-42bc-977f-ff2abc93865e	4a67df02-3a16-4f9d-b627-d98c9c002a42	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:11:26.638946+00	\N	2025-09-08 16:11:26.638946+00
70b0231f-ce47-4397-b82e-109c2a054208	4a67df02-3a16-4f9d-b627-d98c9c002a42	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:11:26.638946+00	\N	2025-09-08 16:11:26.638946+00
04250174-79f8-425c-96ca-3f483e0b5cde	4a67df02-3a16-4f9d-b627-d98c9c002a42	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:11:26.753052+00	\N	2025-09-08 16:11:26.753052+00
64ad5533-58fd-41b5-b0c3-4d0348955c99	f3a36411-cf0f-45de-b73e-da75ea952966	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:11:31.789484+00	\N	2025-09-08 16:11:31.789484+00
1180d3bf-98a1-4649-a362-233f561c7be7	f3a36411-cf0f-45de-b73e-da75ea952966	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:11:31.789484+00	\N	2025-09-08 16:11:31.789484+00
f694757d-c251-441e-bbe6-17df76ccf269	f3a36411-cf0f-45de-b73e-da75ea952966	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:11:32.04158+00	\N	2025-09-08 16:11:32.04158+00
7b8b26eb-13ad-4e10-87b3-46eaddef4d23	7031474f-5c9f-43ab-acab-db50d2e2f068	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-09 08:28:49.586803+00	\N	2025-09-09 08:28:49.586803+00
2d514143-ae61-4272-8a5c-189d1dcac747	7031474f-5c9f-43ab-acab-db50d2e2f068	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-09 08:28:49.586803+00	\N	2025-09-09 08:28:49.586803+00
897499a3-e1c5-422a-8194-3efb47851a3f	7031474f-5c9f-43ab-acab-db50d2e2f068	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-09 08:28:50.087871+00	\N	2025-09-09 08:28:50.087871+00
a5a648ee-69a1-4b11-a556-04b866332080	4a67df02-3a16-4f9d-b627-d98c9c002a42	blocked	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-09 08:29:00.817436+00	\N	2025-09-09 08:29:00.817436+00
0e26dffe-a2e8-413b-801c-43243e6d17a2	4a67df02-3a16-4f9d-b627-d98c9c002a42	blocked	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-09 08:29:00.817436+00	\N	2025-09-09 08:29:00.817436+00
ec3c40df-97e1-4555-99c8-de717ea3b6d2	4a67df02-3a16-4f9d-b627-d98c9c002a42	blocked	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-09 08:29:00.996542+00	\N	2025-09-09 08:29:00.996542+00
6524cd0d-11f5-4527-becc-7b57ea32bd62	75bbef7c-7ab7-477e-835a-2fe96ff6b675	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:30:59.584871+00	\N	2025-09-11 06:30:59.584871+00
e71e22ab-b6e7-4c5a-8876-b14b7c7b09da	75bbef7c-7ab7-477e-835a-2fe96ff6b675	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:30:59.584871+00	\N	2025-09-11 06:30:59.584871+00
4b51ccbb-8aaa-4697-93d5-5ed8c1e8c4eb	75bbef7c-7ab7-477e-835a-2fe96ff6b675	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:30:59.689095+00	\N	2025-09-11 06:30:59.689095+00
d72bc74e-62e8-403b-a7f7-9c63adfd6e54	bb527d75-82a9-4eaa-9acc-4a7ff501c920	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:31:04.38751+00	\N	2025-09-11 06:31:04.38751+00
44d5065f-e346-4d2d-9289-0298f0034aa3	bb527d75-82a9-4eaa-9acc-4a7ff501c920	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:31:04.38751+00	\N	2025-09-11 06:31:04.38751+00
85906de3-d61e-408b-9d42-3d681f4634a4	bb527d75-82a9-4eaa-9acc-4a7ff501c920	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:31:04.741887+00	\N	2025-09-11 06:31:04.741887+00
1ef2376b-58cb-4b4a-9791-9b948d92f348	cea2d2cc-3ccc-4fe3-934f-ec428a6b8995	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:31:08.125261+00	\N	2025-09-11 06:31:08.125261+00
edd429f4-d15a-46c5-873f-674711c308a6	cea2d2cc-3ccc-4fe3-934f-ec428a6b8995	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:31:08.125261+00	\N	2025-09-11 06:31:08.125261+00
78529d64-87b4-419e-b891-1fc987d3c31f	cea2d2cc-3ccc-4fe3-934f-ec428a6b8995	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:31:08.255309+00	\N	2025-09-11 06:31:08.255309+00
0f5817ad-d8fd-4c5f-aa4f-603cb4ba2bc2	75bbef7c-7ab7-477e-835a-2fe96ff6b675	in_progress	todo	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:31:15.083058+00	\N	2025-09-11 06:31:15.083058+00
a5c42daf-f0db-4937-b347-39b903b9bffb	75bbef7c-7ab7-477e-835a-2fe96ff6b675	in_progress	todo	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:31:15.083058+00	\N	2025-09-11 06:31:15.083058+00
25c6d5b9-261b-465d-9efb-2cbe8ed2866d	75bbef7c-7ab7-477e-835a-2fe96ff6b675	in_progress	todo	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:31:15.205657+00	\N	2025-09-11 06:31:15.205657+00
049b7e0a-329d-40e2-925b-f83e6284a547	fc93d488-7c0c-4fdc-84cb-42b41dfb9bf6	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:20:44.449455+00	\N	2025-09-12 05:20:44.449455+00
6d4e12af-575d-4810-be51-9b74afbb749f	fc93d488-7c0c-4fdc-84cb-42b41dfb9bf6	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:20:44.449455+00	\N	2025-09-12 05:20:44.449455+00
b8250e06-a8cf-418e-97e2-ef37f914fc45	fc93d488-7c0c-4fdc-84cb-42b41dfb9bf6	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:20:44.682786+00	\N	2025-09-12 05:20:44.682786+00
75ac92bd-d518-4e4d-8858-90e1c0a3aefa	6e8213b3-39a2-4da6-ad16-40e4dd875722	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:20:48.43948+00	\N	2025-09-12 05:20:48.43948+00
6ef014e6-9511-4e14-ae57-4899c5160568	6e8213b3-39a2-4da6-ad16-40e4dd875722	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:20:48.43948+00	\N	2025-09-12 05:20:48.43948+00
ff40d5a2-e068-47cf-857a-2a20e725adff	6e8213b3-39a2-4da6-ad16-40e4dd875722	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:20:48.543406+00	\N	2025-09-12 05:20:48.543406+00
bd658d3f-2577-4ac4-9736-307b1a64ee40	9d0c44cd-2183-43b2-8342-a52c1f70dfa9	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:20:52.038263+00	\N	2025-09-12 05:20:52.038263+00
3beb14c2-bc61-4f23-bd8e-78ceeadcbd88	9d0c44cd-2183-43b2-8342-a52c1f70dfa9	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:20:52.038263+00	\N	2025-09-12 05:20:52.038263+00
6fbe1a08-8a9e-4ba7-8c40-135e6dc2f1d0	9d0c44cd-2183-43b2-8342-a52c1f70dfa9	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:20:52.126925+00	\N	2025-09-12 05:20:52.126925+00
7a61cdd4-ed93-4cb0-83b7-260e4bd4ee75	ddaf31b2-4187-48b7-948d-9483efa03596	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:20:48.017892+00	\N	2025-09-12 06:20:48.017892+00
dfd7f48a-7b13-4904-ab8a-cca6582249cc	ddaf31b2-4187-48b7-948d-9483efa03596	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:20:48.017892+00	\N	2025-09-12 06:20:48.017892+00
7b2dc562-4150-4d11-9c32-86f3671694d4	ddaf31b2-4187-48b7-948d-9483efa03596	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:20:48.249841+00	\N	2025-09-12 06:20:48.249841+00
e830ba84-7e47-4752-a814-107152b8f412	f299b868-bfa1-4501-9cdb-4c0e18fdb630	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:20:51.762196+00	\N	2025-09-12 06:20:51.762196+00
866ce082-fe6e-44c3-81f1-d3843dccad30	f299b868-bfa1-4501-9cdb-4c0e18fdb630	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:20:51.762196+00	\N	2025-09-12 06:20:51.762196+00
10c4c710-eeec-4340-aa38-f594a29b187c	f299b868-bfa1-4501-9cdb-4c0e18fdb630	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:20:52.05183+00	\N	2025-09-12 06:20:52.05183+00
3a27f602-921c-40f9-baba-1fd24fa0705b	a641dea5-9f1b-42c0-b8e9-f9bd40a9e2e6	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:20:54.735095+00	\N	2025-09-12 06:20:54.735095+00
43b18809-8466-4753-ad4b-fe4881a60309	a641dea5-9f1b-42c0-b8e9-f9bd40a9e2e6	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:20:54.735095+00	\N	2025-09-12 06:20:54.735095+00
47123447-894f-4d29-a1c5-5ffd9634f3b9	a641dea5-9f1b-42c0-b8e9-f9bd40a9e2e6	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 06:20:54.842613+00	\N	2025-09-12 06:20:54.842613+00
e0745a1a-3f29-42e6-9f64-352ec56740ee	e0c41d46-fdf8-42ae-a033-57cf0bac641b	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:21:30.508791+00	\N	2025-09-12 12:21:30.508791+00
30e7852d-3410-4523-bc22-aac6154543c0	e0c41d46-fdf8-42ae-a033-57cf0bac641b	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:21:30.508791+00	\N	2025-09-12 12:21:30.508791+00
5e1e322f-bda0-4a1b-afd0-cc6c69cd67cf	e0c41d46-fdf8-42ae-a033-57cf0bac641b	todo	blocked	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:21:30.72068+00	\N	2025-09-12 12:21:30.72068+00
7ae0f8b8-93f1-4c4c-bd32-993a7eab1b4b	3542740c-1d6f-491e-8ead-efdeff2f0a74	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:21:34.330219+00	\N	2025-09-12 12:21:34.330219+00
ded0d993-a33a-40fd-9a88-aa469f30b639	3542740c-1d6f-491e-8ead-efdeff2f0a74	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:21:34.330219+00	\N	2025-09-12 12:21:34.330219+00
595407ed-f7c3-4abf-8784-7b4dd43ae580	3542740c-1d6f-491e-8ead-efdeff2f0a74	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:21:34.420845+00	\N	2025-09-12 12:21:34.420845+00
f8cb01f5-d221-46e5-a455-ef21dcc890ee	602f01ca-8083-4691-af06-f90a25841f16	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:21:36.81859+00	\N	2025-09-12 12:21:36.81859+00
5b3780cd-151c-4e3f-9d13-5f8782f82ab2	602f01ca-8083-4691-af06-f90a25841f16	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:21:36.81859+00	\N	2025-09-12 12:21:36.81859+00
7e9e9c5e-da90-4e82-be6d-a9a17aca8eb0	602f01ca-8083-4691-af06-f90a25841f16	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:21:36.934689+00	\N	2025-09-12 12:21:36.934689+00
58d5fc6f-785b-434c-8fdf-6c27a45a9a6a	2d02c8c1-a97e-4948-b1af-e49b8ad5c8ec	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:21:39.713134+00	\N	2025-09-12 12:21:39.713134+00
0931de02-4229-47fc-9de9-c3c657ce0220	2d02c8c1-a97e-4948-b1af-e49b8ad5c8ec	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:21:39.713134+00	\N	2025-09-12 12:21:39.713134+00
02860d56-3eeb-4735-8865-f2cf0fefa937	2d02c8c1-a97e-4948-b1af-e49b8ad5c8ec	todo	completed	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:21:39.799633+00	\N	2025-09-12 12:21:39.799633+00
fba49a7a-00ff-4158-bca3-cfbb8252d971	99f58461-1d1c-46ad-87cd-151935a03678	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:21:42.403155+00	\N	2025-09-12 12:21:42.403155+00
390e4ff3-a8ad-4429-990d-e270502c25af	99f58461-1d1c-46ad-87cd-151935a03678	todo	in_progress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:21:42.403155+00	\N	2025-09-12 12:21:42.403155+00
3d19c19d-d56c-44a0-80e7-a7ac200e07aa	99f58461-1d1c-46ad-87cd-151935a03678	todo	in_propg_dump: processing data for table "public.tasks"
pg_dump: dumping contents of table "public.tasks"
gress	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 12:21:42.517158+00	\N	2025-09-12 12:21:42.517158+00
\.


--
-- TOC entry 3989 (class 0 OID 123222)
-- Dependencies: 248
-- Data for Name: tasks; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.tasks (id, project_id, milestone_id, title, description, status, priority, owner_id, due_date, created_at, updated_at, created_by, department_id, jira_synced, jira_issue_key, jira_issue_id, jira_sync_enabled, jira_last_sync) FROM stdin;
b8e649ef-e240-4520-bd56-7f6f4c44767b	636c6d59-2c07-4e27-a789-9dd4f9db93d1	23637ae1-94be-4671-bb77-c6363351156e	Final Integration & Flight Testing	\N	todo	medium	\N	2025-12-06	2025-09-20 02:44:46.82259+00	2025-09-20 02:44:46.82259+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
753b6df3-894e-4208-afeb-3b527767c448	636c6d59-2c07-4e27-a789-9dd4f9db93d1	029c0318-0ae0-4092-a988-44cbdfed136f	Test Task in Ms1	\N	todo	medium	232456e7-aa96-40bf-b888-25f2997db647	2025-09-23	2025-09-20 02:45:04.281432+00	2025-09-20 02:45:04.281432+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
a95916f3-8841-400d-99dc-3d603d6d8c3f	636c6d59-2c07-4e27-a789-9dd4f9db93d1	029c0318-0ae0-4092-a988-44cbdfed136f	Prepare gap analysis document comparing project deliverables vs EASA/FAA standards.	Converted from action item - Discussion: Certification Strategy Alignment	todo	medium	232456e7-aa96-40bf-b888-25f2997db647	\N	2025-09-20 02:45:05.009417+00	2025-09-20 02:45:05.009417+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
e720e45a-adf9-477d-b134-b0cb51d76368	636c6d59-2c07-4e27-a789-9dd4f9db93d1	029c0318-0ae0-4092-a988-44cbdfed136f	Prepare gap analysis document comparing project deliverables vs EASA/FAA standards.	Converted from action item - Discussion: Certification Strategy Alignment	todo	medium	\N	\N	2025-09-20 02:45:05.735866+00	2025-09-20 02:45:05.735866+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
d273bd76-f95a-489d-9c88-ef521c11844b	636c6d59-2c07-4e27-a789-9dd4f9db93d1	029c0318-0ae0-4092-a988-44cbdfed136f	Establish a compliance tracking matrix (owner: QA Manager).	Converted from action item - Discussion: Certification Strategy Alignment	todo	medium	\N	\N	2025-09-20 02:45:06.099588+00	2025-09-20 02:45:06.099588+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
4532343b-5aa2-45a0-9256-895d7a181eff	636c6d59-2c07-4e27-a789-9dd4f9db93d1	029c0318-0ae0-4092-a988-44cbdfed136f	Engage with regulators early to clarify certification expectations.	Converted from action item - Discussion: Certification Strategy Alignment	todo	medium	\N	\N	2025-09-20 02:45:06.464883+00	2025-09-20 02:45:06.464883+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
c0bcb9ef-4994-4821-8bb9-6d5e90693fb2	636c6d59-2c07-4e27-a789-9dd4f9db93d1	23637ae1-94be-4671-bb77-c6363351156e	hi todo	\N	in_progress	medium	\N	\N	2025-09-19 15:37:35.560756+00	2025-09-20 02:45:39.751+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	t	SAG-18	10071	t	2025-09-19 15:40:36.499+00
d502164e-b0f6-4d46-802f-772b5435bb40	636c6d59-2c07-4e27-a789-9dd4f9db93d1	23637ae1-94be-4671-bb77-c6363351156e	Digital Display Prototype Development	\N	in_progress	medium	\N	2025-12-06	2025-09-20 02:44:45.038205+00	2025-09-20 02:45:41.209+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
103b1086-f971-4f6e-b631-c9bb84250cba	636c6d59-2c07-4e27-a789-9dd4f9db93d1	23637ae1-94be-4671-bb77-c6363351156e	Supplier Evaluation & Component Procurement	\N	in_progress	medium	f1318628-b66d-4bfc-9dfe-46a3374cef86	2025-08-05	2025-09-20 02:44:45.394365+00	2025-09-20 02:45:43.013+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
d649aff4-fbfc-4549-8225-3b904fa57795	636c6d59-2c07-4e27-a789-9dd4f9db93d1	23637ae1-94be-4671-bb77-c6363351156e	Human-Machine Interface (HMI) Redesign	\N	in_progress	medium	\N	2025-12-06	2025-09-20 02:44:46.10591+00	2025-09-20 02:45:44.165+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
c769b931-3d10-4bb2-b540-c0d57b05658c	636c6d59-2c07-4e27-a789-9dd4f9db93d1	23637ae1-94be-4671-bb77-c6363351156e	ystem Integration Testing Plan	\N	in_progress	medium	f1318628-b66d-4bfc-9dfe-46a3374cef86	2025-12-01	2025-09-20 02:44:46.466437+00	2025-09-20 02:45:45.521+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
30099d9f-4999-4dd9-b787-8288997541eb	636c6d59-2c07-4e27-a789-9dd4f9db93d1	23637ae1-94be-4671-bb77-c6363351156e	Cockpit Mock-Up Testing	\N	in_progress	medium	26294eb1-5f9d-47af-b884-19c35a291c55	2025-07-30	2025-09-20 02:44:47.178002+00	2025-09-20 02:45:46.647+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
1c302f4e-a866-4274-b0b7-b8b1f7b9252d	636c6d59-2c07-4e27-a789-9dd4f9db93d1	23637ae1-94be-4671-bb77-c6363351156e	Baseline System Assessment	\N	blocked	medium	\N	2025-12-06	2025-09-20 02:44:47.890507+00	2025-09-20 02:45:47.831+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
db99f202-49be-4473-801f-063a676abcca	636c6d59-2c07-4e27-a789-9dd4f9db93d1	23637ae1-94be-4671-bb77-c6363351156e	Certification Compliance Review	\N	completed	medium	2a48457f-4228-4a33-9b45-446f935e0476	2025-12-06	2025-09-20 02:44:47.532889+00	2025-09-20 02:45:49.165+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
98a49103-f7bc-4a32-8f6b-0b0322326d72	636c6d59-2c07-4e27-a789-9dd4f9db93d1	029c0318-0ae0-4092-a988-44cbdfed136f	Backlog1	\N	completed	medium	\N	\N	2025-09-20 02:45:02.818991+00	2025-09-20 02:45:50.407+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
baf14d4b-fcc8-4f07-b9a3-fcca7248ef72	636c6d59-2c07-4e27-a789-9dd4f9db93d1	029c0318-0ae0-4092-a988-44cbdfed136f	Establish a compliance tracking matrix (owner: QA Manager).	Converted from action item - Discussion: Certification Strategy Alignment	completed	medium	0f69082d-9115-493d-b1ed-fc22ee0ab0ed	\N	2025-09-20 02:45:03.184338+00	2025-09-20 02:45:52.076+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
54b5f129-e520-46d2-a97a-9e69d96cee62	636c6d59-2c07-4e27-a789-9dd4f9db93d1	029c0318-0ae0-4092-a988-44cbdfed136f	Test Replit	\N	completed	medium	f1318628-b66d-4bfc-9dfe-46a3374cef86	2025-09-25	2025-09-20 02:45:03.553854+00	2025-09-20 02:45:54.005+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
6ab40a41-d3e5-44e7-a933-d8f19bcae902	636c6d59-2c07-4e27-a789-9dd4f9db93d1	029c0318-0ae0-4092-a988-44cbdfed136f	Requirements Gathering & Stakeholder Interviews	\N	completed	medium	\N	2025-12-06	2025-09-20 02:45:03.915254+00	2025-09-20 02:45:55.689+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
50e38253-03c3-4543-be56-efc93830013b	636c6d59-2c07-4e27-a789-9dd4f9db93d1	029c0318-0ae0-4092-a988-44cbdfed136f	Allocate budget/time buffer for re-work if compliance gaps are identified.	compliance gaps are identified.	completed	high	\N	2025-10-24	2025-09-20 02:45:04.64479+00	2025-09-20 02:45:57.625+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
a73c5bdb-45b1-49d9-a9a7-1c1b77949c38	636c6d59-2c07-4e27-a789-9dd4f9db93d1	23637ae1-94be-4671-bb77-c6363351156e	Engage with regulators early to clarify certification expectations.	Converted from action item - Discussion: Certification Strategy Alignment	todo	medium	\N	2025-08-05	2025-09-20 02:44:44.65285+00	2025-09-20 02:47:14.169+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
1c7319b2-4790-45f5-ac1b-86522993e476	636c6d59-2c07-4e27-a789-9dd4f9db93d1	029c0318-0ae0-4092-a988-44cbdfed136f	Organize a compliance workshop with Certification & Compliance Officer and external consultants.	Converted from action item - Discussion: Certification Strategy Alignment	in_progress	medium	0f69082d-9115-493d-b1ed-fc22ee0ab0ed	2025-07-16	2025-09-20 02:45:05.372131+00	2025-09-20 02:47:59.257+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
7d63e9cd-5b14-4d77-b0e3-2ed4318ce968	636c6d59-2c07-4e27-a789-9dd4f9db93d1	23637ae1-94be-4671-bb77-c6363351156e	Avionics Upgrade Architecture Design	\N	todo	medium	e9fdd367-c4ca-4e46-b8f5-6d5404c544af	2025-07-30	2025-09-20 02:44:45.74971+00	2025-09-20 03:21:30.026+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
f68eea5a-b9d2-4a19-880d-53caa64ad9d9	636c6d59-2c07-4e27-a789-9dd4f9db93d1	7f6cb97b-fe0d-449a-b0a7-9c53b6ad3f9d	t1	\N	on_hold	medium	232456e7-aa96-40bf-b888-25f2997db647	2025-10-02	2025-09-20 06:08:58.459877+00	2025-09-20 06:08:58.459877+00	6dc39f1e-2af3-4bpg_dump: processing data for table "public.team_capacity_iterations"
pg_dump: dumping contents of table "public.team_capacity_iterations"
78-8488-317d90f4f538	\N	f	\N	\N	f	\N
76feed76-9e65-4804-b348-47d309428046	636c6d59-2c07-4e27-a789-9dd4f9db93d1	7f6cb97b-fe0d-449a-b0a7-9c53b6ad3f9d	Check if it is genuine	\N	todo	medium	232456e7-aa96-40bf-b888-25f2997db647	\N	2025-09-20 06:09:59.610958+00	2025-09-20 06:10:09.31+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
7a16c860-2ca6-47aa-89da-80de1b41b0f5	90b82ce6-0a59-4527-9cdc-3cc2118b2837	3afe9c43-9574-4415-b6b8-99b0bfdd893c	Define Acceptance Criteria		todo	medium	\N	2025-12-19	2025-09-20 11:58:06.755474+00	2025-09-20 11:58:06.755474+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
5484451a-8a15-4172-816f-8264f5c5df66	90b82ce6-0a59-4527-9cdc-3cc2118b2837	3afe9c43-9574-4415-b6b8-99b0bfdd893c	Prepare Test Data & Environments		todo	medium	\N	2025-12-19	2025-09-20 11:58:07.047189+00	2025-09-20 11:58:07.047189+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
c4d72069-5de2-4090-a5a0-5b9e43766381	90b82ce6-0a59-4527-9cdc-3cc2118b2837	3afe9c43-9574-4415-b6b8-99b0bfdd893c	Draft Test Cases & Assign Owners		todo	medium	\N	2025-12-19	2025-09-20 11:58:07.331598+00	2025-09-20 11:58:07.331598+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
2585378f-0774-4937-8b9c-4acd799cf385	90b82ce6-0a59-4527-9cdc-3cc2118b2837	3afe9c43-9574-4415-b6b8-99b0bfdd893c	Schedule UAT Window		todo	medium	\N	2025-12-19	2025-09-20 11:58:07.612532+00	2025-09-20 11:58:07.612532+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
4acc7538-13d3-4449-b84d-7b8f360c83b7	90b82ce6-0a59-4527-9cdc-3cc2118b2837	3afe9c43-9574-4415-b6b8-99b0bfdd893c	Plan Defect Triage & Sign-off Process		todo	medium	\N	2025-12-19	2025-09-20 11:58:07.892121+00	2025-09-20 11:58:07.892121+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N
\.


--
-- TOC entry 3990 (class 0 OID 123234)
-- Dependencies: 249
-- Data for Name: team_capacity_iterations; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.team_capacity_iterations (id, project_id, iteration_name, start_date, end_date, working_days, committed_story_points, created_by, created_at, updated_at, department_id, team_id) FROM stdin;
18e8b5c8-6a82-448a-b5aa-879da75acd82	d1a18682-04ed-45ac-88ab-c30aab9752dc	Sprint 01	2025-08-30	2025-09-06	5	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 05:57:22.579587+00	2025-08-30 05:57:22.579587+00	3af3b0f4-adca-4f11-826c-20ed36b31d46	\N
6d41308d-632d-475f-8927-8c5301c6bb6c	d1a18682-04ed-45ac-88ab-c30aab9752dc	Sprint 2	2025-09-06	2025-09-13	5	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 06:15:34.418402+00	2025-08-30 06:15:34.418402+00	3af3b0f4-adca-4f11-826c-20ed36b31d46	\N
a601de13-6a24-4638-b7b9-6f911f973fed	f42f8463-7779-4439-9894-c237394ba57b	Sprint 1	2025-08-30	2025-09-20	15	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 13:23:52.588163+00	2025-08-30 13:23:52.588163+00	3af3b0f4-adca-4f11-826c-20ed36b31d46	\N
4f75b495-8627-45e9-9618-383179950857	f42f8463-7779-4439-9894-c237394ba57b	Sprint 111	2025-08-30	2025-09-20	15	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 13:23:53.266278+00	2025-08-30 13:46:16.728321+00	3af3b0f4-adca-4f11-826c-20ed36b31d46	\N
c5f894d6-06b2-438e-933c-da68cf319436	2d4540b1-25cd-4424-84fe-ba343a042eeb	IT1	2025-09-04	2025-09-09	4	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-02 13:24:24.042937+00	2025-09-02 13:24:24.042937+00	3af3b0f4-adca-4f11-826c-20ed36b31d46	\N
42a2961a-3d1b-4b3c-b3e7-351523f1587d	2d4540b1-25cd-4424-84fe-ba343a042eeb	pp	2025-09-09	2025-09-16	6	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-02 16:26:24.837893+00	2025-09-02 16:26:24.837893+00	3af3b0f4-adca-4f11-826c-20ed36b31d46	\N
7486f6a5-431a-4e5b-9aef-2479fbaa3cd8	2d4540b1-25cd-4424-84fe-ba343a042eeb	TTT1	2025-09-12	2025-09-26	11	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-05 10:17:21.64749+00	2025-09-05 10:17:21.64749+00	3af3b0f4-adca-4f11-826c-20ed36b31d46	\N
fd860562-17b4-4fdc-9bd9-9f13f3d29a51	636c6d59-2c07-4e27-a789-9dd4f9db93d1	Sprint 1	2025-01-01	2025-01-14	10	50	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-16 06:45:41.34519+00	2025-09-16 06:45:41.34519+00	\N	8e85eab6-9502-4959-bd81-4ca332dcd720
\.


--
-- TOC entry 3991 pg_dump: processing data for table "public.team_capacity_members"
pg_dump: dumping contents of table "public.team_capacity_members"
pg_dump: processing data for table "public.team_capacity_settings"
pg_dump: dumping contents of table "public.team_capacity_settings"
pg_dump: processing data for table "public.team_definitions"
pg_dump: dumping contents of table "public.team_definitions"
pg_dump: processing data for table "public.team_members"
pg_dump: dumping contents of table "public.team_members"
(class 0 OID 123243)
-- Dependencies: 250
-- Data for Name: team_capacity_members; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.team_capacity_members (id, iteration_id, member_name, role, work_mode, leaves, availability_percent, effective_capacity_days, created_by, created_at, updated_at, department_id, stakeholder_id, team_id, team_member_id) FROM stdin;
\.


--
-- TOC entry 3992 (class 0 OID 123256)
-- Dependencies: 251
-- Data for Name: team_capacity_settings; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.team_capacity_settings (id, project_id, iteration_basis, work_week, office_weight, wfh_weight, hybrid_weight, created_by, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 3993 (class 0 OID 123269)
-- Dependencies: 252
-- Data for Name: team_definitions; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.team_definitions (id, team_id, stakeholder_id, default_availability_percent, default_leaves, created_by, created_at, updated_at) FROM stdin;
39b2abb1-7588-4aa7-9a53-0215c4c0de20	e16ee4af-6ddd-4d89-9a06-3705dbc16cb7	2bd737ef-1518-4965-980f-40aa4aaec5d1	100	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 06:15:14.401274+00	2025-08-30 06:15:14.401274+00
07f9cd5d-edf9-4b14-a84b-acf0f5504f2c	e16ee4af-6ddd-4d89-9a06-3705dbc16cb7	4cb39d75-47c6-46a9-9a15-4db8e1bca73c	100	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 06:15:14.401274+00	2025-08-30 06:15:14.401274+00
be53a233-0617-42e5-b256-4ecb07b1ce47	e16ee4af-6ddd-4d89-9a06-3705dbc16cb7	98b27245-a57e-4def-9fd3-bb7373ffd67c	100	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 06:15:14.401274+00	2025-08-30 06:15:14.401274+00
0dd4215a-2c92-4ef3-b801-8a002ba5835d	e16ee4af-6ddd-4d89-9a06-3705dbc16cb7	9e8ba70d-d542-4004-83d1-fcd235b58458	100	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 06:15:14.401274+00	2025-08-30 06:15:14.401274+00
\.


--
-- TOC entry 3994 (class 0 OID 123277)
-- Dependencies: 253
-- Data for Name: team_members; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.team_members (id, team_id, display_name, role, email, work_mode, created_at, updated_at) FROM stdin;
3bd2eccd-76aa-4150-a52e-d5946e23d32f	8e85eab6-9502-4959-bd81-4ca332dcd720	Dr. Ananya Sharma	Chief Project Manager		office	2025-09-07 18:31:49.296747+00	2025-09-07 18:31:49.296747+00
455dcdb4-e3f3-4483-94a8-871e42bf20d2	8e85eab6-9502-4959-bd81-4ca332dcd720	Jean-Luc Martin	Lead Avionics Engineer		office	2025-09-07 18:31:50.056176+00	2025-09-07 18:31:50.056176+00
7d6aafa3-c155-4454-904c-0c7b320e03b0	8e85eab6-9502-4959-bd81-4ca332dcd720	Maria Fernandez	Certification & Compliance Officer		office	2025-09-07 18:31:50.577708+00	2025-09-07 18:31:50.577708+00
c8e4aa24-80a4-404a-b411-973e1d9e5ab8	8e85eab6-9502-4959-bd81-4ca332dcd720	Capt. Arjun Rao	Test Pilot		office	2025-09-07 18:31:51.064316+00	2025-09-07 18:31:51.064316+00
8784e80a-4b63-4a64-9230-19ec9b3d5b44	8e85eab6-9502-4959-bd81-4ca332dcd720	Sophie Müller	Human Factors Specialist		office	2025-09-07 18:31:51.719775+00	2025-09-07 18:31:51.719775+00
dbf131e7-7897-4a2c-bda5-00bcc4f82c0f	8e85eab6-9502-4959-bd81-4ca332dcd720	Rahul Mehta	Quality Assurance Manager		office	2025-09-07 18:31:52.212141+00	2025-09-07 18:31:52.212141+00
c70b1ba2-9e9e-4b58-9399-ce0286341456	8e85eab6-9502-4959-bd81-4ca332dcd720	Daniel Thompson	Procurement Manager		office	2025-09-07 18:31:52.867557+00	2025-09-07 18:31:52.867557+00
bf9bfae4-e77f-452e-8947-fcb6060e9201	8d1f91f2-b909-4240-ba19-e33f3ca1df87	Maria Fernandez	ertification & Compliance Officer		office	2025-09-08 16:22:11.326356+00	2025-09-08 16:22:11.326356+00
1d343068-5654-4218-93e7-002afda6f3c3	8d1f91f2-b909-4240-ba19-e33f3ca1df87	Capt. Arjun Rao	Test Pilot		office	2025-09-08 16:22:12.099248+00	2025-09-08 16:22:12.099248+00
08fd78f6-b161-4c94-bb9c-3a69b12be552	8d1f91f2-b909-4240-ba19-e33f3ca1df87	Sophie Müller	Human Factors Specialist		office	2025-09-08 16:22:12.729365+00	2025-09-08 16:22:12.729365+00
945ce44e-8c2c-440b-87b5-fb3f410706ef	3e97c539-3b12-4fea-b0fb-a09583c0d33e	Anita	PO		office	2025-09-11 06:36:55.454346+00	2025pg_dump: processing data for table "public.teams"
pg_dump: dumping contents of table "public.teams"
pg_dump: processing data for table "public.user_roles"
pg_dump: dumping contents of table "public.user_roles"
pg_dump: processing data for table "public.users"
pg_dump: dumping contents of table "public.users"
pg_dump: processing data for table "public.verification_results"
pg_dump: dumping contents of table "public.verification_results"
pg_dump: processing data for table "public.weekly_availability"
-09-11 06:36:55.454346+00
ccd62ef7-e74a-4ca1-ac49-8fd514fa347e	3e97c539-3b12-4fea-b0fb-a09583c0d33e	Member2	Developer		office	2025-09-11 06:36:56.214575+00	2025-09-11 06:36:56.214575+00
2bbdf85a-f972-49cf-81c4-606f6c6b0c6f	3e97c539-3b12-4fea-b0fb-a09583c0d33e	Sagar	PM		office	2025-09-11 06:36:57.161241+00	2025-09-11 06:36:57.161241+00
cea646af-43b4-481f-899e-1f857d68935e	81af0d12-183e-4a8e-b03b-77e5b27798d1	M1	Dev		office	2025-09-12 05:23:06.161919+00	2025-09-12 05:23:06.161919+00
9c35ed58-376e-418b-8c43-0eaca7917ae5	81af0d12-183e-4a8e-b03b-77e5b27798d1	M2	RTE		office	2025-09-12 05:23:07.100618+00	2025-09-12 05:23:07.100618+00
7b37e7c9-1acc-4da5-b26e-a2f2062b7dd6	81af0d12-183e-4a8e-b03b-77e5b27798d1	M3	Arc		office	2025-09-12 05:23:07.682184+00	2025-09-12 05:23:07.682184+00
8df01a73-09a2-4ac4-b3bd-cc5817edceaf	81af0d12-183e-4a8e-b03b-77e5b27798d1	M4	Dev		office	2025-09-12 05:23:08.370762+00	2025-09-12 05:23:08.370762+00
\.


--
-- TOC entry 3995 (class 0 OID 123286)
-- Dependencies: 254
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.teams (id, project_id, name, description, created_by, created_at, updated_at) FROM stdin;
8e85eab6-9502-4959-bd81-4ca332dcd720	636c6d59-2c07-4e27-a789-9dd4f9db93d1	Cockpit Modernization Core Team		6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-07 18:31:48.362977+00	2025-09-07 18:31:48.362977+00
8d1f91f2-b909-4240-ba19-e33f3ca1df87	f4554466-37e2-4f52-afb7-174eafd9ac0f	Dev		6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-08 16:22:10.588234+00	2025-09-08 16:22:10.588234+00
3e97c539-3b12-4fea-b0fb-a09583c0d33e	c45fc909-075e-4c68-8471-14e78f438149	Falcon		6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-11 06:36:54.347091+00	2025-09-11 06:36:54.347091+00
81af0d12-183e-4a8e-b03b-77e5b27798d1	c1b7c5c9-08b4-44bb-85f9-069aef2c8cf2	Dev		6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-12 05:23:05.439312+00	2025-09-12 05:23:05.439312+00
\.


--
-- TOC entry 3996 (class 0 OID 123294)
-- Dependencies: 255
-- Data for Name: user_roles; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.user_roles (id, user_id, role, assigned_at) FROM stdin;
b4646075-ab17-42ef-8f4a-1fbfdf2ac72b	6dc39f1e-2af3-4b78-8488-317d90f4f538	project_coordinator	2025-08-26 17:31:16.026661+00
61657de7-edc8-449c-818d-c078128e403f	aa3ceb36-97df-4b82-856c-a74d2b233de3	project_coordinator	2025-08-26 17:41:13.68615+00
e1373b83-66a4-4637-9c61-213666b5aacb	48667d27-66e4-41e1-ad80-08005288ea08	admin	2025-08-26 17:43:22.18629+00
b6933e2d-d948-4a2d-a767-6fb25e463509	57e5b843-afee-400d-8cd5-6a0b362c6d93	project_coordinator	2025-08-30 08:37:25.763195+00
\.


--
-- TOC entry 3997 (class 0 OID 123299)
-- Dependencies: 256
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.users (id, email, password_hash, role, created_at, updated_at) FROM stdin;
6dc39f1e-2af3-4b78-8488-317d90f4f538	ms861000@gmail.com	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	admin	2025-09-16 03:53:57.494225+00	2025-09-16 03:53:57.494225+00
e6b08ef2-7ea8-4037-9350-eeca33a3e896	ms86100@gmail.com	$2b$10$5FXt9BFhz72tqX8AFEK.IeAbstWoKjcho3C9vGTPFPOdJlqdM/ghW	user	2025-09-19 07:05:19.051+00	2025-09-19 07:05:19.051+00
bfd6e612-f60c-49c4-b7ae-d7274930db6f	ms861000_session@gmail.com	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	admin	2025-09-20 10:08:14.320705+00	2025-09-20 10:08:14.320705+00
\.


--
-- TOC entry 4002 (class 0 OID 147482)
-- Dependencies: 261
-- Data for Name: verification_results; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.verification_results (id, job_id, schema_name, table_name, expected_count, actual_count, verified, created_at) FROM stdin;
\.


--
-- TOC entry 3998 (class 0 OID 123308)
-- Dependencies: 257
-- Data for Name: weekly_availability; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.weekly_availability (id, iteration_id, iteration_week_id, team_member_id, availability_percent, leaves, calculated_days_present, calculated_days_total, effective_capacity, notes, created_at, updated_at) FROpg_dump: dumping contents of table "public.weekly_availability"
pg_dump: processing data for table "public.weekly_member_availability"
pg_dump: dumping contents of table "public.weekly_member_availability"
pg_dump: creating CONSTRAINT "public.audit_log audit_log_pkey"
pg_dump: creating CONSTRAINT "public.budget_alert_rules budget_alert_rules_pkey"
pg_dump: creating CONSTRAINT "public.budget_categories budget_categories_pkey"
M stdin;
8079be0f-efe8-4b72-a3dc-8a171d4b9ed4	fd860562-17b4-4fdc-9bd9-9f13f3d29a51	0461b7e1-fc7c-4cb5-92db-2974f530ca77	3bd2eccd-76aa-4150-a52e-d5946e23d32f	40	0	2	5	5.00	\N	2025-09-16 08:37:39.000222+00	2025-09-16 08:37:39.000222+00
80298fdd-089a-468b-9f2f-d5eccdbe479b	fd860562-17b4-4fdc-9bd9-9f13f3d29a51	65030a40-39a6-4719-a7b7-2ca47b65f776	3bd2eccd-76aa-4150-a52e-d5946e23d32f	100	0	5	5	5.00	\N	2025-09-16 08:37:39.0931+00	2025-09-16 08:37:39.0931+00
21d778f0-8079-4713-9845-173cc82aa0cc	fd860562-17b4-4fdc-9bd9-9f13f3d29a51	0461b7e1-fc7c-4cb5-92db-2974f530ca77	455dcdb4-e3f3-4483-94a8-871e42bf20d2	100	0	5	5	5.00	\N	2025-09-16 08:37:39.119898+00	2025-09-16 08:37:39.119898+00
e2b6a2af-9154-442b-a6f6-3862841dff16	fd860562-17b4-4fdc-9bd9-9f13f3d29a51	65030a40-39a6-4719-a7b7-2ca47b65f776	455dcdb4-e3f3-4483-94a8-871e42bf20d2	100	0	5	5	5.00	\N	2025-09-16 08:37:39.144545+00	2025-09-16 08:37:39.144545+00
2b2d559d-71f4-4f4b-baaa-b2fe88f99b04	fd860562-17b4-4fdc-9bd9-9f13f3d29a51	0461b7e1-fc7c-4cb5-92db-2974f530ca77	7d6aafa3-c155-4454-904c-0c7b320e03b0	100	0	5	5	5.00	\N	2025-09-16 08:37:39.169286+00	2025-09-16 08:37:39.169286+00
11155aae-59d6-4a8c-8e17-483652f32301	fd860562-17b4-4fdc-9bd9-9f13f3d29a51	65030a40-39a6-4719-a7b7-2ca47b65f776	7d6aafa3-c155-4454-904c-0c7b320e03b0	100	0	5	5	5.00	\N	2025-09-16 08:37:39.193822+00	2025-09-16 08:37:39.193822+00
24feafc3-0393-47f0-85d0-b15708c762d5	fd860562-17b4-4fdc-9bd9-9f13f3d29a51	0461b7e1-fc7c-4cb5-92db-2974f530ca77	c8e4aa24-80a4-404a-b411-973e1d9e5ab8	100	0	5	5	5.00	\N	2025-09-16 08:37:39.219004+00	2025-09-16 08:37:39.219004+00
76fb8760-991a-45a6-877d-b6f6c4af60a9	fd860562-17b4-4fdc-9bd9-9f13f3d29a51	65030a40-39a6-4719-a7b7-2ca47b65f776	c8e4aa24-80a4-404a-b411-973e1d9e5ab8	100	0	5	5	5.00	\N	2025-09-16 08:37:39.244315+00	2025-09-16 08:37:39.244315+00
82be2347-3204-4c46-9dc5-9de74c8d2300	fd860562-17b4-4fdc-9bd9-9f13f3d29a51	0461b7e1-fc7c-4cb5-92db-2974f530ca77	8784e80a-4b63-4a64-9230-19ec9b3d5b44	100	0	5	5	5.00	\N	2025-09-16 08:37:39.268928+00	2025-09-16 08:37:39.268928+00
8a4c7ff4-d272-4ffc-a149-d4564216083d	fd860562-17b4-4fdc-9bd9-9f13f3d29a51	65030a40-39a6-4719-a7b7-2ca47b65f776	8784e80a-4b63-4a64-9230-19ec9b3d5b44	100	0	5	5	5.00	\N	2025-09-16 08:37:39.294295+00	2025-09-16 08:37:39.294295+00
b1789f8e-846f-4cbb-845c-2aae6c191495	fd860562-17b4-4fdc-9bd9-9f13f3d29a51	0461b7e1-fc7c-4cb5-92db-2974f530ca77	dbf131e7-7897-4a2c-bda5-00bcc4f82c0f	100	0	5	5	5.00	\N	2025-09-16 08:37:39.319106+00	2025-09-16 08:37:39.319106+00
bd06b813-056e-4ca0-b5c8-7004ac51e523	fd860562-17b4-4fdc-9bd9-9f13f3d29a51	65030a40-39a6-4719-a7b7-2ca47b65f776	dbf131e7-7897-4a2c-bda5-00bcc4f82c0f	100	0	5	5	5.00	\N	2025-09-16 08:37:39.34766+00	2025-09-16 08:37:39.34766+00
32e867c0-cd90-46cd-8065-44b0b42b0a42	fd860562-17b4-4fdc-9bd9-9f13f3d29a51	0461b7e1-fc7c-4cb5-92db-2974f530ca77	c70b1ba2-9e9e-4b58-9399-ce0286341456	100	0	5	5	5.00	\N	2025-09-16 08:37:39.372036+00	2025-09-16 08:37:39.372036+00
586f87d6-8c68-4e6f-9806-be159eaa7c80	fd860562-17b4-4fdc-9bd9-9f13f3d29a51	65030a40-39a6-4719-a7b7-2ca47b65f776	c70b1ba2-9e9e-4b58-9399-ce0286341456	100	0	5	5	5.00	\N	2025-09-16 08:37:39.39764+00	2025-09-16 08:37:39.39764+00
\.


--
-- TOC entry 3999 (class 0 OID 123321)
-- Dependencies: 258
-- Data for Name: weekly_member_availability; Type: TABLE DATA; Schema: public; Owner: neondb_owner
--

COPY public.weekly_member_availability (id, iteration_week_id, team_member_id, availability_percent, leaves, effective_capacity, notes, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 3588 (class 2606 OID 123332)
-- Name: audit_log audit_log_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.audit_log
    ADD CONSTRAINT audit_log_pkey PRIMARY KEY (id);


--
-- TOC entry 3590 (class 2606 OID 123334)
-- Name: budget_alert_rules budget_alert_rules_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.budget_alert_rules
    ADD CONSTRAINT budget_alert_rules_pkey PRIMARY KEY (id);


--
-- TOC entry 3593 (class 2606 OID 123336)
-- Name: budget_categories budget_categories_pkey;pg_dump: creating CONSTRAINT "public.budget_comments budget_comments_pkey"
pg_dump: creating CONSTRAINT "public.budget_receipts budget_receipts_pkey"
pg_dump: creating CONSTRAINT "public.budget_spending budget_spending_pkey"
pg_dump: creating CONSTRAINT "public.budget_type_config budget_type_config_code_key"
pg_dump: creating CONSTRAINT "public.budget_type_config budget_type_config_pkey"
pg_dump: creating CONSTRAINT "public.departments departments_name_key"
pg_dump: creating CONSTRAINT "public.departments departments_pkey"
pg_dump: creating CONSTRAINT "public.discussion_action_items discussion_action_items_pkey"
pg_dump: creating CONSTRAINT "public.discussion_change_log discussion_change_log_pkey"
pg_dump: creating CONSTRAINT "public.iteration_weeks iteration_weeks_pkey"
pg_dump: creating CONSTRAINT "public.iterations iterations_pkey"
pg_dump: creating CONSTRAINT "public.jira_integrations jira_integrations_pkey"
pg_dump: creating CONSTRAINT "public.jira_sync_history jira_sync_history_pkey"
pg_dump: creating CONSTRAINT "public.member_weekly_availability member_weekly_availability_iteration_week_id_team_member_id_key"
pg_dump: creating CONSTRAINT "public.member_weekly_availability member_weekly_availability_pkey"
 Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.budget_categories
    ADD CONSTRAINT budget_categories_pkey PRIMARY KEY (id);


--
-- TOC entry 3596 (class 2606 OID 123338)
-- Name: budget_comments budget_comments_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.budget_comments
    ADD CONSTRAINT budget_comments_pkey PRIMARY KEY (id);


--
-- TOC entry 3599 (class 2606 OID 123340)
-- Name: budget_receipts budget_receipts_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.budget_receipts
    ADD CONSTRAINT budget_receipts_pkey PRIMARY KEY (id);


--
-- TOC entry 3602 (class 2606 OID 123342)
-- Name: budget_spending budget_spending_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.budget_spending
    ADD CONSTRAINT budget_spending_pkey PRIMARY KEY (id);


--
-- TOC entry 3605 (class 2606 OID 123344)
-- Name: budget_type_config budget_type_config_code_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.budget_type_config
    ADD CONSTRAINT budget_type_config_code_key UNIQUE (code);


--
-- TOC entry 3607 (class 2606 OID 123346)
-- Name: budget_type_config budget_type_config_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.budget_type_config
    ADD CONSTRAINT budget_type_config_pkey PRIMARY KEY (id);


--
-- TOC entry 3609 (class 2606 OID 123348)
-- Name: departments departments_name_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_name_key UNIQUE (name);


--
-- TOC entry 3611 (class 2606 OID 123350)
-- Name: departments departments_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_pkey PRIMARY KEY (id);


--
-- TOC entry 3613 (class 2606 OID 123352)
-- Name: discussion_action_items discussion_action_items_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.discussion_action_items
    ADD CONSTRAINT discussion_action_items_pkey PRIMARY KEY (id);


--
-- TOC entry 3615 (class 2606 OID 123354)
-- Name: discussion_change_log discussion_change_log_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.discussion_change_log
    ADD CONSTRAINT discussion_change_log_pkey PRIMARY KEY (id);


--
-- TOC entry 3617 (class 2606 OID 123356)
-- Name: iteration_weeks iteration_weeks_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.iteration_weeks
    ADD CONSTRAINT iteration_weeks_pkey PRIMARY KEY (id);


--
-- TOC entry 3619 (class 2606 OID 123358)
-- Name: iterations iterations_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.iterations
    ADD CONSTRAINT iterations_pkey PRIMARY KEY (id);


--
-- TOC entry 3621 (class 2606 OID 123360)
-- Name: jira_integrations jira_integrations_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.jira_integrations
    ADD CONSTRAINT jira_integrations_pkey PRIMARY KEY (id);


--
-- TOC entry 3623 (class 2606 OID 123362)
-- Name: jira_sync_history jira_sync_history_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.jira_sync_history
    ADD CONSTRAINT jira_sync_history_pkey PRIMARY KEY (id);


--
-- TOC entry 3625 (class 2606 OID 123364)
-- Name: member_weekly_availability member_weekly_availability_iteration_week_id_team_member_id_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.member_weekly_availability
    ADD CONSTRAINT member_weekly_availability_iteration_week_id_team_member_id_key UNIQUE (iteration_week_id, team_member_id);


--
-- TOC entry 3627 (class 2606 OID 123366)
-- Name: member_weekly_availability member_weekly_availability_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.member_weekly_availability
    ADD CONSTRAINT mempg_dump: creating CONSTRAINT "public.migration_jobs migration_jobs_pkey"
pg_dump: creating CONSTRAINT "public.milestones milestones_pkey"
pg_dump: creating CONSTRAINT "public.module_access_audit module_access_audit_pkey"
pg_dump: creating CONSTRAINT "public.module_permissions module_permissions_pkey"
pg_dump: creating CONSTRAINT "public.module_permissions module_permissions_project_id_user_id_module_key"
pg_dump: creating CONSTRAINT "public.profiles profiles_pkey"
pg_dump: creating CONSTRAINT "public.project_budgets project_budgets_pkey"
pg_dump: creating CONSTRAINT "public.project_discussions project_discussions_pkey"
pg_dump: creating CONSTRAINT "public.project_members project_members_pkey"
pg_dump: creating CONSTRAINT "public.project_members project_members_project_id_user_id_key"
pg_dump: creating CONSTRAINT "public.projects projects_pkey"
pg_dump: creating CONSTRAINT "public.restoration_logs restoration_logs_pkey"
pg_dump: creating CONSTRAINT "public.retrospective_action_items retrospective_action_items_pkey"
pg_dump: creating CONSTRAINT "public.retrospective_card_votes retrospective_card_votes_pkey"
pg_dump: creating CONSTRAINT "public.retrospective_cards retrospective_cards_pkey"
pg_dump: creating CONSTRAINT "public.retrospective_columns retrospective_columns_pkey"
ber_weekly_availability_pkey PRIMARY KEY (id);


--
-- TOC entry 3722 (class 2606 OID 147467)
-- Name: migration_jobs migration_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.migration_jobs
    ADD CONSTRAINT migration_jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 3632 (class 2606 OID 123368)
-- Name: milestones milestones_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.milestones
    ADD CONSTRAINT milestones_pkey PRIMARY KEY (id);


--
-- TOC entry 3634 (class 2606 OID 123370)
-- Name: module_access_audit module_access_audit_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.module_access_audit
    ADD CONSTRAINT module_access_audit_pkey PRIMARY KEY (id);


--
-- TOC entry 3636 (class 2606 OID 123372)
-- Name: module_permissions module_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.module_permissions
    ADD CONSTRAINT module_permissions_pkey PRIMARY KEY (id);


--
-- TOC entry 3638 (class 2606 OID 123374)
-- Name: module_permissions module_permissions_project_id_user_id_module_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.module_permissions
    ADD CONSTRAINT module_permissions_project_id_user_id_module_key UNIQUE (project_id, user_id, module);


--
-- TOC entry 3640 (class 2606 OID 123376)
-- Name: profiles profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT profiles_pkey PRIMARY KEY (id);


--
-- TOC entry 3642 (class 2606 OID 123378)
-- Name: project_budgets project_budgets_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.project_budgets
    ADD CONSTRAINT project_budgets_pkey PRIMARY KEY (id);


--
-- TOC entry 3644 (class 2606 OID 123380)
-- Name: project_discussions project_discussions_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.project_discussions
    ADD CONSTRAINT project_discussions_pkey PRIMARY KEY (id);


--
-- TOC entry 3647 (class 2606 OID 123382)
-- Name: project_members project_members_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.project_members
    ADD CONSTRAINT project_members_pkey PRIMARY KEY (id);


--
-- TOC entry 3649 (class 2606 OID 123384)
-- Name: project_members project_members_project_id_user_id_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.project_members
    ADD CONSTRAINT project_members_project_id_user_id_key UNIQUE (project_id, user_id);


--
-- TOC entry 3652 (class 2606 OID 123386)
-- Name: projects projects_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_pkey PRIMARY KEY (id);


--
-- TOC entry 3724 (class 2606 OID 147476)
-- Name: restoration_logs restoration_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.restoration_logs
    ADD CONSTRAINT restoration_logs_pkey PRIMARY KEY (id);


--
-- TOC entry 3655 (class 2606 OID 123388)
-- Name: retrospective_action_items retrospective_action_items_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.retrospective_action_items
    ADD CONSTRAINT retrospective_action_items_pkey PRIMARY KEY (id);


--
-- TOC entry 3659 (class 2606 OID 123390)
-- Name: retrospective_card_votes retrospective_card_votes_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.retrospective_card_votes
    ADD CONSTRAINT retrospective_card_votes_pkey PRIMARY KEY (id);


--
-- TOC entry 3661 (class 2606 OID 123392)
-- Name: retrospective_cards retrospective_cards_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.retrospective_cards
    ADD CONSTRAINT retrospective_cards_pkey PRIMARY KEY (id);


--
-- TOC entry 3663 (class 2606 OID 123394)
-- Name: retrospective_columns retrospective_columns_pkey;pg_dump: creating CONSTRAINT "public.retrospectives retrospectives_pkey"
pg_dump: creating CONSTRAINT "public.risk_register risk_register_pkey"
pg_dump: creating CONSTRAINT "public.stakeholders stakeholders_pkey"
pg_dump: creating CONSTRAINT "public.task_backlog task_backlog_pkey"
pg_dump: creating CONSTRAINT "public.task_status_history task_status_history_pkey"
pg_dump: creating CONSTRAINT "public.tasks tasks_pkey"
pg_dump: creating CONSTRAINT "public.team_capacity_iterations team_capacity_iterations_pkey"
pg_dump: creating CONSTRAINT "public.team_capacity_members team_capacity_members_pkey"
pg_dump: creating CONSTRAINT "public.team_capacity_settings team_capacity_settings_pkey"
pg_dump: creating CONSTRAINT "public.team_definitions team_definitions_pkey"
pg_dump: creating CONSTRAINT "public.team_definitions team_definitions_team_id_stakeholder_id_key"
pg_dump: creating CONSTRAINT "public.team_members team_members_pkey"
pg_dump: creating CONSTRAINT "public.teams teams_pkey"
pg_dump: creating CONSTRAINT "public.risk_register uq_risk_code_per_project"
pg_dump: creating CONSTRAINT "public.user_roles user_roles_pkey"
pg_dump: creating CONSTRAINT "public.user_roles user_roles_user_id_role_key"
 Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.retrospective_columns
    ADD CONSTRAINT retrospective_columns_pkey PRIMARY KEY (id);


--
-- TOC entry 3665 (class 2606 OID 123396)
-- Name: retrospectives retrospectives_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.retrospectives
    ADD CONSTRAINT retrospectives_pkey PRIMARY KEY (id);


--
-- TOC entry 3670 (class 2606 OID 123398)
-- Name: risk_register risk_register_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.risk_register
    ADD CONSTRAINT risk_register_pkey PRIMARY KEY (id);


--
-- TOC entry 3674 (class 2606 OID 123400)
-- Name: stakeholders stakeholders_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.stakeholders
    ADD CONSTRAINT stakeholders_pkey PRIMARY KEY (id);


--
-- TOC entry 3676 (class 2606 OID 123402)
-- Name: task_backlog task_backlog_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.task_backlog
    ADD CONSTRAINT task_backlog_pkey PRIMARY KEY (id);


--
-- TOC entry 3680 (class 2606 OID 123404)
-- Name: task_status_history task_status_history_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.task_status_history
    ADD CONSTRAINT task_status_history_pkey PRIMARY KEY (id);


--
-- TOC entry 3687 (class 2606 OID 123406)
-- Name: tasks tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_pkey PRIMARY KEY (id);


--
-- TOC entry 3689 (class 2606 OID 123408)
-- Name: team_capacity_iterations team_capacity_iterations_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.team_capacity_iterations
    ADD CONSTRAINT team_capacity_iterations_pkey PRIMARY KEY (id);


--
-- TOC entry 3693 (class 2606 OID 123410)
-- Name: team_capacity_members team_capacity_members_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.team_capacity_members
    ADD CONSTRAINT team_capacity_members_pkey PRIMARY KEY (id);


--
-- TOC entry 3696 (class 2606 OID 123412)
-- Name: team_capacity_settings team_capacity_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.team_capacity_settings
    ADD CONSTRAINT team_capacity_settings_pkey PRIMARY KEY (id);


--
-- TOC entry 3698 (class 2606 OID 123414)
-- Name: team_definitions team_definitions_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.team_definitions
    ADD CONSTRAINT team_definitions_pkey PRIMARY KEY (id);


--
-- TOC entry 3700 (class 2606 OID 123416)
-- Name: team_definitions team_definitions_team_id_stakeholder_id_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.team_definitions
    ADD CONSTRAINT team_definitions_team_id_stakeholder_id_key UNIQUE (team_id, stakeholder_id);


--
-- TOC entry 3702 (class 2606 OID 123418)
-- Name: team_members team_members_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.team_members
    ADD CONSTRAINT team_members_pkey PRIMARY KEY (id);


--
-- TOC entry 3704 (class 2606 OID 123420)
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (id);


--
-- TOC entry 3672 (class 2606 OID 123422)
-- Name: risk_register uq_risk_code_per_project; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.risk_register
    ADD CONSTRAINT uq_risk_code_per_project UNIQUE (project_id, risk_code);


--
-- TOC entry 3706 (class 2606 OID 123424)
-- Name: user_roles user_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT user_roles_pkey PRIMARY KEY (id);


--
-- TOC entry 3708 (class 2606 OID 123426)
-- Name: user_roles user_roles_user_id_role_key; Type: CONSTRAINT; Schema: public; Ownerpg_dump: creating CONSTRAINT "public.users users_email_key"
pg_dump: creating CONSTRAINT "public.users users_pkey"
pg_dump: creating CONSTRAINT "public.verification_results verification_results_pkey"
pg_dump: creating CONSTRAINT "public.weekly_availability weekly_availability_iteration_week_id_team_member_id_key"
pg_dump: creating CONSTRAINT "public.weekly_availability weekly_availability_pkey"
pg_dump: creating CONSTRAINT "public.weekly_member_availability weekly_member_availability_iteration_week_id_team_member_id_key"
pg_dump: creating CONSTRAINT "public.weekly_member_availability weekly_member_availability_pkey"
pg_dump: creating INDEX "public.idx_budget_alert_rules_project_budget_id"
pg_dump: creating INDEX "public.idx_budget_categories_project_budget_id"
pg_dump: creating INDEX "public.idx_budget_comments_project_budget_id"
pg_dump: creating INDEX "public.idx_budget_receipts_project_budget_id"
pg_dump: creating INDEX "public.idx_budget_spending_category_id"
pg_dump: creating INDEX "public.idx_milestones_department_id"
pg_dump: creating INDEX "public.idx_milestones_due_date"
pg_dump: creating INDEX "public.idx_milestones_project_id"
pg_dump: creating INDEX "public.idx_project_members_department_id"
: neondb_owner
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT user_roles_user_id_role_key UNIQUE (user_id, role);


--
-- TOC entry 3710 (class 2606 OID 123428)
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- TOC entry 3712 (class 2606 OID 123430)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 3726 (class 2606 OID 147491)
-- Name: verification_results verification_results_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.verification_results
    ADD CONSTRAINT verification_results_pkey PRIMARY KEY (id);


--
-- TOC entry 3714 (class 2606 OID 123432)
-- Name: weekly_availability weekly_availability_iteration_week_id_team_member_id_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.weekly_availability
    ADD CONSTRAINT weekly_availability_iteration_week_id_team_member_id_key UNIQUE (iteration_week_id, team_member_id);


--
-- TOC entry 3716 (class 2606 OID 123434)
-- Name: weekly_availability weekly_availability_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.weekly_availability
    ADD CONSTRAINT weekly_availability_pkey PRIMARY KEY (id);


--
-- TOC entry 3718 (class 2606 OID 123436)
-- Name: weekly_member_availability weekly_member_availability_iteration_week_id_team_member_id_key; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.weekly_member_availability
    ADD CONSTRAINT weekly_member_availability_iteration_week_id_team_member_id_key UNIQUE (iteration_week_id, team_member_id);


--
-- TOC entry 3720 (class 2606 OID 123438)
-- Name: weekly_member_availability weekly_member_availability_pkey; Type: CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.weekly_member_availability
    ADD CONSTRAINT weekly_member_availability_pkey PRIMARY KEY (id);


--
-- TOC entry 3591 (class 1259 OID 123439)
-- Name: idx_budget_alert_rules_project_budget_id; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_budget_alert_rules_project_budget_id ON public.budget_alert_rules USING btree (project_budget_id);


--
-- TOC entry 3594 (class 1259 OID 123440)
-- Name: idx_budget_categories_project_budget_id; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_budget_categories_project_budget_id ON public.budget_categories USING btree (project_budget_id);


--
-- TOC entry 3597 (class 1259 OID 123441)
-- Name: idx_budget_comments_project_budget_id; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_budget_comments_project_budget_id ON public.budget_comments USING btree (project_budget_id);


--
-- TOC entry 3600 (class 1259 OID 123442)
-- Name: idx_budget_receipts_project_budget_id; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_budget_receipts_project_budget_id ON public.budget_receipts USING btree (project_budget_id);


--
-- TOC entry 3603 (class 1259 OID 123443)
-- Name: idx_budget_spending_category_id; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_budget_spending_category_id ON public.budget_spending USING btree (budget_category_id);


--
-- TOC entry 3628 (class 1259 OID 123444)
-- Name: idx_milestones_department_id; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_milestones_department_id ON public.milestones USING btree (department_id);


--
-- TOC entry 3629 (class 1259 OID 123445)
-- Name: idx_milestones_due_date; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_milestones_due_date ON public.milestones USING btree (due_date);


--
-- TOC entry 3630 (class 1259 OID 123446)
-- Name: idx_milestones_project_id; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_milestones_project_id ON public.milestones USING btree (project_id);


--
-- TOpg_dump: creating INDEX "public.idx_projects_department_id"
pg_dump: creating INDEX "public.idx_retrospective_action_items_backlog_task"
pg_dump: creating INDEX "public.idx_retrospective_card_votes_card_user"
pg_dump: creating INDEX "public.idx_retrospective_card_votes_unique"
pg_dump: creating INDEX "public.idx_risk_register_department"
pg_dump: creating INDEX "public.idx_risk_register_project"
pg_dump: creating INDEX "public.idx_risk_register_status"
pg_dump: creating INDEX "public.idx_task_status_history_changed_at"
pg_dump: creating INDEX "public.idx_task_status_history_task_id"
pg_dump: creating INDEX "public.idx_tasks_department_id"
pg_dump: creating INDEX "public.idx_tasks_milestone_id"
pg_dump: creating INDEX "public.idx_tasks_owner_id"
pg_dump: creating INDEX "public.idx_tasks_project_id"
pg_dump: creating INDEX "public.idx_tasks_status"
pg_dump: creating INDEX "public.idx_team_capacity_members_stakeholder_id"
pg_dump: creating INDEX "public.idx_team_capacity_members_team_member_id"
pg_dump: creating INDEX "public.uniq_tcm_iteration_member"
C entry 3645 (class 1259 OID 123447)
-- Name: idx_project_members_department_id; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_project_members_department_id ON public.project_members USING btree (department_id);


--
-- TOC entry 3650 (class 1259 OID 123448)
-- Name: idx_projects_department_id; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_projects_department_id ON public.projects USING btree (department_id);


--
-- TOC entry 3653 (class 1259 OID 123449)
-- Name: idx_retrospective_action_items_backlog_task; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_retrospective_action_items_backlog_task ON public.retrospective_action_items USING btree (backlog_task_id) WHERE (backlog_task_id IS NOT NULL);


--
-- TOC entry 3656 (class 1259 OID 123450)
-- Name: idx_retrospective_card_votes_card_user; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_retrospective_card_votes_card_user ON public.retrospective_card_votes USING btree (card_id, user_id);


--
-- TOC entry 3657 (class 1259 OID 123451)
-- Name: idx_retrospective_card_votes_unique; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX idx_retrospective_card_votes_unique ON public.retrospective_card_votes USING btree (card_id, user_id);


--
-- TOC entry 3666 (class 1259 OID 123452)
-- Name: idx_risk_register_department; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_risk_register_department ON public.risk_register USING btree (department_id);


--
-- TOC entry 3667 (class 1259 OID 123453)
-- Name: idx_risk_register_project; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_risk_register_project ON public.risk_register USING btree (project_id);


--
-- TOC entry 3668 (class 1259 OID 123454)
-- Name: idx_risk_register_status; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_risk_register_status ON public.risk_register USING btree (status);


--
-- TOC entry 3677 (class 1259 OID 123455)
-- Name: idx_task_status_history_changed_at; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_task_status_history_changed_at ON public.task_status_history USING btree (changed_at);


--
-- TOC entry 3678 (class 1259 OID 123456)
-- Name: idx_task_status_history_task_id; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_task_status_history_task_id ON public.task_status_history USING btree (task_id);


--
-- TOC entry 3681 (class 1259 OID 123457)
-- Name: idx_tasks_department_id; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_tasks_department_id ON public.tasks USING btree (department_id);


--
-- TOC entry 3682 (class 1259 OID 123458)
-- Name: idx_tasks_milestone_id; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_tasks_milestone_id ON public.tasks USING btree (milestone_id);


--
-- TOC entry 3683 (class 1259 OID 123459)
-- Name: idx_tasks_owner_id; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_tasks_owner_id ON public.tasks USING btree (owner_id);


--
-- TOC entry 3684 (class 1259 OID 123460)
-- Name: idx_tasks_project_id; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_tasks_project_id ON public.tasks USING btree (project_id);


--
-- TOC entry 3685 (class 1259 OID 123461)
-- Name: idx_tasks_status; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_tasks_status ON public.tasks USING btree (status);


--
-- TOC entry 3690 (class 1259 OID 123462)
-- Name: idx_team_capacity_members_stakeholder_id; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_team_capacity_members_stakeholder_id ON public.team_capacity_members USING btree (stakeholder_id);


--
-- TOC entry 3691 (class 1259 OID 123463)
-- Name: idx_team_capacity_members_team_member_id; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE INDEX idx_team_capacity_members_team_member_id ON public.team_capacity_members USING btree (team_member_id);


--
-- TOC entry 3694 (class 1259 OID 123464)
-- pg_dump: creating FK CONSTRAINT "public.audit_log audit_log_project_id_fkey"
pg_dump: creating FK CONSTRAINT "public.discussion_action_items discussion_action_items_discussion_id_fkey"
pg_dump: creating FK CONSTRAINT "public.budget_alert_rules fk_budget_alert_rules_project_budget"
pg_dump: creating FK CONSTRAINT "public.budget_categories fk_budget_categories_project_budget"
pg_dump: creating FK CONSTRAINT "public.budget_comments fk_budget_comments_project_budget"
pg_dump: creating FK CONSTRAINT "public.budget_receipts fk_budget_receipts_project_budget"
pg_dump: creating FK CONSTRAINT "public.budget_spending fk_budget_spending_category"
pg_dump: creating FK CONSTRAINT "public.retrospective_action_items fk_retrospective_action_items_retrospective_id"
pg_dump: creating FK CONSTRAINT "public.retrospective_cards fk_retrospective_cards_column_id"
pg_dump: creating FK CONSTRAINT "public.retrospective_columns fk_retrospective_columns_retrospective_id"
pg_dump: creating FK CONSTRAINT "public.iterations iterations_team_id_fkey"
Name: uniq_tcm_iteration_member; Type: INDEX; Schema: public; Owner: neondb_owner
--

CREATE UNIQUE INDEX uniq_tcm_iteration_member ON public.team_capacity_members USING btree (iteration_id, team_member_id) WHERE (team_member_id IS NOT NULL);


--
-- TOC entry 3727 (class 2606 OID 123465)
-- Name: audit_log audit_log_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.audit_log
    ADD CONSTRAINT audit_log_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- TOC entry 3733 (class 2606 OID 123470)
-- Name: discussion_action_items discussion_action_items_discussion_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.discussion_action_items
    ADD CONSTRAINT discussion_action_items_discussion_id_fkey FOREIGN KEY (discussion_id) REFERENCES public.project_discussions(id) ON DELETE CASCADE;


--
-- TOC entry 3728 (class 2606 OID 123475)
-- Name: budget_alert_rules fk_budget_alert_rules_project_budget; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.budget_alert_rules
    ADD CONSTRAINT fk_budget_alert_rules_project_budget FOREIGN KEY (project_budget_id) REFERENCES public.project_budgets(id) ON DELETE CASCADE;


--
-- TOC entry 3729 (class 2606 OID 123480)
-- Name: budget_categories fk_budget_categories_project_budget; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.budget_categories
    ADD CONSTRAINT fk_budget_categories_project_budget FOREIGN KEY (project_budget_id) REFERENCES public.project_budgets(id) ON DELETE CASCADE;


--
-- TOC entry 3730 (class 2606 OID 123485)
-- Name: budget_comments fk_budget_comments_project_budget; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.budget_comments
    ADD CONSTRAINT fk_budget_comments_project_budget FOREIGN KEY (project_budget_id) REFERENCES public.project_budgets(id) ON DELETE CASCADE;


--
-- TOC entry 3731 (class 2606 OID 123490)
-- Name: budget_receipts fk_budget_receipts_project_budget; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.budget_receipts
    ADD CONSTRAINT fk_budget_receipts_project_budget FOREIGN KEY (project_budget_id) REFERENCES public.project_budgets(id) ON DELETE CASCADE;


--
-- TOC entry 3732 (class 2606 OID 123495)
-- Name: budget_spending fk_budget_spending_category; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.budget_spending
    ADD CONSTRAINT fk_budget_spending_category FOREIGN KEY (budget_category_id) REFERENCES public.budget_categories(id) ON DELETE CASCADE;


--
-- TOC entry 3749 (class 2606 OID 123500)
-- Name: retrospective_action_items fk_retrospective_action_items_retrospective_id; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.retrospective_action_items
    ADD CONSTRAINT fk_retrospective_action_items_retrospective_id FOREIGN KEY (retrospective_id) REFERENCES public.retrospectives(id) ON DELETE CASCADE;


--
-- TOC entry 3753 (class 2606 OID 123505)
-- Name: retrospective_cards fk_retrospective_cards_column_id; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.retrospective_cards
    ADD CONSTRAINT fk_retrospective_cards_column_id FOREIGN KEY (column_id) REFERENCES public.retrospective_columns(id) ON DELETE CASCADE;


--
-- TOC entry 3754 (class 2606 OID 123510)
-- Name: retrospective_columns fk_retrospective_columns_retrospective_id; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.retrospective_columns
    ADD CONSTRAINT fk_retrospective_columns_retrospective_id FOREIGN KEY (retrospective_id) REFERENCES public.retrospectives(id) ON DELETE CASCADE;


--
-- TOC entry 3734 (class 2606 OID 123515)
-- Name: iterations iterations_team_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.iterations
    ADD CONSTRAINT iterations_team_id_fkey FOREIGN KEY (team_id) REFERENCES public.teapg_dump: creating FK CONSTRAINT "public.jira_integrations jira_integrations_created_by_fkey"
pg_dump: creating FK CONSTRAINT "public.jira_integrations jira_integrations_project_id_fkey"
pg_dump: creating FK CONSTRAINT "public.jira_sync_history jira_sync_history_performed_by_fkey"
pg_dump: creating FK CONSTRAINT "public.jira_sync_history jira_sync_history_project_id_fkey"
pg_dump: creating FK CONSTRAINT "public.jira_sync_history jira_sync_history_task_id_fkey"
pg_dump: creating FK CONSTRAINT "public.member_weekly_availability member_weekly_availability_iteration_week_id_fkey"
pg_dump: creating FK CONSTRAINT "public.member_weekly_availability member_weekly_availability_team_member_id_fkey"
pg_dump: creating FK CONSTRAINT "public.milestones milestones_department_id_fkey"
pg_dump: creating FK CONSTRAINT "public.milestones milestones_project_id_fkey"
pg_dump: creating FK CONSTRAINT "public.module_permissions module_permissions_project_id_fkey"
pg_dump: creating FK CONSTRAINT "public.profiles profiles_department_id_fkey"
pg_dump: creating FK CONSTRAINT "public.project_members project_members_department_id_fkey"
pg_dump: creating FK CONSTRAINT "public.project_members project_members_project_id_fkey"
ms(id) ON DELETE CASCADE;


--
-- TOC entry 3735 (class 2606 OID 123520)
-- Name: jira_integrations jira_integrations_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.jira_integrations
    ADD CONSTRAINT jira_integrations_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.users(id);


--
-- TOC entry 3736 (class 2606 OID 123525)
-- Name: jira_integrations jira_integrations_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.jira_integrations
    ADD CONSTRAINT jira_integrations_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- TOC entry 3737 (class 2606 OID 123530)
-- Name: jira_sync_history jira_sync_history_performed_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.jira_sync_history
    ADD CONSTRAINT jira_sync_history_performed_by_fkey FOREIGN KEY (performed_by) REFERENCES public.users(id);


--
-- TOC entry 3738 (class 2606 OID 123535)
-- Name: jira_sync_history jira_sync_history_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.jira_sync_history
    ADD CONSTRAINT jira_sync_history_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- TOC entry 3739 (class 2606 OID 123540)
-- Name: jira_sync_history jira_sync_history_task_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.jira_sync_history
    ADD CONSTRAINT jira_sync_history_task_id_fkey FOREIGN KEY (task_id) REFERENCES public.tasks(id) ON DELETE SET NULL;


--
-- TOC entry 3740 (class 2606 OID 123545)
-- Name: member_weekly_availability member_weekly_availability_iteration_week_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.member_weekly_availability
    ADD CONSTRAINT member_weekly_availability_iteration_week_id_fkey FOREIGN KEY (iteration_week_id) REFERENCES public.iteration_weeks(id) ON DELETE CASCADE;


--
-- TOC entry 3741 (class 2606 OID 123550)
-- Name: member_weekly_availability member_weekly_availability_team_member_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.member_weekly_availability
    ADD CONSTRAINT member_weekly_availability_team_member_id_fkey FOREIGN KEY (team_member_id) REFERENCES public.team_members(id) ON DELETE CASCADE;


--
-- TOC entry 3742 (class 2606 OID 123555)
-- Name: milestones milestones_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.milestones
    ADD CONSTRAINT milestones_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(id);


--
-- TOC entry 3743 (class 2606 OID 123560)
-- Name: milestones milestones_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.milestones
    ADD CONSTRAINT milestones_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- TOC entry 3744 (class 2606 OID 123565)
-- Name: module_permissions module_permissions_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.module_permissions
    ADD CONSTRAINT module_permissions_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- TOC entry 3745 (class 2606 OID 123570)
-- Name: profiles profiles_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT profiles_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(id);


--
-- TOC entry 3746 (class 2606 OID 123575)
-- Name: project_members project_members_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.project_members
    ADD CONSTRAINT project_members_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(id);


--
-- TOC entry 3747 (class 2606 pg_dump: creating FK CONSTRAINT "public.projects projects_department_id_fkey"
pg_dump: creating FK CONSTRAINT "public.restoration_logs restoration_logs_job_id_fkey"
pg_dump: creating FK CONSTRAINT "public.retrospective_action_items retrospective_action_items_backlog_task_id_fkey"
pg_dump: creating FK CONSTRAINT "public.retrospective_action_items retrospective_action_items_task_id_fkey"
pg_dump: creating FK CONSTRAINT "public.retrospective_card_votes retrospective_card_votes_card_id_fkey"
pg_dump: creating FK CONSTRAINT "public.stakeholders stakeholders_project_id_fkey"
pg_dump: creating FK CONSTRAINT "public.tasks tasks_department_id_fkey"
pg_dump: creating FK CONSTRAINT "public.tasks tasks_milestone_id_fkey"
pg_dump: creating FK CONSTRAINT "public.tasks tasks_owner_id_fkey"
pg_dump: creating FK CONSTRAINT "public.tasks tasks_project_id_fkey"
pg_dump: creating FK CONSTRAINT "public.team_capacity_members team_capacity_members_stakeholder_id_fkey"
pg_dump: creating FK CONSTRAINT "public.team_members team_members_team_id_fkey"
OID 123580)
-- Name: project_members project_members_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.project_members
    ADD CONSTRAINT project_members_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- TOC entry 3748 (class 2606 OID 123585)
-- Name: projects projects_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(id);


--
-- TOC entry 3765 (class 2606 OID 147477)
-- Name: restoration_logs restoration_logs_job_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.restoration_logs
    ADD CONSTRAINT restoration_logs_job_id_fkey FOREIGN KEY (job_id) REFERENCES public.migration_jobs(id) ON DELETE CASCADE;


--
-- TOC entry 3750 (class 2606 OID 123590)
-- Name: retrospective_action_items retrospective_action_items_backlog_task_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.retrospective_action_items
    ADD CONSTRAINT retrospective_action_items_backlog_task_id_fkey FOREIGN KEY (backlog_task_id) REFERENCES public.task_backlog(id);


--
-- TOC entry 3751 (class 2606 OID 123595)
-- Name: retrospective_action_items retrospective_action_items_task_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.retrospective_action_items
    ADD CONSTRAINT retrospective_action_items_task_id_fkey FOREIGN KEY (task_id) REFERENCES public.task_backlog(id) ON DELETE SET NULL;


--
-- TOC entry 3752 (class 2606 OID 123600)
-- Name: retrospective_card_votes retrospective_card_votes_card_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.retrospective_card_votes
    ADD CONSTRAINT retrospective_card_votes_card_id_fkey FOREIGN KEY (card_id) REFERENCES public.retrospective_cards(id) ON DELETE CASCADE;


--
-- TOC entry 3755 (class 2606 OID 123605)
-- Name: stakeholders stakeholders_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.stakeholders
    ADD CONSTRAINT stakeholders_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- TOC entry 3756 (class 2606 OID 123610)
-- Name: tasks tasks_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(id);


--
-- TOC entry 3757 (class 2606 OID 123615)
-- Name: tasks tasks_milestone_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_milestone_id_fkey FOREIGN KEY (milestone_id) REFERENCES public.milestones(id) ON DELETE SET NULL;


--
-- TOC entry 3758 (class 2606 OID 123620)
-- Name: tasks tasks_owner_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_owner_id_fkey FOREIGN KEY (owner_id) REFERENCES public.stakeholders(id) ON DELETE SET NULL;


--
-- TOC entry 3759 (class 2606 OID 123625)
-- Name: tasks tasks_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- TOC entry 3760 (class 2606 OID 123630)
-- Name: team_capacity_members team_capacity_members_stakeholder_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.team_capacity_members
    ADD CONSTRAINT team_capacity_members_stakeholder_id_fkey FOREIGN KEY (stakeholder_id) REFERENCES public.stakeholders(id) ON DELETE SET NULL;


--
-- TOC entry 3761 (class 2606 OID 123635)
-- Name: team_members team_members_team_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.team_mempg_dump: creating FK CONSTRAINT "public.verification_results verification_results_job_id_fkey"
pg_dump: creating FK CONSTRAINT "public.weekly_availability weekly_availability_iteration_id_fkey"
pg_dump: creating FK CONSTRAINT "public.weekly_availability weekly_availability_iteration_week_id_fkey"
pg_dump: creating FK CONSTRAINT "public.weekly_member_availability weekly_member_availability_team_member_id_fkey"
pg_dump: creating POLICY "public.budget_type_config Everyone can view budget types"
pg_dump: creating POLICY "public.departments Everyone can view departments"
pg_dump: creating POLICY "public.module_access_audit System can create audit entries"
pg_dump: creating POLICY "public.audit_log System can create audit log entries"
pg_dump: creating POLICY "public.task_status_history System can log task status changes"
pg_dump: creating POLICY "public.project_members Users can view project memberships"
pg_dump: creating ROW SECURITY "public.audit_log"
pg_dump: creating ROW SECURITY "public.budget_alert_rules"
pg_dump: creating ROW SECURITY "public.budget_categories"
pg_dump: creating ROW SECURITY "public.budget_comments"
pg_dump: creating ROW SECURITY "public.budget_receipts"
bers
    ADD CONSTRAINT team_members_team_id_fkey FOREIGN KEY (team_id) REFERENCES public.teams(id) ON DELETE CASCADE;


--
-- TOC entry 3766 (class 2606 OID 147492)
-- Name: verification_results verification_results_job_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.verification_results
    ADD CONSTRAINT verification_results_job_id_fkey FOREIGN KEY (job_id) REFERENCES public.migration_jobs(id) ON DELETE CASCADE;


--
-- TOC entry 3762 (class 2606 OID 123640)
-- Name: weekly_availability weekly_availability_iteration_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.weekly_availability
    ADD CONSTRAINT weekly_availability_iteration_id_fkey FOREIGN KEY (iteration_id) REFERENCES public.team_capacity_iterations(id) ON DELETE CASCADE;


--
-- TOC entry 3763 (class 2606 OID 123645)
-- Name: weekly_availability weekly_availability_iteration_week_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.weekly_availability
    ADD CONSTRAINT weekly_availability_iteration_week_id_fkey FOREIGN KEY (iteration_week_id) REFERENCES public.iteration_weeks(id) ON DELETE CASCADE;


--
-- TOC entry 3764 (class 2606 OID 123650)
-- Name: weekly_member_availability weekly_member_availability_team_member_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: neondb_owner
--

ALTER TABLE ONLY public.weekly_member_availability
    ADD CONSTRAINT weekly_member_availability_team_member_id_fkey FOREIGN KEY (team_member_id) REFERENCES public.team_capacity_members(id) ON DELETE CASCADE;


--
-- TOC entry 3951 (class 3256 OID 123655)
-- Name: budget_type_config Everyone can view budget types; Type: POLICY; Schema: public; Owner: neondb_owner
--

CREATE POLICY "Everyone can view budget types" ON public.budget_type_config FOR SELECT USING (true);


--
-- TOC entry 3952 (class 3256 OID 123656)
-- Name: departments Everyone can view departments; Type: POLICY; Schema: public; Owner: neondb_owner
--

CREATE POLICY "Everyone can view departments" ON public.departments FOR SELECT USING (true);


--
-- TOC entry 3953 (class 3256 OID 123657)
-- Name: module_access_audit System can create audit entries; Type: POLICY; Schema: public; Owner: neondb_owner
--

CREATE POLICY "System can create audit entries" ON public.module_access_audit FOR INSERT TO authenticated WITH CHECK (true);


--
-- TOC entry 3950 (class 3256 OID 123658)
-- Name: audit_log System can create audit log entries; Type: POLICY; Schema: public; Owner: neondb_owner
--

CREATE POLICY "System can create audit log entries" ON public.audit_log FOR INSERT WITH CHECK (true);


--
-- TOC entry 3955 (class 3256 OID 123659)
-- Name: task_status_history System can log task status changes; Type: POLICY; Schema: public; Owner: neondb_owner
--

CREATE POLICY "System can log task status changes" ON public.task_status_history FOR INSERT WITH CHECK (true);


--
-- TOC entry 3954 (class 3256 OID 123660)
-- Name: project_members Users can view project memberships; Type: POLICY; Schema: public; Owner: neondb_owner
--

CREATE POLICY "Users can view project memberships" ON public.project_members FOR SELECT TO authenticated USING (true);


--
-- TOC entry 3911 (class 0 OID 122915)
-- Dependencies: 215
-- Name: audit_log; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.audit_log ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3912 (class 0 OID 122922)
-- Dependencies: 216
-- Name: budget_alert_rules; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.budget_alert_rules ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3913 (class 0 OID 122932)
-- Dependencies: 217
-- Name: budget_categories; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.budget_categories ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3914 (class 0 OID 122943)
-- Dependencies: 218
-- Name: budget_comments; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.budget_comments ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3915 (cpg_dump: creating ROW SECURITY "public.budget_spending"
pg_dump: creating ROW SECURITY "public.budget_type_config"
pg_dump: creating ROW SECURITY "public.departments"
pg_dump: creating ROW SECURITY "public.discussion_action_items"
pg_dump: creating ROW SECURITY "public.discussion_change_log"
pg_dump: creating ROW SECURITY "public.iteration_weeks"
pg_dump: creating ROW SECURITY "public.iterations"
pg_dump: creating ROW SECURITY "public.member_weekly_availability"
pg_dump: creating ROW SECURITY "public.milestones"
pg_dump: creating ROW SECURITY "public.module_access_audit"
pg_dump: creating ROW SECURITY "public.module_permissions"
pg_dump: creating ROW SECURITY "public.profiles"
pg_dump: creating ROW SECURITY "public.project_budgets"
pg_dump: creating ROW SECURITY "public.project_discussions"
pg_dump: creating ROW SECURITY "public.project_members"
pg_dump: creating ROW SECURITY "public.projects"
pg_dump: creating ROW SECURITY "public.retrospective_action_items"
pg_dump: creating ROW SECURITY "public.retrospective_card_votes"
pg_dump: creating ROW SECURITY "public.retrospective_cards"
lass 0 OID 122950)
-- Dependencies: 219
-- Name: budget_receipts; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.budget_receipts ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3916 (class 0 OID 122959)
-- Dependencies: 220
-- Name: budget_spending; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.budget_spending ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3917 (class 0 OID 122968)
-- Dependencies: 221
-- Name: budget_type_config; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.budget_type_config ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3918 (class 0 OID 122979)
-- Dependencies: 222
-- Name: departments; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.departments ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3919 (class 0 OID 122987)
-- Dependencies: 223
-- Name: discussion_action_items; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.discussion_action_items ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3920 (class 0 OID 122996)
-- Dependencies: 224
-- Name: discussion_change_log; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.discussion_change_log ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3921 (class 0 OID 123003)
-- Dependencies: 225
-- Name: iteration_weeks; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.iteration_weeks ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3922 (class 0 OID 123009)
-- Dependencies: 226
-- Name: iterations; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.iterations ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3923 (class 0 OID 123039)
-- Dependencies: 229
-- Name: member_weekly_availability; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.member_weekly_availability ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3924 (class 0 OID 123052)
-- Dependencies: 230
-- Name: milestones; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.milestones ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3925 (class 0 OID 123061)
-- Dependencies: 231
-- Name: module_access_audit; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.module_access_audit ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3926 (class 0 OID 123069)
-- Dependencies: 232
-- Name: module_permissions; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.module_permissions ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3927 (class 0 OID 123076)
-- Dependencies: 233
-- Name: profiles; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3928 (class 0 OID 123083)
-- Dependencies: 234
-- Name: project_budgets; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.project_budgets ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3929 (class 0 OID 123094)
-- Dependencies: 235
-- Name: project_discussions; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.project_discussions ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3930 (class 0 OID 123103)
-- Dependencies: 236
-- Name: project_members; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.project_members ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3931 (class 0 OID 123112)
-- Dependencies: 237
-- Name: projects; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.projects ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3932 (class 0 OID 123124)
-- Dependencies: 238
-- Name: retrospective_action_items; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.retrospective_action_items ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3933 (class 0 OID 123134)
-- Dependencies: 239
-- Name: retrospective_card_votes; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.retrospective_card_votes ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3934 (class 0pg_dump: creating ROW SECURITY "public.retrospective_columns"
pg_dump: creating ROW SECURITY "public.retrospectives"
pg_dump: creating ROW SECURITY "public.risk_register"
pg_dump: creating ROW SECURITY "public.stakeholders"
pg_dump: creating ROW SECURITY "public.task_backlog"
pg_dump: creating ROW SECURITY "public.task_status_history"
pg_dump: creating ROW SECURITY "public.tasks"
pg_dump: creating ROW SECURITY "public.team_capacity_iterations"
pg_dump: creating ROW SECURITY "public.team_capacity_members"
pg_dump: creating ROW SECURITY "public.team_capacity_settings"
pg_dump: creating ROW SECURITY "public.team_definitions"
pg_dump: creating ROW SECURITY "public.team_members"
pg_dump: creating ROW SECURITY "public.teams"
pg_dump: creating ROW SECURITY "public.user_roles"
pg_dump: creating ROW SECURITY "public.weekly_member_availability"
pg_dump: creating PUBLICATION "supabase_realtime"
pg_dump: creating ACL "DATABASE neondb"
pg_dump: creating ACL "SCHEMA public"
 OID 123142)
-- Dependencies: 240
-- Name: retrospective_cards; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.retrospective_cards ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3935 (class 0 OID 123152)
-- Dependencies: 241
-- Name: retrospective_columns; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.retrospective_columns ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3936 (class 0 OID 123161)
-- Dependencies: 242
-- Name: retrospectives; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.retrospectives ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3937 (class 0 OID 123176)
-- Dependencies: 244
-- Name: risk_register; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.risk_register ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3938 (class 0 OID 123191)
-- Dependencies: 245
-- Name: stakeholders; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.stakeholders ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3939 (class 0 OID 123201)
-- Dependencies: 246
-- Name: task_backlog; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.task_backlog ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3940 (class 0 OID 123214)
-- Dependencies: 247
-- Name: task_status_history; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.task_status_history ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3941 (class 0 OID 123222)
-- Dependencies: 248
-- Name: tasks; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.tasks ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3942 (class 0 OID 123234)
-- Dependencies: 249
-- Name: team_capacity_iterations; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.team_capacity_iterations ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3943 (class 0 OID 123243)
-- Dependencies: 250
-- Name: team_capacity_members; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.team_capacity_members ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3944 (class 0 OID 123256)
-- Dependencies: 251
-- Name: team_capacity_settings; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.team_capacity_settings ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3945 (class 0 OID 123269)
-- Dependencies: 252
-- Name: team_definitions; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.team_definitions ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3946 (class 0 OID 123277)
-- Dependencies: 253
-- Name: team_members; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.team_members ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3947 (class 0 OID 123286)
-- Dependencies: 254
-- Name: teams; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.teams ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3948 (class 0 OID 123294)
-- Dependencies: 255
-- Name: user_roles; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.user_roles ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3949 (class 0 OID 123321)
-- Dependencies: 258
-- Name: weekly_member_availability; Type: ROW SECURITY; Schema: public; Owner: neondb_owner
--

ALTER TABLE public.weekly_member_availability ENABLE ROW LEVEL SECURITY;

--
-- TOC entry 3956 (class 6104 OID 123661)
-- Name: supabase_realtime; Type: PUBLICATION; Schema: -; Owner: neondb_owner
--

CREATE PUBLICATION supabase_realtime WITH (publish = 'insert, update, delete, truncate');


ALTER PUBLICATION supabase_realtime OWNER TO neondb_owner;

--
-- TOC entry 4009 (class 0 OID 0)
-- Dependencies: 4008
-- Name: DATABASE neondb; Type: ACL; Schema: -; Owner: neondb_owner
--

GRANT ALL ON DATABASE neondb TO neon_superuser;


--
-- TOC entry 4011 (class 0 OID 0)
-- Dependencies: 5
-- Name: SCHEMA public; Type: ACL; Schema: -; Owner: neondb_owner
--

REVOKE USAGE ON SCHEMA public FROM PUBLIC;
GRANT ALL ON SCHEMA public TO PUBLIC;
GRANT USAGE ON SCHEMA public TO postgres;
GRpg_dump: creating DEFAULT ACL "public.DEFAULT PRIVILEGES FOR SEQUENCES"
pg_dump: creating DEFAULT ACL "public.DEFAULT PRIVILEGES FOR TABLES"
pg_dump: creating DEFAULT ACL "public.DEFAULT PRIVILEGES FOR TABLES"
ANT USAGE ON SCHEMA public TO anon;
GRANT USAGE ON SCHEMA public TO authenticated;
GRANT USAGE ON SCHEMA public TO service_role;


--
-- TOC entry 2231 (class 826 OID 114689)
-- Name: DEFAULT PRIVILEGES FOR SEQUENCES; Type: DEFAULT ACL; Schema: public; Owner: cloud_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE cloud_admin IN SCHEMA public GRANT ALL ON SEQUENCES TO neon_superuser WITH GRANT OPTION;


--
-- TOC entry 2230 (class 826 OID 114688)
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: cloud_admin
--

ALTER DEFAULT PRIVILEGES FOR ROLE cloud_admin IN SCHEMA public GRANT ALL ON TABLES TO neon_superuser WITH GRANT OPTION;


--
-- TOC entry 2232 (class 826 OID 155648)
-- Name: DEFAULT PRIVILEGES FOR TABLES; Type: DEFAULT ACL; Schema: public; Owner: neondb_owner
--

ALTER DEFAULT PRIVILEGES FOR ROLE neondb_owner IN SCHEMA public GRANT SELECT ON TABLES TO neondb_owner;


-- Completed on 2025-09-20 12:54:26 UTC

--
-- PostgreSQL database dump complete
--

