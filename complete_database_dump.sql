--
-- PostgreSQL database dump
--

-- Dumped from database version 16.9 (63f4182)
-- Dumped by pg_dump version 16.9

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

DROP PUBLICATION IF EXISTS supabase_realtime;
DROP POLICY IF EXISTS "Users can view project memberships" ON public.project_members;
DROP POLICY IF EXISTS "System can log task status changes" ON public.task_status_history;
DROP POLICY IF EXISTS "System can create audit log entries" ON public.audit_log;
DROP POLICY IF EXISTS "System can create audit entries" ON public.module_access_audit;
DROP POLICY IF EXISTS "Everyone can view departments" ON public.departments;
DROP POLICY IF EXISTS "Everyone can view budget types" ON public.budget_type_config;
ALTER TABLE IF EXISTS ONLY public.weekly_member_availability DROP CONSTRAINT IF EXISTS weekly_member_availability_team_member_id_fkey;
ALTER TABLE IF EXISTS ONLY public.weekly_availability DROP CONSTRAINT IF EXISTS weekly_availability_iteration_week_id_fkey;
ALTER TABLE IF EXISTS ONLY public.weekly_availability DROP CONSTRAINT IF EXISTS weekly_availability_iteration_id_fkey;
ALTER TABLE IF EXISTS ONLY public.verification_results DROP CONSTRAINT IF EXISTS verification_results_job_id_fkey;
ALTER TABLE IF EXISTS ONLY public.team_members DROP CONSTRAINT IF EXISTS team_members_team_id_fkey;
ALTER TABLE IF EXISTS ONLY public.team_capacity_members DROP CONSTRAINT IF EXISTS team_capacity_members_stakeholder_id_fkey;
ALTER TABLE IF EXISTS ONLY public.tasks DROP CONSTRAINT IF EXISTS tasks_project_id_fkey;
ALTER TABLE IF EXISTS ONLY public.tasks DROP CONSTRAINT IF EXISTS tasks_owner_id_fkey;
ALTER TABLE IF EXISTS ONLY public.tasks DROP CONSTRAINT IF EXISTS tasks_milestone_id_fkey;
ALTER TABLE IF EXISTS ONLY public.tasks DROP CONSTRAINT IF EXISTS tasks_department_id_fkey;
ALTER TABLE IF EXISTS ONLY public.stakeholders DROP CONSTRAINT IF EXISTS stakeholders_project_id_fkey;
ALTER TABLE IF EXISTS ONLY public.retrospective_card_votes DROP CONSTRAINT IF EXISTS retrospective_card_votes_card_id_fkey;
ALTER TABLE IF EXISTS ONLY public.retrospective_action_items DROP CONSTRAINT IF EXISTS retrospective_action_items_task_id_fkey;
ALTER TABLE IF EXISTS ONLY public.retrospective_action_items DROP CONSTRAINT IF EXISTS retrospective_action_items_backlog_task_id_fkey;
ALTER TABLE IF EXISTS ONLY public.restoration_logs DROP CONSTRAINT IF EXISTS restoration_logs_job_id_fkey;
ALTER TABLE IF EXISTS ONLY public.projects DROP CONSTRAINT IF EXISTS projects_department_id_fkey;
ALTER TABLE IF EXISTS ONLY public.project_members DROP CONSTRAINT IF EXISTS project_members_project_id_fkey;
ALTER TABLE IF EXISTS ONLY public.project_members DROP CONSTRAINT IF EXISTS project_members_department_id_fkey;
ALTER TABLE IF EXISTS ONLY public.profiles DROP CONSTRAINT IF EXISTS profiles_department_id_fkey;
ALTER TABLE IF EXISTS ONLY public.module_permissions DROP CONSTRAINT IF EXISTS module_permissions_project_id_fkey;
ALTER TABLE IF EXISTS ONLY public.milestones DROP CONSTRAINT IF EXISTS milestones_project_id_fkey;
ALTER TABLE IF EXISTS ONLY public.milestones DROP CONSTRAINT IF EXISTS milestones_department_id_fkey;
ALTER TABLE IF EXISTS ONLY public.member_weekly_availability DROP CONSTRAINT IF EXISTS member_weekly_availability_team_member_id_fkey;
ALTER TABLE IF EXISTS ONLY public.member_weekly_availability DROP CONSTRAINT IF EXISTS member_weekly_availability_iteration_week_id_fkey;
ALTER TABLE IF EXISTS ONLY public.jira_sync_history DROP CONSTRAINT IF EXISTS jira_sync_history_task_id_fkey;
ALTER TABLE IF EXISTS ONLY public.jira_sync_history DROP CONSTRAINT IF EXISTS jira_sync_history_project_id_fkey;
ALTER TABLE IF EXISTS ONLY public.jira_sync_history DROP CONSTRAINT IF EXISTS jira_sync_history_performed_by_fkey;
ALTER TABLE IF EXISTS ONLY public.jira_integrations DROP CONSTRAINT IF EXISTS jira_integrations_project_id_fkey;
ALTER TABLE IF EXISTS ONLY public.jira_integrations DROP CONSTRAINT IF EXISTS jira_integrations_created_by_fkey;
ALTER TABLE IF EXISTS ONLY public.iterations DROP CONSTRAINT IF EXISTS iterations_team_id_fkey;
ALTER TABLE IF EXISTS ONLY public.retrospective_columns DROP CONSTRAINT IF EXISTS fk_retrospective_columns_retrospective_id;
ALTER TABLE IF EXISTS ONLY public.retrospective_cards DROP CONSTRAINT IF EXISTS fk_retrospective_cards_column_id;
ALTER TABLE IF EXISTS ONLY public.retrospective_action_items DROP CONSTRAINT IF EXISTS fk_retrospective_action_items_retrospective_id;
ALTER TABLE IF EXISTS ONLY public.budget_spending DROP CONSTRAINT IF EXISTS fk_budget_spending_category;
ALTER TABLE IF EXISTS ONLY public.budget_receipts DROP CONSTRAINT IF EXISTS fk_budget_receipts_project_budget;
ALTER TABLE IF EXISTS ONLY public.budget_comments DROP CONSTRAINT IF EXISTS fk_budget_comments_project_budget;
ALTER TABLE IF EXISTS ONLY public.budget_categories DROP CONSTRAINT IF EXISTS fk_budget_categories_project_budget;
ALTER TABLE IF EXISTS ONLY public.budget_alert_rules DROP CONSTRAINT IF EXISTS fk_budget_alert_rules_project_budget;
ALTER TABLE IF EXISTS ONLY public.discussion_action_items DROP CONSTRAINT IF EXISTS discussion_action_items_discussion_id_fkey;
ALTER TABLE IF EXISTS ONLY public.audit_log DROP CONSTRAINT IF EXISTS audit_log_project_id_fkey;
DROP INDEX IF EXISTS public.uniq_tcm_iteration_member;
DROP INDEX IF EXISTS public.idx_team_capacity_members_team_member_id;
DROP INDEX IF EXISTS public.idx_team_capacity_members_stakeholder_id;
DROP INDEX IF EXISTS public.idx_tasks_status;
DROP INDEX IF EXISTS public.idx_tasks_project_id;
DROP INDEX IF EXISTS public.idx_tasks_owner_id;
DROP INDEX IF EXISTS public.idx_tasks_milestone_id;
DROP INDEX IF EXISTS public.idx_tasks_department_id;
DROP INDEX IF EXISTS public.idx_task_status_history_task_id;
DROP INDEX IF EXISTS public.idx_task_status_history_changed_at;
DROP INDEX IF EXISTS public.idx_risk_register_status;
DROP INDEX IF EXISTS public.idx_risk_register_project;
DROP INDEX IF EXISTS public.idx_risk_register_department;
DROP INDEX IF EXISTS public.idx_retrospective_card_votes_unique;
DROP INDEX IF EXISTS public.idx_retrospective_card_votes_card_user;
DROP INDEX IF EXISTS public.idx_retrospective_action_items_backlog_task;
DROP INDEX IF EXISTS public.idx_projects_department_id;
DROP INDEX IF EXISTS public.idx_project_members_department_id;
DROP INDEX IF EXISTS public.idx_milestones_project_id;
DROP INDEX IF EXISTS public.idx_milestones_due_date;
DROP INDEX IF EXISTS public.idx_milestones_department_id;
DROP INDEX IF EXISTS public.idx_budget_spending_category_id;
DROP INDEX IF EXISTS public.idx_budget_receipts_project_budget_id;
DROP INDEX IF EXISTS public.idx_budget_comments_project_budget_id;
DROP INDEX IF EXISTS public.idx_budget_categories_project_budget_id;
DROP INDEX IF EXISTS public.idx_budget_alert_rules_project_budget_id;
ALTER TABLE IF EXISTS ONLY public.weekly_member_availability DROP CONSTRAINT IF EXISTS weekly_member_availability_pkey;
ALTER TABLE IF EXISTS ONLY public.weekly_member_availability DROP CONSTRAINT IF EXISTS weekly_member_availability_iteration_week_id_team_member_id_key;
ALTER TABLE IF EXISTS ONLY public.weekly_availability DROP CONSTRAINT IF EXISTS weekly_availability_pkey;
ALTER TABLE IF EXISTS ONLY public.weekly_availability DROP CONSTRAINT IF EXISTS weekly_availability_iteration_week_id_team_member_id_key;
ALTER TABLE IF EXISTS ONLY public.verification_results DROP CONSTRAINT IF EXISTS verification_results_pkey;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_email_key;
ALTER TABLE IF EXISTS ONLY public.user_roles DROP CONSTRAINT IF EXISTS user_roles_user_id_role_key;
ALTER TABLE IF EXISTS ONLY public.user_roles DROP CONSTRAINT IF EXISTS user_roles_pkey;
ALTER TABLE IF EXISTS ONLY public.risk_register DROP CONSTRAINT IF EXISTS uq_risk_code_per_project;
ALTER TABLE IF EXISTS ONLY public.teams DROP CONSTRAINT IF EXISTS teams_pkey;
ALTER TABLE IF EXISTS ONLY public.team_members DROP CONSTRAINT IF EXISTS team_members_pkey;
ALTER TABLE IF EXISTS ONLY public.team_definitions DROP CONSTRAINT IF EXISTS team_definitions_team_id_stakeholder_id_key;
ALTER TABLE IF EXISTS ONLY public.team_definitions DROP CONSTRAINT IF EXISTS team_definitions_pkey;
ALTER TABLE IF EXISTS ONLY public.team_capacity_settings DROP CONSTRAINT IF EXISTS team_capacity_settings_pkey;
ALTER TABLE IF EXISTS ONLY public.team_capacity_members DROP CONSTRAINT IF EXISTS team_capacity_members_pkey;
ALTER TABLE IF EXISTS ONLY public.team_capacity_iterations DROP CONSTRAINT IF EXISTS team_capacity_iterations_pkey;
ALTER TABLE IF EXISTS ONLY public.tasks DROP CONSTRAINT IF EXISTS tasks_pkey;
ALTER TABLE IF EXISTS ONLY public.task_status_history DROP CONSTRAINT IF EXISTS task_status_history_pkey;
ALTER TABLE IF EXISTS ONLY public.task_backlog DROP CONSTRAINT IF EXISTS task_backlog_pkey;
ALTER TABLE IF EXISTS ONLY public.stakeholders DROP CONSTRAINT IF EXISTS stakeholders_pkey;
ALTER TABLE IF EXISTS ONLY public.risk_register DROP CONSTRAINT IF EXISTS risk_register_pkey;
ALTER TABLE IF EXISTS ONLY public.retrospectives DROP CONSTRAINT IF EXISTS retrospectives_pkey;
ALTER TABLE IF EXISTS ONLY public.retrospective_columns DROP CONSTRAINT IF EXISTS retrospective_columns_pkey;
ALTER TABLE IF EXISTS ONLY public.retrospective_cards DROP CONSTRAINT IF EXISTS retrospective_cards_pkey;
ALTER TABLE IF EXISTS ONLY public.retrospective_card_votes DROP CONSTRAINT IF EXISTS retrospective_card_votes_pkey;
ALTER TABLE IF EXISTS ONLY public.retrospective_action_items DROP CONSTRAINT IF EXISTS retrospective_action_items_pkey;
ALTER TABLE IF EXISTS ONLY public.restoration_logs DROP CONSTRAINT IF EXISTS restoration_logs_pkey;
ALTER TABLE IF EXISTS ONLY public.projects DROP CONSTRAINT IF EXISTS projects_pkey;
ALTER TABLE IF EXISTS ONLY public.project_members DROP CONSTRAINT IF EXISTS project_members_project_id_user_id_key;
ALTER TABLE IF EXISTS ONLY public.project_members DROP CONSTRAINT IF EXISTS project_members_pkey;
ALTER TABLE IF EXISTS ONLY public.project_discussions DROP CONSTRAINT IF EXISTS project_discussions_pkey;
ALTER TABLE IF EXISTS ONLY public.project_budgets DROP CONSTRAINT IF EXISTS project_budgets_pkey;
ALTER TABLE IF EXISTS ONLY public.profiles DROP CONSTRAINT IF EXISTS profiles_pkey;
ALTER TABLE IF EXISTS ONLY public.module_permissions DROP CONSTRAINT IF EXISTS module_permissions_project_id_user_id_module_key;
ALTER TABLE IF EXISTS ONLY public.module_permissions DROP CONSTRAINT IF EXISTS module_permissions_pkey;
ALTER TABLE IF EXISTS ONLY public.module_access_audit DROP CONSTRAINT IF EXISTS module_access_audit_pkey;
ALTER TABLE IF EXISTS ONLY public.milestones DROP CONSTRAINT IF EXISTS milestones_pkey;
ALTER TABLE IF EXISTS ONLY public.migration_jobs DROP CONSTRAINT IF EXISTS migration_jobs_pkey;
ALTER TABLE IF EXISTS ONLY public.member_weekly_availability DROP CONSTRAINT IF EXISTS member_weekly_availability_pkey;
ALTER TABLE IF EXISTS ONLY public.member_weekly_availability DROP CONSTRAINT IF EXISTS member_weekly_availability_iteration_week_id_team_member_id_key;
ALTER TABLE IF EXISTS ONLY public.jira_sync_history DROP CONSTRAINT IF EXISTS jira_sync_history_pkey;
ALTER TABLE IF EXISTS ONLY public.jira_integrations DROP CONSTRAINT IF EXISTS jira_integrations_pkey;
ALTER TABLE IF EXISTS ONLY public.iterations DROP CONSTRAINT IF EXISTS iterations_pkey;
ALTER TABLE IF EXISTS ONLY public.iteration_weeks DROP CONSTRAINT IF EXISTS iteration_weeks_pkey;
ALTER TABLE IF EXISTS ONLY public.discussion_change_log DROP CONSTRAINT IF EXISTS discussion_change_log_pkey;
ALTER TABLE IF EXISTS ONLY public.discussion_action_items DROP CONSTRAINT IF EXISTS discussion_action_items_pkey;
ALTER TABLE IF EXISTS ONLY public.departments DROP CONSTRAINT IF EXISTS departments_pkey;
ALTER TABLE IF EXISTS ONLY public.departments DROP CONSTRAINT IF EXISTS departments_name_key;
ALTER TABLE IF EXISTS ONLY public.budget_type_config DROP CONSTRAINT IF EXISTS budget_type_config_pkey;
ALTER TABLE IF EXISTS ONLY public.budget_type_config DROP CONSTRAINT IF EXISTS budget_type_config_code_key;
ALTER TABLE IF EXISTS ONLY public.budget_spending DROP CONSTRAINT IF EXISTS budget_spending_pkey;
ALTER TABLE IF EXISTS ONLY public.budget_receipts DROP CONSTRAINT IF EXISTS budget_receipts_pkey;
ALTER TABLE IF EXISTS ONLY public.budget_comments DROP CONSTRAINT IF EXISTS budget_comments_pkey;
ALTER TABLE IF EXISTS ONLY public.budget_categories DROP CONSTRAINT IF EXISTS budget_categories_pkey;
ALTER TABLE IF EXISTS ONLY public.budget_alert_rules DROP CONSTRAINT IF EXISTS budget_alert_rules_pkey;
ALTER TABLE IF EXISTS ONLY public.audit_log DROP CONSTRAINT IF EXISTS audit_log_pkey;
DROP TABLE IF EXISTS public.weekly_member_availability;
DROP TABLE IF EXISTS public.weekly_availability;
DROP TABLE IF EXISTS public.verification_results;
DROP TABLE IF EXISTS public.users;
DROP TABLE IF EXISTS public.user_roles;
DROP TABLE IF EXISTS public.teams;
DROP TABLE IF EXISTS public.team_members;
DROP TABLE IF EXISTS public.team_definitions;
DROP TABLE IF EXISTS public.team_capacity_settings;
DROP TABLE IF EXISTS public.team_capacity_members;
DROP TABLE IF EXISTS public.team_capacity_iterations;
DROP TABLE IF EXISTS public.tasks;
DROP TABLE IF EXISTS public.task_status_history;
DROP TABLE IF EXISTS public.task_backlog;
DROP TABLE IF EXISTS public.stakeholders;
DROP TABLE IF EXISTS public.risk_register;
DROP VIEW IF EXISTS public.retrospective_analytics;
DROP TABLE IF EXISTS public.retrospectives;
DROP TABLE IF EXISTS public.retrospective_columns;
DROP TABLE IF EXISTS public.retrospective_cards;
DROP TABLE IF EXISTS public.retrospective_card_votes;
DROP TABLE IF EXISTS public.retrospective_action_items;
DROP TABLE IF EXISTS public.restoration_logs;
DROP TABLE IF EXISTS public.projects;
DROP TABLE IF EXISTS public.project_members;
DROP TABLE IF EXISTS public.project_discussions;
DROP TABLE IF EXISTS public.project_budgets;
DROP TABLE IF EXISTS public.profiles;
DROP TABLE IF EXISTS public.module_permissions;
DROP TABLE IF EXISTS public.module_access_audit;
DROP TABLE IF EXISTS public.milestones;
DROP TABLE IF EXISTS public.migration_jobs;
DROP TABLE IF EXISTS public.member_weekly_availability;
DROP TABLE IF EXISTS public.jira_sync_history;
DROP TABLE IF EXISTS public.jira_integrations;
DROP TABLE IF EXISTS public.iterations;
DROP TABLE IF EXISTS public.iteration_weeks;
DROP TABLE IF EXISTS public.discussion_change_log;
DROP TABLE IF EXISTS public.discussion_action_items;
DROP TABLE IF EXISTS public.departments;
DROP TABLE IF EXISTS public.budget_type_config;
DROP TABLE IF EXISTS public.budget_spending;
DROP TABLE IF EXISTS public.budget_receipts;
DROP TABLE IF EXISTS public.budget_comments;
DROP TABLE IF EXISTS public.budget_categories;
DROP TABLE IF EXISTS public.budget_alert_rules;
DROP TABLE IF EXISTS public.audit_log;
DROP TYPE IF EXISTS public.module_name;
DROP TYPE IF EXISTS public.app_role;
DROP TYPE IF EXISTS public.access_level;
-- *not* dropping schema, since initdb creates it
--
-- Name: public; Type: SCHEMA; Schema: -; Owner: -
--

-- *not* creating schema, since initdb creates it


--
-- Name: SCHEMA public; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON SCHEMA public IS '';


--
-- Name: access_level; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.access_level AS ENUM (
    'read',
    'write'
);


--
-- Name: app_role; Type: TYPE; Schema: public; Owner: -
--

CREATE TYPE public.app_role AS ENUM (
    'admin',
    'project_coordinator'
);


--
-- Name: module_name; Type: TYPE; Schema: public; Owner: -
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


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: audit_log; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: budget_alert_rules; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: budget_categories; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.budget_categories (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_budget_id uuid NOT NULL,
    budget_type_code text NOT NULL,
    name text NOT NULL,
    budget_allocated numeric(15,2) DEFAULT 0 NOT NULL,
    budget_received numeric(15,2) DEFAULT 0 NOT NULL,
    amount_spent numeric(15,2) DEFAULT 0 NOT NULL,
    comments text,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: budget_comments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.budget_comments (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_budget_id uuid NOT NULL,
    author uuid NOT NULL,
    text text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: budget_receipts; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: budget_spending; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: budget_type_config; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: departments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.departments (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: discussion_action_items; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: discussion_change_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.discussion_change_log (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    discussion_id uuid,
    action_item_id uuid,
    change_type text NOT NULL,
    field_name text,
    old_value text,
    new_value text,
    changed_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: iteration_weeks; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: iterations; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: jira_integrations; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: jira_sync_history; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: member_weekly_availability; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: migration_jobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.migration_jobs (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    filename text NOT NULL,
    file_size integer NOT NULL,
    status text DEFAULT 'pending'::text NOT NULL,
    backup_info jsonb,
    config jsonb,
    progress integer DEFAULT 0,
    error_message text,
    created_at timestamp without time zone DEFAULT now(),
    updated_at timestamp without time zone DEFAULT now()
);


--
-- Name: milestones; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: module_access_audit; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: module_permissions; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: profiles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.profiles (
    id uuid NOT NULL,
    email text NOT NULL,
    full_name text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    department_id uuid
);


--
-- Name: project_budgets; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: project_discussions; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: project_members; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.project_members (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    project_id uuid NOT NULL,
    user_id uuid NOT NULL,
    role text DEFAULT 'member'::text,
    joined_at timestamp with time zone DEFAULT now(),
    department_id uuid,
    CONSTRAINT project_members_role_check CHECK ((role = ANY (ARRAY['lead'::text, 'member'::text])))
);


--
-- Name: projects; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: restoration_logs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.restoration_logs (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    job_id uuid NOT NULL,
    level text NOT NULL,
    message text NOT NULL,
    "timestamp" timestamp without time zone DEFAULT now()
);


--
-- Name: retrospective_action_items; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: retrospective_card_votes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.retrospective_card_votes (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    card_id uuid NOT NULL,
    user_id uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    metadata jsonb DEFAULT '{}'::jsonb
);


--
-- Name: retrospective_cards; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: retrospective_columns; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: retrospectives; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.retrospectives (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    iteration_id text,
    framework text DEFAULT 'Classic'::text NOT NULL,
    project_id uuid NOT NULL,
    created_by uuid NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    department_id uuid,
    status text DEFAULT 'active'::text NOT NULL
);


--
-- Name: retrospective_analytics; Type: VIEW; Schema: public; Owner: -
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


--
-- Name: risk_register; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: stakeholders; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: task_backlog; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.task_backlog (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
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


--
-- Name: task_status_history; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: tasks; Type: TABLE; Schema: public; Owner: -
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
    jira_last_sync timestamp with time zone,
    "position" integer DEFAULT 0 NOT NULL
);


--
-- Name: team_capacity_iterations; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: team_capacity_members; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: team_capacity_settings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.team_capacity_settings (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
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


--
-- Name: team_definitions; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: team_members; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: teams; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: user_roles; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_roles (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    user_id uuid NOT NULL,
    role public.app_role NOT NULL,
    assigned_at timestamp with time zone DEFAULT now()
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    email text NOT NULL,
    password_hash text NOT NULL,
    role text DEFAULT 'user'::text NOT NULL,
    created_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP
);


--
-- Name: verification_results; Type: TABLE; Schema: public; Owner: -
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


--
-- Name: weekly_availability; Type: TABLE; Schema: public; Owner: -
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
    effective_capacity numeric(5,2) DEFAULT 5.00 NOT NULL,
    notes text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: weekly_member_availability; Type: TABLE; Schema: public; Owner: -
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


--
-- Data for Name: audit_log; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.audit_log (id, project_id, user_id, module, action, entity_type, entity_id, old_values, new_values, description, created_at) FROM stdin;
\.


--
-- Data for Name: budget_alert_rules; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.budget_alert_rules (id, project_budget_id, condition_type, threshold_value, severity, message, is_active, created_by, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: budget_categories; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.budget_categories (id, project_budget_id, budget_type_code, name, budget_allocated, budget_received, amount_spent, comments, created_by, created_at, updated_at) FROM stdin;
8e34a463-af00-462e-877e-247e4689a3b4	d91bfa73-6311-419e-8aa7-2008958c845c	LABOR	A350 XWB Avionics System Upgrade - Personnel Costs	3000000.00	2400000.00	1590083.37	Initial budget allocation for Labor Costs activities	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:05:49.69152+00	2025-09-21 06:05:49.69152+00
fa8f48fe-d455-423a-9bca-84c26c8dd9eb	8cbdefd1-2fa9-4fc9-b0ea-27bb88f2431a	CAPEX	A380 Predictive Maintenance System - Equipment & Assets	4250000.00	3500000.00	1321590.10	Initial budget allocation for Capital Expenditure activities	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:05:49.69152+00	2025-09-21 06:05:49.69152+00
2636366b-0b1d-4dce-9604-5cfa4d058550	8cbdefd1-2fa9-4fc9-b0ea-27bb88f2431a	LABOR	A380 Predictive Maintenance System - Personnel Costs	1700000.00	1400000.00	1043146.99	Initial budget allocation for Labor Costs activities	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:05:49.69152+00	2025-09-21 06:05:49.69152+00
773ef6dd-f880-4f4f-8ff0-217cdee14024	27975c77-aaa1-4862-8243-32306c35fca7	CAPEX	H160 Enhanced Safety Systems - Equipment & Assets	2600000.00	2000000.00	132052.07	Initial budget allocation for Capital Expenditure activities	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:05:49.69152+00	2025-09-21 06:05:49.69152+00
db428433-49c3-4d8a-b1c4-fb77fc77845b	27975c77-aaa1-4862-8243-32306c35fca7	OPEX	H160 Enhanced Safety Systems - Operational Expenses	1560000.00	1200000.00	942507.19	Initial budget allocation for Operational Expenditure activities	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:05:49.69152+00	2025-09-21 06:05:49.69152+00
ef523818-6342-43cc-9623-4b695352ad1b	27975c77-aaa1-4862-8243-32306c35fca7	LABOR	H160 Enhanced Safety Systems - Personnel Costs	1040000.00	800000.00	446383.07	Initial budget allocation for Labor Costs activities	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:05:49.69152+00	2025-09-21 06:05:49.69152+00
52d1700f-5e7b-45e2-b0a4-97db38851986	315d08a2-6adf-4070-b233-9e350db12a0e	CAPEX	Military SATCOM Network Modernization - Equipment & Assets	12500000.00	10000000.00	5984547.95	Initial budget allocation for Capital Expenditure activities	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:05:49.69152+00	2025-09-21 06:05:49.69152+00
62ecb63a-7af3-4087-b4d3-d91a782bc89c	315d08a2-6adf-4070-b233-9e350db12a0e	OPEX	Military SATCOM Network Modernization - Operational Expenses	7500000.00	6000000.00	3394382.97	Initial budget allocation for Operational Expenditure activities	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:05:49.69152+00	2025-09-21 06:05:49.69152+00
db51cc0b-b730-488a-b321-130fdab37118	315d08a2-6adf-4070-b233-9e350db12a0e	LABOR	Military SATCOM Network Modernization - Personnel Costs	5000000.00	4000000.00	305087.09	Initial budget allocation for Labor Costs activities	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:05:49.69152+00	2025-09-21 06:05:49.69152+00
4bc881f2-597b-48de-820d-0b14705533b9	5e3cdb00-971e-4bb5-89fe-03df4d8afe52	CAPEX	ESA Mars Sample Return Support Systems - Equipment & Assets	6000000.00	4500000.00	2329371.52	Initial budget allocation for Capital Expenditure activities	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:05:49.69152+00	2025-09-21 06:05:49.69152+00
ab30790e-a608-45ec-bf49-204af213fc1d	5e3cdb00-971e-4bb5-89fe-03df4d8afe52	OPEX	ESA Mars Sample Return Support Systems - Operational Expenses	3600000.00	2700000.00	201791.72	Initial budget allocation for Operational Expenditure activities	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:05:49.69152+00	2025-09-21 06:05:49.69152+00
19e86893-9627-4bdf-b313-af61593b2e11	5e3cdb00-971e-4bb5-89fe-03df4d8afe52	LABOR	ESA Mars Sample Return Support Systems - Personnel Costs	2400000.00	1800000.00	1069603.15	Initial budget allocation for Labor Costs activities	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:05:49.69152+00	2025-09-21 06:05:49.69152+00
da22373b-02b0-4182-b97c-96daa02b0ca3	226bf909-9d9c-4b8d-8996-a7097b1e7d9b	CAPEX	Hamburg Factory Digital Transformation - Equipment & Assets	9000000.00	7500000.00	5137715.61	Initial budget allocation for Capital Expenditure activities	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:05:49.69152+00	2025-09-21 06:05:49.69152+00
b735b1f5-739e-4678-a38e-bc90c75db336	226bf909-9d9c-4b8d-8996-a7097b1e7d9b	OPEX	Hamburg Factory Digital Transformation - Operational Expenses	5400000.00	4500000.00	1205019.06	Initial budget allocation for Operational Expenditure activities	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:05:49.69152+00	2025-09-21 06:05:49.69152+00
779c29cb-ec29-41e3-8898-e7ada63c7239	226bf909-9d9c-4b8d-8996-a7097b1e7d9b	LABOR	Hamburg Factory Digital Transformation - Personnel Costs	3600000.00	3000000.00	1760098.26	Initial budget allocation for Labor Costs activities	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:05:49.69152+00	2025-09-21 06:05:49.69152+00
ad69cdfd-0c7f-4e3e-a7d5-2c0df8015e7b	d126a06c-8311-4aeb-98e8-85b4938127f5	development	sss-up	123.00	200.00	0.00	com	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-23 05:19:39.588+00	2025-09-23 05:44:17.142+00
646ebaf8-616e-48dd-bbbc-cb51d8451a75	8cbdefd1-2fa9-4fc9-b0ea-27bb88f2431a	OPEX	A380 Predictive Maintenance System - Operational Expenses	2550000.00	2100000.00	595894.82	Initial budget allocation for Operational Expenditure activities	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:05:49.69152+00	2025-09-23 07:33:47.39+00
ec7d3bfd-f179-49a5-8ff6-7092d424355a	eeb96267-1b89-4f26-bac0-f4a6a8a2ba42	development	aaa	2200.00	0.00	0.00	11	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-23 07:47:27.844295+00	2025-09-23 07:48:00.377+00
a02ff637-ca8d-4c1c-a828-dc5352032653	03315cd9-6e2f-4e10-9c42-b179df28f5ec	preventive_maintenance	Q1-PM	5000.00	5000.00	0.00		6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-25 05:48:52.975694+00	2025-09-25 05:49:06.497+00
9a2114d9-86aa-4958-8eaa-729cb791e256	03315cd9-6e2f-4e10-9c42-b179df28f5ec	development	D1	5000.00	0.00	0.00		6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-25 05:51:29.39732+00	2025-09-25 05:51:29.39732+00
ab91a168-324f-4760-a42b-3c91695bc1fa	d91bfa73-6311-419e-8aa7-2008958c845c	development	A350 XWB Avionics System Upgrade - Equipment & Assets	8500000.00	7000000.00	2862362.15	Initial budget allocation for Capital Expenditure activitiess	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:05:49.69152+00	2025-09-22 08:09:06.783+00
e94008c1-110e-43cd-96f6-11a75df6ed49	d91bfa73-6311-419e-8aa7-2008958c845c	development	31	31.00	0.00	0.00	21	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-22 08:10:59.409962+00	2025-09-22 08:10:59.409962+00
3eb4e7b0-ea19-4a5a-be21-48793856798f	d91bfa73-6311-419e-8aa7-2008958c845c	OPEX	A350 XWB Avionics System Upgrade - Operational Expenses	3500000.00	3600000.00	1884343.11	Initial budget allocation for Operational Expenditure activities	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:05:49.69152+00	2025-09-23 05:01:54.351+00
\.


--
-- Data for Name: budget_comments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.budget_comments (id, project_budget_id, author, text, created_at) FROM stdin;
\.


--
-- Data for Name: budget_receipts; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.budget_receipts (id, project_budget_id, date, source, amount, received_by, notes, is_restricted, restricted_to_category, created_by, created_at, updated_at) FROM stdin;
767f4c4d-4a09-4d2a-921a-f642a20767c2	8cbdefd1-2fa9-4fc9-b0ea-27bb88f2431a	2024-04-28	ESA Space Programs Funding	893951.01	db6b9855-b37c-47df-ad7d-cd82777866fa	Funding received for project milestones and deliverables	f	\N	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:06:09.684912+00	2025-09-21 06:06:09.684912+00
c3dac87d-1087-4fc3-adf9-dd63a85a7cf8	315d08a2-6adf-4070-b233-9e350db12a0e	2024-02-28	French Government Defense Contract	8213211.95	db6b9855-b37c-47df-ad7d-cd82777866fa	Funding received for project milestones and deliverables	f	\N	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:06:09.684912+00	2025-09-21 06:06:09.684912+00
9cdb39f3-e1b0-4739-bb68-3247962c2237	226bf909-9d9c-4b8d-8996-a7097b1e7d9b	2024-04-26	ESA Space Programs Funding	5554142.22	db6b9855-b37c-47df-ad7d-cd82777866fa	Funding received for project milestones and deliverables	f	\N	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:06:09.684912+00	2025-09-21 06:06:09.684912+00
\.


--
-- Data for Name: budget_spending; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.budget_spending (id, budget_category_id, date, vendor, description, invoice_id, amount, payment_method, approved_by, status, created_by, created_at, updated_at) FROM stdin;
ec0f2825-6232-4fc8-a7f1-197c0a373b54	ab91a168-324f-4760-a42b-3c91695bc1fa	2025-08-28	Siemens AG	Equipment purchase and installation	INV-946978	27083.39	purchase_order	50c0c920-6f52-4090-9eff-f9c160f0f99e	paid	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:06:04.673018+00	2025-09-21 06:06:04.673018+00
a828831c-e1e9-4855-9e3a-2249b112aa02	3eb4e7b0-ea19-4a5a-be21-48793856798f	2025-10-04	Safran Electronics	Operational expenses for project activities	INV-925138	37555.73	purchase_order	50c0c920-6f52-4090-9eff-f9c160f0f99e	pending	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:06:04.673018+00	2025-09-21 06:06:04.673018+00
1a1daae5-163a-4e86-be4d-a13b91d03831	8e34a463-af00-462e-877e-247e4689a3b4	2025-09-27	Safran Electronics	Engineering consulting services	INV-346229	54947.26	purchase_order	50c0c920-6f52-4090-9eff-f9c160f0f99e	approved	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:06:04.673018+00	2025-09-21 06:06:04.673018+00
5346595b-2cbc-4959-a448-37ef1b01769d	fa8f48fe-d455-423a-9bca-84c26c8dd9eb	2025-08-28	Collins Aerospace	Equipment purchase and installation	INV-229564	23300.25	credit_card	50c0c920-6f52-4090-9eff-f9c160f0f99e	paid	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:06:04.673018+00	2025-09-21 06:06:04.673018+00
bd83f197-9eab-4dc9-b40d-a91cf7a46353	646ebaf8-616e-48dd-bbbc-cb51d8451a75	2025-09-07	Siemens AG	Operational expenses for project activities	INV-906604	14454.69	purchase_order	50c0c920-6f52-4090-9eff-f9c160f0f99e	approved	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:06:04.673018+00	2025-09-21 06:06:04.673018+00
7e822bc9-bb8d-4374-801a-ba5279cade59	2636366b-0b1d-4dce-9604-5cfa4d058550	2025-09-09	Dassault Systemes	Engineering consulting services	INV-597507	10535.07	purchase_order	50c0c920-6f52-4090-9eff-f9c160f0f99e	pending	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:06:04.673018+00	2025-09-21 06:06:04.673018+00
00b22ae7-ec15-4469-a555-d0ad68a3ec7d	52d1700f-5e7b-45e2-b0a4-97db38851986	2025-10-03	Thales Group	Equipment purchase and installation	INV-303190	8693.55	credit_card	50c0c920-6f52-4090-9eff-f9c160f0f99e	pending	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:06:04.673018+00	2025-09-21 06:06:04.673018+00
2f1d87d5-280f-422e-a319-fe96c6a7a061	db51cc0b-b730-488a-b321-130fdab37118	2025-10-17	Thales Group	Engineering consulting services	INV-457022	19200.55	purchase_order	50c0c920-6f52-4090-9eff-f9c160f0f99e	approved	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:06:04.673018+00	2025-09-21 06:06:04.673018+00
4bc37957-5ea9-45dd-9a24-381b0bab65cb	ab30790e-a608-45ec-bf49-204af213fc1d	2025-09-19	Collins Aerospace	Operational expenses for project activities	INV-596189	41670.32	purchase_order	50c0c920-6f52-4090-9eff-f9c160f0f99e	pending	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:06:04.673018+00	2025-09-21 06:06:04.673018+00
d351b0d7-6b37-4e9d-94f2-42d297d02434	19e86893-9627-4bdf-b313-af61593b2e11	2025-10-17	Safran Electronics	Engineering consulting services	INV-282128	7698.17	credit_card	50c0c920-6f52-4090-9eff-f9c160f0f99e	pending	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:06:04.673018+00	2025-09-21 06:06:04.673018+00
e796fa83-9606-425b-b964-b0fee24eeef8	da22373b-02b0-4182-b97c-96daa02b0ca3	2025-08-25	Honeywell Aerospace	Equipment purchase and installation	INV-917486	37088.17	credit_card	50c0c920-6f52-4090-9eff-f9c160f0f99e	pending	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:06:04.673018+00	2025-09-21 06:06:04.673018+00
84c8c0eb-972f-4559-97fb-1adc6b2b34cc	b735b1f5-739e-4678-a38e-bc90c75db336	2025-09-26	Safran Electronics	Operational expenses for project activities	INV-168235	29121.74	purchase_order	50c0c920-6f52-4090-9eff-f9c160f0f99e	paid	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:06:04.673018+00	2025-09-21 06:06:04.673018+00
dc462d32-2205-49bb-9be9-919863ce5f80	779c29cb-ec29-41e3-8898-e7ada63c7239	2025-09-04	Dassault Systemes	Engineering consulting services	INV-216331	9034.50	purchase_order	50c0c920-6f52-4090-9eff-f9c160f0f99e	pending	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:06:04.673018+00	2025-09-21 06:06:04.673018+00
0da3b78e-8e99-47b1-be2f-9d6f850f3c5c	e94008c1-110e-43cd-96f6-11a75df6ed49	2025-09-11	111	11	111	111111.00		\N	paid	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-22 08:11:13.68418+00	2025-09-22 08:11:13.68418+00
a7e1db4f-a481-439e-9961-51ca820f5f7a	ec7d3bfd-f179-49a5-8ff6-7092d424355a	2025-09-24	qq			11.00		\N	pending	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-23 07:47:43.881605+00	2025-09-23 07:47:43.881605+00
f4243610-696e-4f26-af1e-764fcb2cd827	a02ff637-ca8d-4c1c-a828-dc5352032653	2025-09-23	A			100.00		\N	pending	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-25 05:49:19.84117+00	2025-09-25 05:49:19.84117+00
cbdecb2b-8b7d-44a8-8184-fff2061eb2fb	a02ff637-ca8d-4c1c-a828-dc5352032653	2025-09-30	AA	AA		200.00		\N	pending	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-25 05:49:53.77535+00	2025-09-25 05:49:53.77535+00
2be404f5-896f-458d-ab62-46247d53eb5a	a02ff637-ca8d-4c1c-a828-dc5352032653	2025-09-30				4000.00		\N	pending	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-25 05:50:09.28406+00	2025-09-25 05:50:09.28406+00
2ca6ec51-b70e-4f52-b633-be9373d8e556	9a2114d9-86aa-4958-8eaa-729cb791e256	2025-10-01				4000.00		\N	pending	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-25 05:52:03.006611+00	2025-09-25 05:52:03.006611+00
\.


--
-- Data for Name: budget_type_config; Type: TABLE DATA; Schema: public; Owner: -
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
-- Data for Name: departments; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.departments (id, name, created_at, updated_at) FROM stdin;
25028c78-ff61-4cd5-80f1-2e245cf1a4ea	DPSA	2025-08-26 23:50:28.066123+00	2025-08-26 23:50:28.066123+00
fd462524-6cfb-4b7a-ac5b-5226e386fec8	DPSC	2025-08-26 23:50:40.175846+00	2025-08-26 23:50:40.175846+00
3af3b0f4-adca-4f11-826c-20ed36b31d46	DPST	2025-08-26 23:50:45.674829+00	2025-08-26 23:50:45.674829+00
20e21060-0918-4309-a9cf-f5c6709dd90c	SAG	2025-08-31 07:39:48.037802+00	2025-08-31 07:39:48.037802+00
5025cd18-dad2-4d19-87ae-e3d06463338d	Engineering	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
c21d35c1-d5ea-463c-9141-53d4e06abed1	Avionics	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
8418152f-1feb-43ea-bfa7-3b5b023c14e0	Manufacturing	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
4143ee7d-489f-419a-a28b-54c9d1069142	Quality Assurance	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
b84ea84c-d685-40f8-bfac-df2a58d7a4a9	Program Management	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
4f7d480d-e174-4f66-9033-9d2db7175572	Finance	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
74b8a101-fd14-431c-b2d3-6a42354a850c	Defense & Space	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
7e406794-ff1e-4ba1-8d76-28fa49df582c	Helicopters	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
7a1ac6ec-05da-4eae-a466-f40c89a124b9	Digital Transformation	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
\.


--
-- Data for Name: discussion_action_items; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.discussion_action_items (id, discussion_id, task_description, owner_id, target_date, status, created_by, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: discussion_change_log; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.discussion_change_log (id, discussion_id, action_item_id, change_type, field_name, old_value, new_value, changed_by, created_at) FROM stdin;
\.


--
-- Data for Name: iteration_weeks; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.iteration_weeks (id, iteration_id, week_index, week_start, week_end, created_at, updated_at) FROM stdin;
2d127b3f-feb7-4bfc-9160-7baaddfb8c49	6e5ef355-787e-417d-9d41-9745f655a467	1	2024-01-15	2024-01-21	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
9a977c4f-6804-46db-b14b-21573584d220	6e5ef355-787e-417d-9d41-9745f655a467	2	2024-01-22	2024-01-28	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
e440cbab-86c8-4cd8-8604-637c4242394c	42df710a-64ae-4a80-a6ab-12eb9fd8b8fd	1	2024-01-29	2024-02-04	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
77bdf86f-76be-425a-af38-eba0845f0a3b	42df710a-64ae-4a80-a6ab-12eb9fd8b8fd	2	2024-02-05	2024-02-11	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
b4951487-8ea8-4eaf-9208-871fbde34de2	3747f9d9-d18f-4667-bb37-744421e2ceac	1	2024-02-12	2024-02-18	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
536cde0b-7b1c-45ec-a660-e65bfbf99bce	3747f9d9-d18f-4667-bb37-744421e2ceac	2	2024-02-19	2024-02-25	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
51568f91-7955-47cc-b04f-23c0b271e23f	75e4f1a7-b121-4080-93ec-525c40d5b2a9	1	2024-02-26	2024-03-03	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
fc5e0ce2-2c9d-4be0-b880-7bd4973d02f8	75e4f1a7-b121-4080-93ec-525c40d5b2a9	2	2024-03-04	2024-03-10	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
28b4fefc-9171-409e-960f-2d0e0b927dda	6782b3d1-0145-4b73-9d7f-4954e82dedc9	1	2024-02-01	2024-02-07	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
dbc53ca7-683f-4c7d-951c-2a0dea35c48a	6782b3d1-0145-4b73-9d7f-4954e82dedc9	2	2024-02-08	2024-02-14	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
f33613f7-209d-411a-ba0b-aae0a979257f	80cdbad3-586b-4229-a6d4-7d803eb26c92	1	2024-02-15	2024-02-21	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
cd0a9177-8a7e-4346-a563-bf03a009f27a	80cdbad3-586b-4229-a6d4-7d803eb26c92	2	2024-02-22	2024-02-28	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
ee40a303-9148-40b6-8c9c-090a32a5087d	b0039525-6626-4285-bba8-387031ac76d9	1	2024-02-29	2024-03-06	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
03359ccc-0e8e-4014-8289-f210afe8af86	b0039525-6626-4285-bba8-387031ac76d9	2	2024-03-07	2024-03-13	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
e242deab-b590-4b2f-8aae-bef1c5144c67	3acce905-5780-45f8-ad0d-c5cef2a5377d	1	2024-03-14	2024-03-20	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
06953bf9-390c-4241-9b26-9e72ad65d47f	3acce905-5780-45f8-ad0d-c5cef2a5377d	2	2024-03-21	2024-03-27	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
d75ee60e-7e01-47e2-9f55-1b0830545e94	1536e1e9-18cf-4bd2-b71e-08afc892474c	1	2024-04-01	2024-04-07	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
cfadbed2-49e2-4eaa-af14-8c790d7388a7	1536e1e9-18cf-4bd2-b71e-08afc892474c	2	2024-04-08	2024-04-14	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
f904823a-e89b-43d7-ad49-8350910a5c30	0d6189f5-eb95-4e2c-8427-8c2f8cdd5f3f	1	2024-04-15	2024-04-21	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
98faef7b-4611-4a9c-be39-04487758d330	0d6189f5-eb95-4e2c-8427-8c2f8cdd5f3f	2	2024-04-22	2024-04-28	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
4df90ee1-a14a-4497-9358-c92f0771f24d	e94fe6de-bfe9-40ca-bafc-08a89d8c303b	1	2024-04-29	2024-05-05	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
84359527-5120-4b79-b4d1-567e00074977	e94fe6de-bfe9-40ca-bafc-08a89d8c303b	2	2024-05-06	2024-05-12	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
bae7d2e7-ae67-4fbd-842d-cad41a417a87	e169f637-e5c2-40cf-aa06-6092c926c37d	1	2024-05-13	2024-05-19	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
8b90b2dd-cba2-44d1-b81b-6fbb539c55c3	e169f637-e5c2-40cf-aa06-6092c926c37d	2	2024-05-20	2024-05-26	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
9c340170-22d8-4e72-911e-0e09b5d0de66	fdc2729d-c00e-4d24-8bdc-1678504d0e18	1	2024-01-01	2024-01-07	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
c2a7c8fe-3048-4b0b-9a98-ee4d0f6c7d5a	fdc2729d-c00e-4d24-8bdc-1678504d0e18	2	2024-01-08	2024-01-14	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
98958f45-a0e6-49c1-b174-62b1c0fd64c1	1edc0ebe-1b19-40f0-a090-71130b445eb2	1	2024-01-15	2024-01-21	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
8b80cce6-6eda-49ba-a29a-a37b5fef5c93	1edc0ebe-1b19-40f0-a090-71130b445eb2	2	2024-01-22	2024-01-28	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
148a528a-1ff8-4557-80d5-d6e98441f36a	b4b12bc8-2e9f-48e0-8dc6-9e83feaef3a2	1	2024-01-29	2024-02-04	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
33899cb8-20ef-41c3-ad94-d57890fe3b27	b4b12bc8-2e9f-48e0-8dc6-9e83feaef3a2	2	2024-02-05	2024-02-11	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
1522718e-3260-4f6f-8bee-d72f7c055e4b	dc01b3ae-be8e-49e6-9a1a-db720c5aa5c1	1	2024-02-12	2024-02-18	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
30e6d5aa-7bee-45d8-a0cd-1416da445a37	dc01b3ae-be8e-49e6-9a1a-db720c5aa5c1	2	2024-02-19	2024-02-25	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
f43264bc-2ca9-4585-992e-aeaf9c7d9330	2ab1941a-a28c-4ec8-9432-792e25dbddca	1	2024-06-01	2024-06-07	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
db3a1a70-8d0d-4242-af93-4282f7da6a32	2ab1941a-a28c-4ec8-9432-792e25dbddca	2	2024-06-08	2024-06-14	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
f8f71669-ead3-4742-9e35-4e9eb856354c	f46a44da-fc66-44c3-980c-4d91ae7212e5	1	2024-06-15	2024-06-21	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
4208313c-a921-423e-893d-7e31ecf13f4f	f46a44da-fc66-44c3-980c-4d91ae7212e5	2	2024-06-22	2024-06-28	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
1abf2429-c0a0-477b-8596-1879b8f4b962	60408989-038e-4d69-94b8-d9a7d3adfcd9	1	2024-06-29	2024-07-05	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
87c4d024-f60f-4d51-ae29-d70a928ed46d	60408989-038e-4d69-94b8-d9a7d3adfcd9	2	2024-07-06	2024-07-12	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
9b77dfed-b960-4cb1-b58b-6a8c5f23d3fe	6552e261-c148-4073-b5e1-4b304d161c1e	1	2024-07-13	2024-07-19	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
1ff1378a-2b28-47e0-9cc1-1bfc512535df	6552e261-c148-4073-b5e1-4b304d161c1e	2	2024-07-20	2024-07-26	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
f13bad2e-d7e7-4850-b5f0-47cfaa2603b4	2c91f456-ef38-473a-aa01-21e83295d6b9	1	2024-03-01	2024-03-07	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
b19a0712-b222-47cf-b685-467e76a38006	2c91f456-ef38-473a-aa01-21e83295d6b9	2	2024-03-08	2024-03-14	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
f6a352c6-1c10-497f-868a-23bf882661f6	3bcad6a5-6363-403a-b0e7-8aeffe8e4479	1	2024-03-15	2024-03-21	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
ea1b786c-3a70-4990-a5b2-1712fff00f41	3bcad6a5-6363-403a-b0e7-8aeffe8e4479	2	2024-03-22	2024-03-28	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
decd006a-ba4e-4c0c-bd28-20e43e3ea96e	5cbd4644-189e-4552-a00c-39196e295768	1	2024-03-29	2024-04-04	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
f8feb2c4-c48e-4326-a836-837763ee1d00	5cbd4644-189e-4552-a00c-39196e295768	2	2024-04-05	2024-04-11	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
0d02af9c-2bd1-48b7-a215-8fb183487fb4	66e29b08-ccc0-4f60-ad7f-f1fe20a45f61	1	2024-04-12	2024-04-18	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
50d18099-8a2d-497a-9672-0f433e64ba2f	66e29b08-ccc0-4f60-ad7f-f1fe20a45f61	2	2024-04-19	2024-04-25	2025-09-21 06:06:50.932632+00	2025-09-21 06:06:50.932632+00
51d80c8e-7411-4d29-90a7-3210ee434349	a6b278c0-0c15-4989-a44e-aa7846749324	1	2025-09-23	2025-09-25	2025-09-22 08:28:21.944734+00	2025-09-22 08:28:21.944734+00
24b82553-8293-4bb5-a931-a95696a3ee9d	f49577d2-1357-4a71-8594-0012a6973db5	1	2025-09-23	2025-09-29	2025-09-23 05:42:18.617457+00	2025-09-23 05:42:18.617457+00
2351168a-128b-47ac-8185-bdb237e31ea4	f49577d2-1357-4a71-8594-0012a6973db5	2	2025-09-30	2025-10-06	2025-09-23 05:42:18.617457+00	2025-09-23 05:42:18.617457+00
6f18b375-bc42-44b2-bdb3-9e9f327dcb4b	f49577d2-1357-4a71-8594-0012a6973db5	3	2025-10-07	2025-10-13	2025-09-23 05:42:18.617457+00	2025-09-23 05:42:18.617457+00
907bff06-3a6a-47d6-98ab-f219235d9f06	f49577d2-1357-4a71-8594-0012a6973db5	4	2025-10-14	2025-10-14	2025-09-23 05:42:18.617457+00	2025-09-23 05:42:18.617457+00
\.


--
-- Data for Name: iterations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.iterations (id, project_id, team_id, name, type, start_date, end_date, weeks_count, created_by, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: jira_integrations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.jira_integrations (id, project_id, jira_base_url, jira_email, jira_api_token, jira_project_key, jira_project_id, enabled, sync_enabled, created_at, updated_at, auto_sync, field_mapping, last_sync, created_by) FROM stdin;
\.


--
-- Data for Name: jira_sync_history; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.jira_sync_history (id, project_id, task_id, jira_issue_key, sync_direction, status, sync_details, error_message, created_at, operation, sync_data, performed_by) FROM stdin;
\.


--
-- Data for Name: member_weekly_availability; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.member_weekly_availability (id, iteration_week_id, team_member_id, leaves, availability_percent, effective_capacity, created_at, updated_at, calculated_days_present, calculated_days_total, notes) FROM stdin;
\.


--
-- Data for Name: migration_jobs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.migration_jobs (id, filename, file_size, status, backup_info, config, progress, error_message, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: milestones; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.milestones (id, project_id, name, description, due_date, status, created_at, updated_at, created_by, department_id) FROM stdin;
8dc77f99-8461-45bf-9227-d5cecf7e6a83	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	Requirements Analysis	Complete analysis of technical and regulatory requirements	2024-02-14	completed	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1
f50d3d47-b5b2-4d27-8af3-ed74788a4819	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	Design Phase	Detailed system design and architecture specification	2024-04-14	in_progress	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1
527f0dd3-a778-4c06-aebe-3a9494f99349	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	Development Kickoff	Start of main development activities	2024-05-14	in_progress	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1
2bd10f91-bee1-4c7e-b41e-736852b3cdb0	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	System Integration	Integration of all system components	2024-09-11	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1
b61ada94-bcc0-459b-a569-ae6895f6818a	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	Testing & Validation	Comprehensive testing including certification requirements	2024-11-10	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1
8a11b82c-6dc0-415c-a6a7-1780bd12161c	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	Production Delivery	Final delivery and production rollout	2025-01-14	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1
a9ab3ea3-613d-44d2-b8c2-938fb4665330	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	Requirements Analysis	Complete analysis of technical and regulatory requirements	2024-03-02	completed	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d
e88696ea-5d3b-43da-ae7e-32f3dde5b550	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	Design Phase	Detailed system design and architecture specification	2024-05-01	in_progress	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d
db5918de-d61f-4dd8-ab99-f425ce02a7f4	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	Development Kickoff	Start of main development activities	2024-05-31	in_progress	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d
d3a20a3c-ad6f-4bd6-a008-9589cabb08f9	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	System Integration	Integration of all system components	2024-09-28	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d
9447ed02-0274-4fca-9e5a-c74816a3c5ff	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	Testing & Validation	Comprehensive testing including certification requirements	2024-11-27	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d
acb266d0-c399-4737-acaf-c65a7654a46e	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	Production Delivery	Final delivery and production rollout	2025-01-31	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d
6effe7a7-62e0-4cae-826a-a8fa393f12c4	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Requirements Analysis	Complete analysis of technical and regulatory requirements	2024-05-01	completed	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c
51b5e4af-b488-4789-879e-3a9d93b081b7	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Design Phase	Detailed system design and architecture specification	2024-06-30	in_progress	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c
2b74cc95-05f3-4430-826d-1d19dd2e727c	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Development Kickoff	Start of main development activities	2024-07-30	in_progress	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c
f930e1ed-f475-4a72-9ff7-196b608e7fd1	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	System Integration	Integration of all system components	2024-11-27	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c
f99621f1-8abc-4e69-9abd-ff581d362beb	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Testing & Validation	Comprehensive testing including certification requirements	2025-01-26	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c
5535eee4-4a8c-43bb-aec1-67499ce53c1b	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Production Delivery	Final delivery and production rollout	2025-04-01	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c
c1034815-20be-435e-96ec-1bccc856f745	25ba5197-10fc-4ad6-9c50-453a171c9e58	Requirements Analysis	Complete analysis of technical and regulatory requirements	2024-01-31	completed	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c
3aeee9c2-4f08-4b44-a7cb-ec7c54f58d33	25ba5197-10fc-4ad6-9c50-453a171c9e58	Design Phase	Detailed system design and architecture specification	2024-03-31	in_progress	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c
eda559f4-598c-4500-b876-207c5a8cc8e7	25ba5197-10fc-4ad6-9c50-453a171c9e58	Development Kickoff	Start of main development activities	2024-04-30	in_progress	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c
76e5ad20-b6b9-4e1f-b0e8-c9f5f7db37b7	25ba5197-10fc-4ad6-9c50-453a171c9e58	System Integration	Integration of all system components	2024-08-28	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c
9d4cd0f0-008c-486e-8560-6f325f83bf8a	25ba5197-10fc-4ad6-9c50-453a171c9e58	Testing & Validation	Comprehensive testing including certification requirements	2024-10-27	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c
c70d5328-7766-49e5-ae58-26ef261d659c	25ba5197-10fc-4ad6-9c50-453a171c9e58	Production Delivery	Final delivery and production rollout	2024-12-31	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c
a4c5d90e-8480-4fd4-b02b-eec95427da67	df4a2bef-087b-49ad-9513-59d5714d1f34	Requirements Analysis	Complete analysis of technical and regulatory requirements	2024-07-01	completed	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c
97bf7539-e5aa-491e-b823-19b67f25105e	df4a2bef-087b-49ad-9513-59d5714d1f34	Design Phase	Detailed system design and architecture specification	2024-08-30	in_progress	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c
801d1db6-1a00-4427-8265-b6bfeef6028f	df4a2bef-087b-49ad-9513-59d5714d1f34	Development Kickoff	Start of main development activities	2024-09-29	in_progress	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c
a520d890-a17c-40c6-a0de-01ea6b8a24af	df4a2bef-087b-49ad-9513-59d5714d1f34	System Integration	Integration of all system components	2025-01-27	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c
f405edd8-4d76-420a-a94d-4a7ba2bdf2d1	df4a2bef-087b-49ad-9513-59d5714d1f34	Testing & Validation	Comprehensive testing including certification requirements	2025-03-28	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c
00b14475-01d3-4643-b811-4f01e05bfb1e	df4a2bef-087b-49ad-9513-59d5714d1f34	Production Delivery	Final delivery and production rollout	2025-06-01	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c
e381b114-4f01-4e4f-9515-74620e572f6b	c6e97940-2466-419e-8bcd-3bad66159288	Requirements Analysis	Complete analysis of technical and regulatory requirements	2024-03-31	completed	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9
f1514348-7045-4c50-9383-ac40f994d119	c6e97940-2466-419e-8bcd-3bad66159288	Design Phase	Detailed system design and architecture specification	2024-05-30	in_progress	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9
f29eb476-78ef-4989-a1ae-1d7f836b7c01	c6e97940-2466-419e-8bcd-3bad66159288	Development Kickoff	Start of main development activities	2024-06-29	in_progress	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9
fbc32c08-3163-4fd3-b93b-24bfa18e5fde	c6e97940-2466-419e-8bcd-3bad66159288	System Integration	Integration of all system components	2024-10-27	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9
3a06e334-d4b5-4520-878b-b0068b5b38f2	c6e97940-2466-419e-8bcd-3bad66159288	Testing & Validation	Comprehensive testing including certification requirements	2024-12-26	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9
dea825e4-222e-4521-af65-f3017e7a117a	c6e97940-2466-419e-8bcd-3bad66159288	Production Delivery	Final delivery and production rollout	2025-03-01	planning	2025-09-21 06:07:35.260449+00	2025-09-21 06:07:35.260449+00	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9
1f9b4b10-7f5e-4667-a66f-755b112e4fa2	6bd3e6f3-15e6-4636-bd26-772f06141498	Milestone 1		2025-12-21	planning	2025-09-22 06:14:53.860666+00	2025-09-22 06:14:53.860666+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N
3e79a012-0328-4f57-afe1-ca71ec87d77b	6bd3e6f3-15e6-4636-bd26-772f06141498	Milestone 2		2025-12-21	planning	2025-09-22 06:14:55.547985+00	2025-09-22 06:14:55.547985+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N
a9d11e1a-e3aa-4522-b3ce-037e3ee1c9a4	482ef260-d258-45d1-9231-b36cd4e38e1a	Milestone 1		2025-12-22	planning	2025-09-23 04:48:09.026302+00	2025-09-23 04:48:09.026302+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N
ae6d839c-4d52-457c-8e53-0eac5cbcea34	482ef260-d258-45d1-9231-b36cd4e38e1a	ss		2025-12-22	planning	2025-09-23 04:48:10.785634+00	2025-09-23 04:48:10.785634+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N
0ea43a63-fbe8-491e-a5c3-cd5e57a1f544	6299037b-2bc3-4e30-9ed6-23b0efed7bda	Milestone 1		2025-12-22	planning	2025-09-23 04:59:56.662803+00	2025-09-23 04:59:56.662803+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N
c87d70ec-a185-40c9-a94a-b2015eecff2e	6299037b-2bc3-4e30-9ed6-23b0efed7bda	dd		2025-12-22	planning	2025-09-23 04:59:57.820975+00	2025-09-23 04:59:57.820975+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N
7415b1eb-8163-4773-be90-0f946039f6f2	95abd628-d6dc-4365-a06b-8f86f7a6b233	Milestone 1		2025-12-22	planning	2025-09-23 07:44:04.689892+00	2025-09-23 07:44:04.689892+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N
da364780-606b-48a1-aaff-f2847dbff144	95abd628-d6dc-4365-a06b-8f86f7a6b233	m2		2025-12-22	planning	2025-09-23 07:44:06.10994+00	2025-09-23 07:44:06.10994+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N
1398a931-fdf2-44bc-a55d-f52ffc02c924	95abd628-d6dc-4365-a06b-8f86f7a6b233	m2	\N	2025-09-24	in_progress	2025-09-23 07:48:24.418659+00	2025-09-23 07:48:24.418659+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N
f6dde51d-1d2c-45d6-9dec-543453c9de6d	91c40ffd-2121-4e87-90dd-d3082387d0bb	Milestone 22	sss	2026-12-25	completed	2025-09-25 05:43:33.837935+00	2025-09-25 05:43:33.837935+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N
\.


--
-- Data for Name: module_access_audit; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.module_access_audit (id, user_id, project_id, module, access_type, access_level, granted_by, "timestamp", metadata) FROM stdin;
\.


--
-- Data for Name: module_permissions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.module_permissions (id, project_id, user_id, module, access_level, granted_by, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: profiles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.profiles (id, email, full_name, created_at, updated_at, department_id) FROM stdin;
831a1496-7241-4b2f-af73-a98046a68f23	jean.dupont@airbus.com	Jean Dupont	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00	4143ee7d-489f-419a-a28b-54c9d1069142
30a8c6dc-f0a5-4550-98a7-248c5ba6132a	maria.garcia@airbus.com	Maria Garcia	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00	4143ee7d-489f-419a-a28b-54c9d1069142
9fa7e715-a5c7-413d-8ded-d90bc377ed78	hans.mueller@airbus.com	Hans Mueller	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00	4143ee7d-489f-419a-a28b-54c9d1069142
2315f0d1-d6ab-4adc-8139-df02baaf2a51	sarah.johnson@airbus.com	Sarah Johnson	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00	4143ee7d-489f-419a-a28b-54c9d1069142
fc1f66ac-e329-4e53-9dc3-acd8246d085b	pierre.martin@airbus.com	Pierre Martin	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00	4143ee7d-489f-419a-a28b-54c9d1069142
2e11a1d3-59bd-459b-9b40-3894af73d981	anna.kowalski@airbus.com	Anna Kowalski	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00	4143ee7d-489f-419a-a28b-54c9d1069142
568c7ca9-fcad-4d24-9754-bc9bb994c462	michael.brown@airbus.com	Michael Brown	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00	4143ee7d-489f-419a-a28b-54c9d1069142
db6b9855-b37c-47df-ad7d-cd82777866fa	lucia.rossi@airbus.com	Lucia Rossi	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00	4143ee7d-489f-419a-a28b-54c9d1069142
8a9937ff-9b8e-4417-9c9f-f85893d59ed7	erik.andersson@airbus.com	Erik Andersson	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00	4143ee7d-489f-419a-a28b-54c9d1069142
50c0c920-6f52-4090-9eff-f9c160f0f99e	carlos.lopez@airbus.com	Carlos Lopez	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00	4143ee7d-489f-419a-a28b-54c9d1069142
af4233eb-dc29-4067-872a-98be14d610fc	lisa.chen@airbus.com	Lisa Chen	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00	4143ee7d-489f-419a-a28b-54c9d1069142
bc988474-2ec3-46bd-ba36-db70c8c84293	david.wilson@airbus.com	David Wilson	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00	4143ee7d-489f-419a-a28b-54c9d1069142
6dc39f1e-2af3-4b78-8488-317d90f4f538	ms861000@gmail.com	Demo User	2025-09-21 06:12:08.258658+00	2025-09-21 06:12:08.258658+00	5025cd18-dad2-4d19-87ae-e3d06463338d
\.


--
-- Data for Name: project_budgets; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.project_budgets (id, project_id, currency, total_budget_allocated, total_budget_received, start_date, end_date, created_by, department_id, created_at, updated_at) FROM stdin;
d91bfa73-6311-419e-8aa7-2008958c845c	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	EUR	15000000.00	12000000.00	2024-01-15	2025-06-30	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1	2025-09-21 06:05:43.718395+00	2025-09-21 06:05:43.718395+00
8cbdefd1-2fa9-4fc9-b0ea-27bb88f2431a	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	EUR	8500000.00	7000000.00	2024-02-01	2025-03-15	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d	2025-09-21 06:05:43.718395+00	2025-09-21 06:05:43.718395+00
27975c77-aaa1-4862-8243-32306c35fca7	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	EUR	5200000.00	4000000.00	2024-04-01	2025-08-30	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c	2025-09-21 06:05:43.718395+00	2025-09-21 06:05:43.718395+00
315d08a2-6adf-4070-b233-9e350db12a0e	25ba5197-10fc-4ad6-9c50-453a171c9e58	EUR	25000000.00	20000000.00	2024-01-01	2025-12-31	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c	2025-09-21 06:05:43.718395+00	2025-09-21 06:05:43.718395+00
5e3cdb00-971e-4bb5-89fe-03df4d8afe52	df4a2bef-087b-49ad-9513-59d5714d1f34	EUR	12000000.00	9000000.00	2024-06-01	2026-05-15	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c	2025-09-21 06:05:43.718395+00	2025-09-21 06:05:43.718395+00
226bf909-9d9c-4b8d-8996-a7097b1e7d9b	c6e97940-2466-419e-8bcd-3bad66159288	EUR	18000000.00	15000000.00	2024-03-01	2025-09-30	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9	2025-09-21 06:05:43.718395+00	2025-09-21 06:05:43.718395+00
d126a06c-8311-4aeb-98e8-85b4938127f5	6299037b-2bc3-4e30-9ed6-23b0efed7bda	INR	0.00	0.00	\N	\N	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	2025-09-23 05:19:39.240901+00	2025-09-23 05:19:39.240901+00
eeb96267-1b89-4f26-bac0-f4a6a8a2ba42	95abd628-d6dc-4365-a06b-8f86f7a6b233	INR	0.00	0.00	\N	\N	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	2025-09-23 07:47:27.480232+00	2025-09-23 07:47:27.480232+00
03315cd9-6e2f-4e10-9c42-b179df28f5ec	91c40ffd-2121-4e87-90dd-d3082387d0bb	INR	0.00	0.00	\N	\N	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	2025-09-25 05:48:52.630737+00	2025-09-25 05:48:52.630737+00
\.


--
-- Data for Name: project_discussions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.project_discussions (id, project_id, meeting_title, meeting_date, summary_notes, attendees, created_by, created_at, updated_at) FROM stdin;
56f58623-7e2a-4726-9fd0-70acf64d305c	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	Sprint Planning - A350 XWB Avionics System 	2025-09-14	Sprint planning meeting to define scope and priorities for upcoming development cycle. Discussed technical challenges and resource allocation.	["Product Owner", "Tech Lead", "Scrum Master"]	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:09:22.694619+00	2025-09-21 06:09:22.694619+00
69166aa2-49af-4af4-a09d-161e320f530a	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	Sprint Planning - A380 Predictive Maintenan	2025-09-14	Sprint planning meeting to define scope and priorities for upcoming development cycle. Discussed technical challenges and resource allocation.	["Product Owner", "Tech Lead", "Scrum Master"]	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:09:22.694619+00	2025-09-21 06:09:22.694619+00
de83628f-3a9a-4b19-9aa0-711f3952e494	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Sprint Planning - H160 Enhanced Safety Syst	2025-09-14	Sprint planning meeting to define scope and priorities for upcoming development cycle. Discussed technical challenges and resource allocation.	["Product Owner", "Tech Lead", "Scrum Master"]	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:09:22.694619+00	2025-09-21 06:09:22.694619+00
3a3b1733-ff4e-416c-baa7-ab330753c5ce	25ba5197-10fc-4ad6-9c50-453a171c9e58	Sprint Planning - Military SATCOM Network M	2025-09-14	Sprint planning meeting to define scope and priorities for upcoming development cycle. Discussed technical challenges and resource allocation.	["Product Owner", "Tech Lead", "Scrum Master"]	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:09:22.694619+00	2025-09-21 06:09:22.694619+00
8bdc9564-0886-4c0a-b979-a43f338e0a5a	df4a2bef-087b-49ad-9513-59d5714d1f34	Sprint Planning - ESA Mars Sample Return Su	2025-09-14	Sprint planning meeting to define scope and priorities for upcoming development cycle. Discussed technical challenges and resource allocation.	["Product Owner", "Tech Lead", "Scrum Master"]	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:09:22.694619+00	2025-09-21 06:09:22.694619+00
628329d0-057d-4663-9b5b-21ff5211f2da	c6e97940-2466-419e-8bcd-3bad66159288	Sprint Planning - Hamburg Factory Digital T	2025-09-14	Sprint planning meeting to define scope and priorities for upcoming development cycle. Discussed technical challenges and resource allocation.	["Product Owner", "Tech Lead", "Scrum Master"]	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:09:22.694619+00	2025-09-21 06:09:22.694619+00
\.


--
-- Data for Name: project_members; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.project_members (id, project_id, user_id, role, joined_at, department_id) FROM stdin;
3fbe54ff-8901-456e-aaab-6454524201ff	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	lead	2025-09-21 06:05:15.796994+00	c21d35c1-d5ea-463c-9141-53d4e06abed1
f5ec8f66-b4fb-47c6-8497-cf95c5eca05d	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	9fa7e715-a5c7-413d-8ded-d90bc377ed78	lead	2025-09-21 06:05:15.796994+00	5025cd18-dad2-4d19-87ae-e3d06463338d
26a65d25-762b-4f65-9e40-eaa7d63d716b	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	2315f0d1-d6ab-4adc-8139-df02baaf2a51	lead	2025-09-21 06:05:15.796994+00	7e406794-ff1e-4ba1-8d76-28fa49df582c
b2c63d0b-c0fa-4821-a22b-7ae5ae61860c	25ba5197-10fc-4ad6-9c50-453a171c9e58	fc1f66ac-e329-4e53-9dc3-acd8246d085b	lead	2025-09-21 06:05:15.796994+00	74b8a101-fd14-431c-b2d3-6a42354a850c
ff10fa9c-d175-44ae-b92f-5457c0ec2636	df4a2bef-087b-49ad-9513-59d5714d1f34	2e11a1d3-59bd-459b-9b40-3894af73d981	lead	2025-09-21 06:05:15.796994+00	74b8a101-fd14-431c-b2d3-6a42354a850c
a5b1f8b2-ff11-4916-bd9e-9fc3aa9e5ef0	c6e97940-2466-419e-8bcd-3bad66159288	568c7ca9-fcad-4d24-9754-bc9bb994c462	lead	2025-09-21 06:05:15.796994+00	7a1ac6ec-05da-4eae-a466-f40c89a124b9
68c58fa5-58a3-46ce-a6ec-db1597e24bd0	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	831a1496-7241-4b2f-af73-a98046a68f23	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
b1f247e0-c721-4734-ad64-2b2b5d78c174	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	831a1496-7241-4b2f-af73-a98046a68f23	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
c44f6bab-b849-4d42-aefa-2af65e03078f	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
5c3b2124-b0ac-408e-bf2c-e68a8e8ce66a	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	9fa7e715-a5c7-413d-8ded-d90bc377ed78	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
ed71babd-682d-4685-8e05-b20e868d6a6a	25ba5197-10fc-4ad6-9c50-453a171c9e58	9fa7e715-a5c7-413d-8ded-d90bc377ed78	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
e1748c55-366e-4fa1-b722-5f2714c59df2	df4a2bef-087b-49ad-9513-59d5714d1f34	9fa7e715-a5c7-413d-8ded-d90bc377ed78	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
ce17bf83-fb4b-448b-808d-68ecf8492295	c6e97940-2466-419e-8bcd-3bad66159288	9fa7e715-a5c7-413d-8ded-d90bc377ed78	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
062b0fb8-a0b3-4e26-ba8c-1fd058b99ced	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	2315f0d1-d6ab-4adc-8139-df02baaf2a51	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
7f3a7f02-14fc-4964-808a-814d860febfb	c6e97940-2466-419e-8bcd-3bad66159288	fc1f66ac-e329-4e53-9dc3-acd8246d085b	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
e66dab0b-d6c3-469d-9bc1-e9bd5a2df0c8	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	2e11a1d3-59bd-459b-9b40-3894af73d981	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
10558cc9-d178-4ff2-a95c-bd91e573bf78	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	2e11a1d3-59bd-459b-9b40-3894af73d981	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
8aac887b-971f-4c15-a7d0-2c00e3134330	25ba5197-10fc-4ad6-9c50-453a171c9e58	2e11a1d3-59bd-459b-9b40-3894af73d981	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
301766bd-6071-49de-8c3d-d8328f4ae054	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	568c7ca9-fcad-4d24-9754-bc9bb994c462	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
410beef9-8732-4588-a471-0f7c2e453d96	25ba5197-10fc-4ad6-9c50-453a171c9e58	568c7ca9-fcad-4d24-9754-bc9bb994c462	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
7385e3c6-19be-42b6-b63a-f2cd9b3ad756	df4a2bef-087b-49ad-9513-59d5714d1f34	568c7ca9-fcad-4d24-9754-bc9bb994c462	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
53a970b8-29d2-4991-b8e5-c792a1a00f95	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	db6b9855-b37c-47df-ad7d-cd82777866fa	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
1a4b4820-c7bc-4b60-943a-8fdf701f0357	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	db6b9855-b37c-47df-ad7d-cd82777866fa	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
f209712a-82f6-4425-9ed4-77f9b1ffa5a2	25ba5197-10fc-4ad6-9c50-453a171c9e58	8a9937ff-9b8e-4417-9c9f-f85893d59ed7	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
9b38fd31-0f23-4af7-af1c-3b30d9b97cf4	df4a2bef-087b-49ad-9513-59d5714d1f34	8a9937ff-9b8e-4417-9c9f-f85893d59ed7	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
30b4731c-2493-48b4-9623-0861bba64896	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	50c0c920-6f52-4090-9eff-f9c160f0f99e	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
51ccba25-5d0a-4e57-b8cb-030e50f7734d	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	50c0c920-6f52-4090-9eff-f9c160f0f99e	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
029f18cd-dfa7-4a87-a419-3800c436f482	25ba5197-10fc-4ad6-9c50-453a171c9e58	50c0c920-6f52-4090-9eff-f9c160f0f99e	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
66bb6e75-219d-427f-a093-7f58d7a3179c	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	af4233eb-dc29-4067-872a-98be14d610fc	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
d75375d0-461b-4be4-a728-bd5227dd253f	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	af4233eb-dc29-4067-872a-98be14d610fc	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
08a40a07-53f3-4175-b731-7a9ee0ec9b83	25ba5197-10fc-4ad6-9c50-453a171c9e58	af4233eb-dc29-4067-872a-98be14d610fc	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
6eacd5a1-15c7-4fb5-a0a7-cf651d836845	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	bc988474-2ec3-46bd-ba36-db70c8c84293	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
18acbf9b-b16a-4a7d-8dd8-ad52024d0593	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	bc988474-2ec3-46bd-ba36-db70c8c84293	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
db61956b-0e10-4199-af30-a1b1d134e5e0	25ba5197-10fc-4ad6-9c50-453a171c9e58	bc988474-2ec3-46bd-ba36-db70c8c84293	member	2025-09-21 06:05:15.796994+00	20e21060-0918-4309-a9cf-f5c6709dd90c
f2071079-0b93-415a-b9c6-a75d37634f2f	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	6dc39f1e-2af3-4b78-8488-317d90f4f538	member	2025-09-21 06:12:17.167025+00	\N
606cde6c-cdae-4a5c-b6f9-c67b212484f5	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	6dc39f1e-2af3-4b78-8488-317d90f4f538	member	2025-09-21 06:12:17.167025+00	\N
41e9de16-ccac-4ac2-b2d4-08411d044036	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	6dc39f1e-2af3-4b78-8488-317d90f4f538	member	2025-09-21 06:12:17.167025+00	\N
bfc74a6f-f0f4-4849-a421-bc091b00d14d	6299037b-2bc3-4e30-9ed6-23b0efed7bda	88a87974-f258-4a16-91ef-d98ed1b805b6	lead	2025-09-23 04:59:56.332223+00	\N
35781477-fd52-4626-a62c-6840936de3df	95abd628-d6dc-4365-a06b-8f86f7a6b233	6dc39f1e-2af3-4b78-8488-317d90f4f538	lead	2025-09-23 07:44:04.40466+00	\N
851e56c1-8b35-48e1-b9fb-b5b74b85c543	91c40ffd-2121-4e87-90dd-d3082387d0bb	3fedd1a9-9e84-4b7e-a484-9bd625bafb42	lead	2025-09-25 05:43:33.563327+00	\N
\.


--
-- Data for Name: projects; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.projects (id, name, description, status, priority, start_date, end_date, created_by, created_at, updated_at, department_id) FROM stdin;
c5a12a04-b019-48d2-98dd-5e0c7abe46d2	A350 XWB Avionics System Upgrade	Major upgrade to the A350 avionics systems including new flight management computer, enhanced autopilot capabilities, and updated cockpit displays. This project involves certification requirements and extensive testing protocols.	active	critical	2024-01-15	2025-06-30	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:05:01.708657+00	2025-09-21 06:05:01.708657+00	c21d35c1-d5ea-463c-9141-53d4e06abed1
d2a6c265-e546-4cbf-a3c1-d41641eae9ee	A380 Predictive Maintenance System	Development of AI-powered predictive maintenance system for A380 fleet to reduce downtime and optimize maintenance schedules. Includes IoT sensor integration and machine learning algorithms.	active	high	2024-02-01	2025-03-15	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:05:01.708657+00	2025-09-21 06:05:01.708657+00	5025cd18-dad2-4d19-87ae-e3d06463338d
fa7d1d5e-9bda-4647-8e67-6d6be57fd558	H160 Enhanced Safety Systems	Implementation of advanced safety systems for the H160 helicopter including terrain awareness warning system, traffic collision avoidance, and enhanced weather radar capabilities.	planning	high	2024-04-01	2025-08-30	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:05:01.708657+00	2025-09-21 06:05:01.708657+00	7e406794-ff1e-4ba1-8d76-28fa49df582c
25ba5197-10fc-4ad6-9c50-453a171c9e58	Military SATCOM Network Modernization	Modernization of military satellite communication systems for European defense forces. Includes encryption upgrades, bandwidth optimization, and resilience improvements.	active	critical	2024-01-01	2025-12-31	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:05:01.708657+00	2025-09-21 06:05:01.708657+00	74b8a101-fd14-431c-b2d3-6a42354a850c
df4a2bef-087b-49ad-9513-59d5714d1f34	ESA Mars Sample Return Support Systems	Development of critical support systems for the European Space Agency Mars Sample Return mission, including ground control software and mission planning tools.	planning	critical	2024-06-01	2026-05-15	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:05:01.708657+00	2025-09-21 06:05:01.708657+00	74b8a101-fd14-431c-b2d3-6a42354a850c
c6e97940-2466-419e-8bcd-3bad66159288	Hamburg Factory Digital Transformation	Complete digital transformation of the Hamburg manufacturing facility including Industry 4.0 implementation, IoT integration, automated quality control, and digital twin technology.	active	high	2024-03-01	2025-09-30	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:05:01.708657+00	2025-09-21 06:05:01.708657+00	7a1ac6ec-05da-4eae-a466-f40c89a124b9
6bd3e6f3-15e6-4636-bd26-772f06141498	Example project	refer my portfolio	planning	medium	2025-09-22	2025-12-21	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-22 06:14:53.559261+00	2025-09-22 06:14:53.559261+00	3af3b0f4-adca-4f11-826c-20ed36b31d46
482ef260-d258-45d1-9231-b36cd4e38e1a	proj1	sss	planning	medium	2025-09-23	2025-12-22	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-23 04:48:08.719666+00	2025-09-23 04:48:08.719666+00	3af3b0f4-adca-4f11-826c-20ed36b31d46
8a78bbd8-f9c8-4609-8782-843eea47a818	test project-1	ss	planning	medium	2025-09-23	2025-12-22	88a87974-f258-4a16-91ef-d98ed1b805b6	2025-09-23 04:53:46.046047+00	2025-09-23 04:53:46.046047+00	3af3b0f4-adca-4f11-826c-20ed36b31d46
48c7d261-50c7-4fae-90c6-dcfaff9c8b6c	test project-1	ss	planning	medium	2025-09-23	2025-12-22	88a87974-f258-4a16-91ef-d98ed1b805b6	2025-09-23 04:56:51.284922+00	2025-09-23 04:56:51.284922+00	3af3b0f4-adca-4f11-826c-20ed36b31d46
f23a6df4-e082-447e-9253-684d92c338bf	test project-1	ss	planning	medium	2025-09-23	2025-12-22	88a87974-f258-4a16-91ef-d98ed1b805b6	2025-09-23 04:56:55.86009+00	2025-09-23 04:56:55.86009+00	3af3b0f4-adca-4f11-826c-20ed36b31d46
2f908e0c-f847-441d-833a-ba07401acb60	dd	dd	planning	medium	2025-09-23	2025-12-22	88a87974-f258-4a16-91ef-d98ed1b805b6	2025-09-23 04:57:17.207726+00	2025-09-23 04:57:17.207726+00	3af3b0f4-adca-4f11-826c-20ed36b31d46
6299037b-2bc3-4e30-9ed6-23b0efed7bda	ss	ss	planning	medium	2025-09-23	2025-12-22	88a87974-f258-4a16-91ef-d98ed1b805b6	2025-09-23 04:59:56.255653+00	2025-09-23 04:59:56.255653+00	3af3b0f4-adca-4f11-826c-20ed36b31d46
95abd628-d6dc-4365-a06b-8f86f7a6b233	test	33	planning	medium	2025-09-23	2025-12-22	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-23 07:44:04.284333+00	2025-09-23 07:44:04.284333+00	3af3b0f4-adca-4f11-826c-20ed36b31d46
91c40ffd-2121-4e87-90dd-d3082387d0bb	Rud Project	Some objective	planning	medium	2025-09-25	2026-12-24	3fedd1a9-9e84-4b7e-a484-9bd625bafb42	2025-09-25 05:43:33.47321+00	2025-09-25 05:43:33.47321+00	3af3b0f4-adca-4f11-826c-20ed36b31d46
\.


--
-- Data for Name: restoration_logs; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.restoration_logs (id, job_id, level, message, "timestamp") FROM stdin;
\.


--
-- Data for Name: retrospective_action_items; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.retrospective_action_items (id, retrospective_id, from_card_id, what_task, when_sprint, who_responsible, how_approach, backlog_ref_id, backlog_status, created_by, created_at, updated_at, converted_to_task, task_id, backlog_task_id) FROM stdin;
10b0e448-84ce-4ac3-b382-07ba2c798afb	dadf455b-0106-48cc-88ab-c8c727b5de77	d5e4aa7e-f352-4cfe-ad56-ed0208d1655b	retro ss	next sprint			\N	Open	00000000-0000-0000-0000-000000000000	2025-09-23 05:50:30.873887+00	2025-09-23 05:50:31.422+00	f	\N	\N
\.


--
-- Data for Name: retrospective_card_votes; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.retrospective_card_votes (id, card_id, user_id, created_at, metadata) FROM stdin;
\.


--
-- Data for Name: retrospective_cards; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.retrospective_cards (id, column_id, text, votes, card_order, created_by, created_at, updated_at) FROM stdin;
82914f9f-3559-48b1-b2b8-2eb76d283b32	b87e2ed0-5984-4f9a-93cb-44edd67fba5d	yu	0	0	00000000-0000-0000-0000-000000000000	2025-09-23 05:01:27.357721+00	2025-09-23 05:01:27.357721+00
d5e4aa7e-f352-4cfe-ad56-ed0208d1655b	f9b2a6e7-c33f-47b6-9aaa-b1ee3194624a	retro ss	0	0	00000000-0000-0000-0000-000000000000	2025-09-23 05:19:24.277281+00	2025-09-23 05:19:24.277281+00
\.


--
-- Data for Name: retrospective_columns; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.retrospective_columns (id, retrospective_id, title, subtitle, column_order, created_at, updated_at) FROM stdin;
b87e2ed0-5984-4f9a-93cb-44edd67fba5d	c0577077-2c09-4ed4-9f18-607f560b8dfd	Keep	What should we continue doing?	0	2025-09-22 08:29:20.159221+00	2025-09-22 08:29:20.159221+00
2e25aa63-310b-4df2-ba5a-7304df9fea4e	c0577077-2c09-4ed4-9f18-607f560b8dfd	Improve	What could be improved?	1	2025-09-22 08:29:20.159221+00	2025-09-22 08:29:20.159221+00
63b2fdcf-370f-4bea-ad1a-255651f97043	c0577077-2c09-4ed4-9f18-607f560b8dfd	Start	What should we try next?	2	2025-09-22 08:29:20.159221+00	2025-09-22 08:29:20.159221+00
97fb7b5c-f678-4ce8-98ec-1f41a0e37717	c0577077-2c09-4ed4-9f18-607f560b8dfd	Stop	What should we avoid?	3	2025-09-22 08:29:20.159221+00	2025-09-22 08:29:20.159221+00
f9b2a6e7-c33f-47b6-9aaa-b1ee3194624a	dadf455b-0106-48cc-88ab-c8c727b5de77	Liked	What did we like?	0	2025-09-23 05:19:15.832161+00	2025-09-23 05:19:15.832161+00
4f8aeb48-9b2f-4895-b9aa-e914647f69a4	dadf455b-0106-48cc-88ab-c8c727b5de77	Learned	What did we learn?	1	2025-09-23 05:19:15.832161+00	2025-09-23 05:19:15.832161+00
cc2c226c-3fef-411c-8b26-e62f0aa89c34	dadf455b-0106-48cc-88ab-c8c727b5de77	Lacked	What was missing or lacking?	2	2025-09-23 05:19:15.832161+00	2025-09-23 05:19:15.832161+00
3077312b-a363-4829-be30-74e8b5f0c8b1	dadf455b-0106-48cc-88ab-c8c727b5de77	Longed For	What did we long for?	3	2025-09-23 05:19:15.832161+00	2025-09-23 05:19:15.832161+00
\.


--
-- Data for Name: retrospectives; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.retrospectives (id, iteration_id, framework, project_id, created_by, created_at, updated_at, department_id, status) FROM stdin;
c0577077-2c09-4ed4-9f18-607f560b8dfd	popo	kiss	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	00000000-0000-0000-0000-000000000000	2025-09-22 08:29:20.083982+00	2025-09-22 08:29:20.083982+00	\N	active
dadf455b-0106-48cc-88ab-c8c727b5de77	ss	4ls	6299037b-2bc3-4e30-9ed6-23b0efed7bda	00000000-0000-0000-0000-000000000000	2025-09-23 05:19:15.759207+00	2025-09-23 05:19:15.759207+00	\N	active
\.


--
-- Data for Name: risk_register; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.risk_register (id, project_id, created_by, department_id, risk_code, title, description, category, cause, consequence, likelihood, impact, owner, response_strategy, mitigation_plan, contingency_plan, status, identified_date, last_updated, next_review_date, residual_likelihood, residual_impact, notes, created_at, updated_at) FROM stdin;
b9626c74-a79b-4558-bb56-2e5576268462	25ba5197-10fc-4ad6-9c50-453a171c9e58	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c	RISK-001	Resource Availability Risk - Military SATCOM Netw	Key technical resources may not be available	Resource	Limited skilled personnel	Project delays and quality issues	4	3	Pierre Martin	Mitigate	{"Cross-train team members and identify backup resources"}	\N	open	2024-01-11	\N	\N	\N	\N	\N	2025-09-21 06:08:52.060727+00	2025-09-21 06:08:52.060727+00
645d780d-34d9-44b9-af98-43473cc75dca	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1	RISK-002	Regulatory Approval Delays - A350 XWB Avionics Sy	Certification delays from regulatory bodies	Regulatory	Complex certification requirements	Extended project timeline	2	5	Anna Kowalski	Accept	{"Early engagement with certification authorities"}	\N	open	2024-01-25	\N	\N	\N	\N	\N	2025-09-21 06:08:52.060727+00	2025-09-21 06:08:52.060727+00
e602cd0a-8da9-4f6c-832b-4e2e96972a1e	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1	RISK-003	Technical Complexity Risk - A350 XWB Avionics Sy	High technical complexity may lead to delays	Technical	Complex system requirements	Project delays and cost overruns	3	4	Lucia Rossi	Mitigate	{"Conduct detailed technical feasibility study"}	\N	open	2024-01-25	\N	\N	\N	\N	\N	2025-09-21 06:08:52.060727+00	2025-09-21 06:08:52.060727+00
e227dbfd-035a-4734-a3e5-d473e923e3a0	c6e97940-2466-419e-8bcd-3bad66159288	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9	RISK-004	Technical Complexity Risk - Hamburg Factory Digi	High technical complexity may lead to delays	Technical	Complex system requirements	Project delays and cost overruns	3	4	Michael Brown	Mitigate	{"Conduct detailed technical feasibility study"}	\N	open	2024-03-11	\N	\N	\N	\N	\N	2025-09-21 06:08:52.060727+00	2025-09-21 06:08:52.060727+00
0f053dd7-e9a2-425e-9e45-4b60740a2960	df4a2bef-087b-49ad-9513-59d5714d1f34	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c	RISK-005	Regulatory Approval Delays - ESA Mars Sample Retu	Certification delays from regulatory bodies	Regulatory	Complex certification requirements	Extended project timeline	2	5	Erik Andersson	Accept	{"Early engagement with certification authorities"}	\N	open	2024-06-11	\N	\N	\N	\N	\N	2025-09-21 06:08:52.060727+00	2025-09-21 06:08:52.060727+00
104bb391-5a6d-4f52-9f11-47aa9d3d9a5c	df4a2bef-087b-49ad-9513-59d5714d1f34	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c	RISK-006	Resource Availability Risk - ESA Mars Sample Retu	Key technical resources may not be available	Resource	Limited skilled personnel	Project delays and quality issues	4	3	Erik Andersson	Mitigate	{"Cross-train team members and identify backup resources"}	\N	open	2024-06-11	\N	\N	\N	\N	\N	2025-09-21 06:08:52.060727+00	2025-09-21 06:08:52.060727+00
11b1e766-aa4a-4813-aae9-a7b8536141e4	df4a2bef-087b-49ad-9513-59d5714d1f34	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c	RISK-007	Technical Complexity Risk - ESA Mars Sample Retu	High technical complexity may lead to delays	Technical	Complex system requirements	Project delays and cost overruns	3	4	Erik Andersson	Mitigate	{"Conduct detailed technical feasibility study"}	\N	open	2024-06-11	\N	\N	\N	\N	\N	2025-09-21 06:08:52.060727+00	2025-09-21 06:08:52.060727+00
8e9d1de9-8905-416e-8757-00c3ccca0871	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c	RISK-008	Regulatory Approval Delays - H160 Enhanced Safety	Certification delays from regulatory bodies	Regulatory	Complex certification requirements	Extended project timeline	2	5	Lucia Rossi	Accept	{"Early engagement with certification authorities"}	\N	open	2024-04-11	\N	\N	\N	\N	\N	2025-09-21 06:08:52.060727+00	2025-09-21 06:08:52.060727+00
b1cde237-4814-4e38-b14b-e396612667e3	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c	RISK-009	Resource Availability Risk - H160 Enhanced Safety	Key technical resources may not be available	Resource	Limited skilled personnel	Project delays and quality issues	4	3	David Wilson	Mitigate	{"Cross-train team members and identify backup resources"}	\N	open	2024-04-11	\N	\N	\N	\N	\N	2025-09-21 06:08:52.060727+00	2025-09-21 06:08:52.060727+00
9bd5d4d3-2dbe-438f-b129-5da76263ba85	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c	RISK-010	Technical Complexity Risk - H160 Enhanced Safety	High technical complexity may lead to delays	Technical	Complex system requirements	Project delays and cost overruns	3	4	Lucia Rossi	Mitigate	{"Conduct detailed technical feasibility study"}	\N	open	2024-04-11	\N	\N	\N	\N	\N	2025-09-21 06:08:52.060727+00	2025-09-21 06:08:52.060727+00
\.


--
-- Data for Name: stakeholders; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.stakeholders (id, project_id, name, email, department, raci, influence_level, notes, created_at, updated_at, created_by) FROM stdin;
3d81d6c0-f4b8-4686-91b5-1c81d334f0b6	25ba5197-10fc-4ad6-9c50-453a171c9e58	Hans Mueller	hans.mueller@airbus.com	Quality Assurance	Accountable	High	Key stakeholder for Military SATCOM Network Modernization project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b
8f923f9f-6ba5-490d-b649-3ca76f52954d	25ba5197-10fc-4ad6-9c50-453a171c9e58	Erik Andersson	erik.andersson@airbus.com	Quality Assurance	Consulted	Medium	Key stakeholder for Military SATCOM Network Modernization project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b
59f1d946-955c-430d-9fcf-73fa43760bd9	25ba5197-10fc-4ad6-9c50-453a171c9e58	Michael Brown	michael.brown@airbus.com	Quality Assurance	Informed	Medium	Key stakeholder for Military SATCOM Network Modernization project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b
6bad5310-17b9-4d97-be50-8485bb88b7eb	25ba5197-10fc-4ad6-9c50-453a171c9e58	Anna Kowalski	anna.kowalski@airbus.com	Quality Assurance	Responsible	Low	Key stakeholder for Military SATCOM Network Modernization project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b
6eff10c8-a62e-4c33-8ce6-caabac4dd008	25ba5197-10fc-4ad6-9c50-453a171c9e58	David Wilson	david.wilson@airbus.com	Quality Assurance	Accountable	Low	Key stakeholder for Military SATCOM Network Modernization project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b
f44b9e76-cab3-4bb5-bb86-ed4eba0bd327	25ba5197-10fc-4ad6-9c50-453a171c9e58	Lisa Chen	lisa.chen@airbus.com	Quality Assurance	Consulted	Low	Key stakeholder for Military SATCOM Network Modernization project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b
e3f67f97-9d8a-47b4-ab9b-f766572bc5bd	25ba5197-10fc-4ad6-9c50-453a171c9e58	Pierre Martin	pierre.martin@airbus.com	Quality Assurance	Informed	Low	Key stakeholder for Military SATCOM Network Modernization project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b
4bf4b017-0213-4382-a863-93e551484fea	25ba5197-10fc-4ad6-9c50-453a171c9e58	Carlos Lopez	carlos.lopez@airbus.com	Quality Assurance	Responsible	Low	Key stakeholder for Military SATCOM Network Modernization project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b
06759708-65e1-423a-b9b2-586c4c93bfbd	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	Lucia Rossi	lucia.rossi@airbus.com	Quality Assurance	Accountable	High	Key stakeholder for A350 XWB Avionics System Upgrade project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a
9ac2d735-3ee8-4591-a74d-ba10fb7c3288	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	Maria Garcia	maria.garcia@airbus.com	Quality Assurance	Consulted	Medium	Key stakeholder for A350 XWB Avionics System Upgrade project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a
c5d2167d-6bfd-4a36-af6b-461603a5702e	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	Jean Dupont	jean.dupont@airbus.com	Quality Assurance	Informed	Medium	Key stakeholder for A350 XWB Avionics System Upgrade project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a
5f937657-9244-46b0-9339-2889899cf548	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	Anna Kowalski	anna.kowalski@airbus.com	Quality Assurance	Responsible	Medium	Key stakeholder for A350 XWB Avionics System Upgrade project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a
f2b38efc-d128-4916-a8f9-0ed785a8c982	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	Hans Mueller	hans.mueller@airbus.com	Quality Assurance	Accountable	Low	Key stakeholder for A350 XWB Avionics System Upgrade project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a
44d6534f-08b4-41de-95c5-5a04760b01df	c6e97940-2466-419e-8bcd-3bad66159288	Michael Brown	michael.brown@airbus.com	Quality Assurance	Accountable	High	Key stakeholder for Hamburg Factory Digital Transformation project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	568c7ca9-fcad-4d24-9754-bc9bb994c462
e19d228f-36e5-4ee0-a497-bfea703fd376	c6e97940-2466-419e-8bcd-3bad66159288	Pierre Martin	pierre.martin@airbus.com	Quality Assurance	Consulted	Low	Key stakeholder for Hamburg Factory Digital Transformation project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	568c7ca9-fcad-4d24-9754-bc9bb994c462
2451de4f-4732-4ad0-986c-5c5fc06ac8c7	c6e97940-2466-419e-8bcd-3bad66159288	Hans Mueller	hans.mueller@airbus.com	Quality Assurance	Informed	Low	Key stakeholder for Hamburg Factory Digital Transformation project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	568c7ca9-fcad-4d24-9754-bc9bb994c462
9da21628-c5b1-42e8-ac2f-ba015a0e8e85	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	Carlos Lopez	carlos.lopez@airbus.com	Quality Assurance	Accountable	High	Key stakeholder for A380 Predictive Maintenance System project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78
c822cf2b-6891-4548-9d33-22c1e966eb44	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	Sarah Johnson	sarah.johnson@airbus.com	Quality Assurance	Consulted	Medium	Key stakeholder for A380 Predictive Maintenance System project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78
ad752c7c-16d6-4bab-ac91-802632d779da	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	Jean Dupont	jean.dupont@airbus.com	Quality Assurance	Informed	Low	Key stakeholder for A380 Predictive Maintenance System project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78
b7a2b154-c638-4f4c-82c8-d3c17075287b	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	Michael Brown	michael.brown@airbus.com	Quality Assurance	Responsible	Low	Key stakeholder for A380 Predictive Maintenance System project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78
dda03693-d9f7-4135-b9fd-63f656a050e1	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	David Wilson	david.wilson@airbus.com	Quality Assurance	Accountable	Low	Key stakeholder for A380 Predictive Maintenance System project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78
d01f728c-ac13-45d8-b59c-662bf6447870	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	Lisa Chen	lisa.chen@airbus.com	Quality Assurance	Consulted	Low	Key stakeholder for A380 Predictive Maintenance System project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78
86adedf3-3dae-41bb-91cc-71df200cb1b1	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	Hans Mueller	hans.mueller@airbus.com	Quality Assurance	Informed	Low	Key stakeholder for A380 Predictive Maintenance System project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78
3a8fef38-f7bc-4af7-b9a8-0351ffa0dc75	df4a2bef-087b-49ad-9513-59d5714d1f34	Michael Brown	michael.brown@airbus.com	Quality Assurance	Accountable	High	Key stakeholder for ESA Mars Sample Return Support Systems project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	2e11a1d3-59bd-459b-9b40-3894af73d981
b141db5e-146d-4f70-b43b-d7189763f2b8	df4a2bef-087b-49ad-9513-59d5714d1f34	Anna Kowalski	anna.kowalski@airbus.com	Quality Assurance	Consulted	Medium	Key stakeholder for ESA Mars Sample Return Support Systems project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	2e11a1d3-59bd-459b-9b40-3894af73d981
671d7a28-fde6-446d-8c4d-b6656952ae60	df4a2bef-087b-49ad-9513-59d5714d1f34	Erik Andersson	erik.andersson@airbus.com	Quality Assurance	Informed	Medium	Key stakeholder for ESA Mars Sample Return Support Systems project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	2e11a1d3-59bd-459b-9b40-3894af73d981
edf60860-3af5-4411-9fbe-856940bd2a10	df4a2bef-087b-49ad-9513-59d5714d1f34	Hans Mueller	hans.mueller@airbus.com	Quality Assurance	Responsible	Low	Key stakeholder for ESA Mars Sample Return Support Systems project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	2e11a1d3-59bd-459b-9b40-3894af73d981
4a6763e0-65b0-4a0c-84cc-9a7b20155609	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Carlos Lopez	carlos.lopez@airbus.com	Quality Assurance	Accountable	High	Key stakeholder for H160 Enhanced Safety Systems project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51
cf52fd71-c1b4-4bbe-93d8-9d4860eeaa86	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Maria Garcia	maria.garcia@airbus.com	Quality Assurance	Consulted	High	Key stakeholder for H160 Enhanced Safety Systems project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51
6be24264-097c-48ae-916e-2e259955abf5	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Lisa Chen	lisa.chen@airbus.com	Quality Assurance	Informed	High	Key stakeholder for H160 Enhanced Safety Systems project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51
45d15e4b-7fdd-4456-bfdf-90dc3e9d1d0f	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Lucia Rossi	lucia.rossi@airbus.com	Quality Assurance	Responsible	Medium	Key stakeholder for H160 Enhanced Safety Systems project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51
047d806e-0383-4fb9-be97-f8770856bcee	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Sarah Johnson	sarah.johnson@airbus.com	Quality Assurance	Accountable	Low	Key stakeholder for H160 Enhanced Safety Systems project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51
7aa038c7-a95e-42ce-961f-8409f31bbf6a	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	David Wilson	david.wilson@airbus.com	Quality Assurance	Consulted	Low	Key stakeholder for H160 Enhanced Safety Systems project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51
c7999a37-4f5d-4382-8fd7-ea2995967ea6	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Anna Kowalski	anna.kowalski@airbus.com	Quality Assurance	Informed	Low	Key stakeholder for H160 Enhanced Safety Systems project activities	2025-09-21 06:08:11.137538+00	2025-09-21 06:08:11.137538+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51
6dc39f1e-2af3-4b78-8488-317d90f4f538	6299037b-2bc3-4e30-9ed6-23b0efed7bda	Admin User	ms861000@gmail.com	Management	Responsible	High	System Administrator	2025-09-23 06:11:28.405153+00	2025-09-23 06:11:28.405153+00	6dc39f1e-2af3-4b78-8488-317d90f4f538
5f52a6ef-ee23-4e56-af5f-451f99caf5c3	91c40ffd-2121-4e87-90dd-d3082387d0bb	Stackholder1	\N	AA	Accountable	High	\N	2025-09-25 05:45:08.675179+00	2025-09-25 05:45:08.675179+00	6dc39f1e-2af3-4b78-8488-317d90f4f538
\.


--
-- Data for Name: task_backlog; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.task_backlog (id, title, description, project_id, created_by, created_at, updated_at, priority, status, owner_id, target_date, source_type, source_id, department_id, jira_synced, jira_issue_key, jira_issue_id, jira_sync_enabled, jira_last_sync) FROM stdin;
9406e4de-6343-4bc5-ac2b-6098b400e5bc	Performance Monitoring System - A350 XWB Avionics System 	Real-time performance monitoring and alerting system	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	medium	backlog	f2b38efc-d128-4916-a8f9-0ed785a8c982	2025-05-01	manual	\N	c21d35c1-d5ea-463c-9141-53d4e06abed1	f	\N	\N	f	\N
53137c7c-360f-4454-8d17-d5ace9d357d0	Security Audit Implementation - A350 XWB Avionics System 	Complete security audit and vulnerability assessment	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	critical	backlog	c5d2167d-6bfd-4a36-af6b-461603a5702e	2025-05-01	manual	\N	c21d35c1-d5ea-463c-9141-53d4e06abed1	f	\N	\N	f	\N
c14cf557-2081-4c41-b220-657182c4b5a0	Data Migration Tools - A350 XWB Avionics System 	Tools for migrating legacy data to new system	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	medium	backlog	5f937657-9244-46b0-9339-2889899cf548	2025-05-01	manual	\N	c21d35c1-d5ea-463c-9141-53d4e06abed1	f	\N	\N	f	\N
c204e822-0634-4192-8532-05804b20ceaf	Performance Monitoring System - A380 Predictive Maintenan	Real-time performance monitoring and alerting system	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	medium	backlog	d01f728c-ac13-45d8-b59c-662bf6447870	2025-01-14	manual	\N	5025cd18-dad2-4d19-87ae-e3d06463338d	f	\N	\N	f	\N
f8bbc26d-bf98-4f4e-9cad-3ac9909a3c9c	User Interface Enhancement - A380 Predictive Maintenan	Improve user interface based on stakeholder feedback	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	low	backlog	9da21628-c5b1-42e8-ac2f-ba015a0e8e85	2025-01-14	manual	\N	5025cd18-dad2-4d19-87ae-e3d06463338d	f	\N	\N	f	\N
1237acd3-15d5-4eb1-85df-1f764157b029	Data Migration Tools - A380 Predictive Maintenan	Tools for migrating legacy data to new system	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	medium	backlog	b7a2b154-c638-4f4c-82c8-d3c17075287b	2025-01-14	manual	\N	5025cd18-dad2-4d19-87ae-e3d06463338d	f	\N	\N	f	\N
c30f8442-045d-4312-b3ab-44b114a6edf6	Compliance Documentation - A380 Predictive Maintenan	Documentation for regulatory compliance requirements	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	medium	backlog	b7a2b154-c638-4f4c-82c8-d3c17075287b	2025-01-14	manual	\N	5025cd18-dad2-4d19-87ae-e3d06463338d	f	\N	\N	f	\N
4f1e26c6-2fe7-4a26-a823-291e8f1e36f1	Performance Monitoring System - H160 Enhanced Safety Syst	Real-time performance monitoring and alerting system	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	medium	backlog	cf52fd71-c1b4-4bbe-93d8-9d4860eeaa86	2025-07-01	manual	\N	7e406794-ff1e-4ba1-8d76-28fa49df582c	f	\N	\N	f	\N
1fcaa88f-6899-4ead-b212-5d42fe99648f	User Interface Enhancement - H160 Enhanced Safety Syst	Improve user interface based on stakeholder feedback	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	low	backlog	cf52fd71-c1b4-4bbe-93d8-9d4860eeaa86	2025-07-01	manual	\N	7e406794-ff1e-4ba1-8d76-28fa49df582c	f	\N	\N	f	\N
39c428ea-21da-4ef2-b112-d99a60da2bd6	Compliance Documentation - H160 Enhanced Safety Syst	Documentation for regulatory compliance requirements	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	medium	backlog	7aa038c7-a95e-42ce-961f-8409f31bbf6a	2025-07-01	manual	\N	7e406794-ff1e-4ba1-8d76-28fa49df582c	f	\N	\N	f	\N
78d2dace-0468-465b-a85d-8d48cdbfc12c	Automated Testing Framework - Military SATCOM Network M	Implement comprehensive automated testing for all critical components	25ba5197-10fc-4ad6-9c50-453a171c9e58	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	high	backlog	59f1d946-955c-430d-9fcf-73fa43760bd9	2025-11-01	manual	\N	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N
1cbfe22f-6e12-402a-b640-d014ce04dc7f	Security Audit Implementation - Military SATCOM Network M	Complete security audit and vulnerability assessment	25ba5197-10fc-4ad6-9c50-453a171c9e58	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	critical	backlog	e3f67f97-9d8a-47b4-ab9b-f766572bc5bd	2025-11-01	manual	\N	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N
6b61b56b-5f5a-47b5-a405-3db2c6f5cb68	Compliance Documentation - Military SATCOM Network M	Documentation for regulatory compliance requirements	25ba5197-10fc-4ad6-9c50-453a171c9e58	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	medium	backlog	f44b9e76-cab3-4bb5-bb86-ed4eba0bd327	2025-11-01	manual	\N	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N
415b093e-b6c5-4c76-be2f-a1c96bda4649	Automated Testing Framework - ESA Mars Sample Return Su	Implement comprehensive automated testing for all critical components	df4a2bef-087b-49ad-9513-59d5714d1f34	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	high	backlog	b141db5e-146d-4f70-b43b-d7189763f2b8	2026-03-16	manual	\N	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N
da3d966e-2dac-40b7-b52c-c1c5d9f17868	Security Audit Implementation - ESA Mars Sample Return Su	Complete security audit and vulnerability assessment	df4a2bef-087b-49ad-9513-59d5714d1f34	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	critical	backlog	3a8fef38-f7bc-4af7-b9a8-0351ffa0dc75	2026-03-16	manual	\N	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N
e0c169ca-4836-4662-a571-555fad9cf7bf	User Interface Enhancement - ESA Mars Sample Return Su	Improve user interface based on stakeholder feedback	df4a2bef-087b-49ad-9513-59d5714d1f34	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	low	backlog	3a8fef38-f7bc-4af7-b9a8-0351ffa0dc75	2026-03-16	manual	\N	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N
7a8dca35-02a5-4c94-8483-aebee5320ea7	Integration API Development - ESA Mars Sample Return Su	APIs for third-party system integration	df4a2bef-087b-49ad-9513-59d5714d1f34	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	high	backlog	edf60860-3af5-4411-9fbe-856940bd2a10	2026-03-16	manual	\N	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N
103df242-ddb8-413a-9b97-1dee2308cba0	Automated Testing Framework - Hamburg Factory Digital T	Implement comprehensive automated testing for all critical components	c6e97940-2466-419e-8bcd-3bad66159288	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:08:28.240056+00	2025-09-21 06:08:28.240056+00	high	backlog	2451de4f-4732-4ad0-986c-5c5fc06ac8c7	2025-08-01	manual	\N	7a1ac6ec-05da-4eae-a466-f40c89a124b9	f	\N	\N	f	\N
66999e37-3057-4f1a-873c-43d59eb654df	blog 1	\N	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-22 08:02:08.680247+00	2025-09-22 08:02:08.680247+00	medium	backlog	\N	\N	manual	\N	\N	f	\N	\N	f	\N
72e45207-9a34-4415-afca-b58111aa1468	Test Backlog Item - Fixed Owner and Target Date	Testing the fix for owner and target date display	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-22 08:25:11.330094+00	2025-09-22 08:25:11.330094+00	high	backlog	f2b38efc-d128-4916-a8f9-0ed785a8c982	2025-12-31	manual	\N	\N	f	\N	\N	f	\N
32ec70ff-9cbe-4b34-985b-a409cf974ce9	blog 111	ssssss	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-22 08:17:35.016427+00	2025-09-22 08:17:35.016427+00	high	backlog	c5d2167d-6bfd-4a36-af6b-461603a5702e	2025-09-24	manual	\N	\N	f	\N	\N	f	\N
b22badde-71a6-438c-bef8-b20c25dffe3e	popo	pop	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-22 08:27:03.576034+00	2025-09-22 08:27:03.576034+00	low	done	06759708-65e1-423a-b9b2-586c4c93bfbd	2025-09-25	manual	\N	\N	f	\N	\N	f	\N
f942bd7c-d7c5-43c9-ad17-5553f60f2e86	retro ss	Created from retrospective action item.\n\nOriginal card: "retro ss"\nWhen: next sprint\nWho: 	6299037b-2bc3-4e30-9ed6-23b0efed7bda	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-23 05:50:31.174099+00	2025-09-23 05:50:31.174099+00	medium	done	\N	\N	manual	\N	\N	f	\N	\N	f	\N
\.


--
-- Data for Name: task_status_history; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.task_status_history (id, task_id, old_status, new_status, changed_by, changed_at, notes, created_at) FROM stdin;
\.


--
-- Data for Name: tasks; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.tasks (id, project_id, milestone_id, title, description, status, priority, owner_id, due_date, created_at, updated_at, created_by, department_id, jira_synced, jira_issue_key, jira_issue_id, jira_sync_enabled, jira_last_sync, "position") FROM stdin;
001d289a-3972-4c4b-9381-ea356c712a4b	6299037b-2bc3-4e30-9ed6-23b0efed7bda	0ea43a63-fbe8-491e-a5c3-cd5e57a1f544	Draft Test Cases & Assign Owners		blocked	medium	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-12-22	2025-09-23 04:59:56.951481+00	2025-09-23 05:07:13.894+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	0
252901dc-1382-4f9a-816a-418da21de40c	6299037b-2bc3-4e30-9ed6-23b0efed7bda	0ea43a63-fbe8-491e-a5c3-cd5e57a1f544	Schedule UAT Window		todo	medium	\N	2025-12-22	2025-09-23 04:59:57.250754+00	2025-09-23 05:18:47.96+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	1
09ffdb14-62a0-4602-8122-3eb50edfe4b7	6299037b-2bc3-4e30-9ed6-23b0efed7bda	0ea43a63-fbe8-491e-a5c3-cd5e57a1f544	Plan Defect Triage & Sign-off Process		completed	medium	\N	2025-12-22	2025-09-23 04:59:57.537751+00	2025-09-23 05:07:19.672+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	2
9a3dd784-1bd7-4747-8d7c-241a697b0f27	6299037b-2bc3-4e30-9ed6-23b0efed7bda	0ea43a63-fbe8-491e-a5c3-cd5e57a1f544	retro ss	Created from retrospective action item.\n\nOriginal card: "retro ss"\nWhen: next sprint\nWho: 	todo	medium	\N	\N	2025-09-23 05:51:01.36219+00	2025-09-23 05:51:01.36219+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	3
cf5e0dff-88c2-4114-b269-1fc6d6d0483f	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	8dc77f99-8461-45bf-9227-d5cecf7e6a83	popo	pop	blocked	low	06759708-65e1-423a-b9b2-586c4c93bfbd	2025-09-25	2025-09-22 08:27:37.531939+00	2025-09-23 07:15:29.511+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	2
be8e0d61-bd5b-498f-9750-12abfc810378	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	f99621f1-8abc-4e69-9abd-ff581d362beb	Software Architecture Design - H160 Enhanced Safety	Design the overall software architecture and component interfaces	in_progress	high	c7999a37-4f5d-4382-8fd7-ea2995967ea6	2025-01-21	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c	f	\N	\N	f	\N	0
3e439cec-7b93-411c-b0fb-4b4688337916	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	f99621f1-8abc-4e69-9abd-ff581d362beb	Code Review Process - H160 Enhanced Safety	Conduct thorough code review for critical modules	in_progress	high	45d15e4b-7fdd-4456-bfdf-90dc3e9d1d0f	2025-01-21	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c	f	\N	\N	f	\N	1
3554cd25-391a-462e-b7ce-f67a686df61a	c6e97940-2466-419e-8bcd-3bad66159288	fbc32c08-3163-4fd3-b93b-24bfa18e5fde	Documentation Update - Hamburg Factory Digi	Update technical documentation and user manuals	todo	low	2451de4f-4732-4ad0-986c-5c5fc06ac8c7	2024-10-22	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9	f	\N	\N	f	\N	0
ca50f2a2-e3d9-4244-b151-cd0098d4104d	c6e97940-2466-419e-8bcd-3bad66159288	fbc32c08-3163-4fd3-b93b-24bfa18e5fde	Code Review Process - Hamburg Factory Digi	Conduct thorough code review for critical modules	in_progress	high	e19d228f-36e5-4ee0-a497-bfea703fd376	2024-10-22	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9	f	\N	\N	f	\N	1
db0b019c-ca04-4732-8337-da5b5d6b2d71	91c40ffd-2121-4e87-90dd-d3082387d0bb	f6dde51d-1d2c-45d6-9dec-543453c9de6d	Plan Defect Triage & Sign-off Process		todo	medium	\N	2026-12-24	2025-09-25 05:43:35.225992+00	2025-09-25 06:47:16.071+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	4
baa1b34f-5d9e-46d2-9cf6-adc40136fbf5	df4a2bef-087b-49ad-9513-59d5714d1f34	00b14475-01d3-4643-b811-4f01e05bfb1e	Code Review Process - ESA Mars Sample Retu	Conduct thorough code review for critical modules	in_progress	high	671d7a28-fde6-446d-8c4d-b6656952ae60	2025-05-27	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	0
7c40dc92-5666-44a0-aa00-bc9190a5e650	df4a2bef-087b-49ad-9513-59d5714d1f34	00b14475-01d3-4643-b811-4f01e05bfb1e	Documentation Update - ESA Mars Sample Retu	Update technical documentation and user manuals	todo	low	b141db5e-146d-4f70-b43b-d7189763f2b8	2025-05-27	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	1
4e111c10-c8fd-4f82-912a-f8059592dd40	6bd3e6f3-15e6-4636-bd26-772f06141498	1f9b4b10-7f5e-4667-a66f-755b112e4fa2	Create Risk Register & Initial Risk Assessment		todo	medium	\N	2025-12-21	2025-09-22 06:14:54.142913+00	2025-09-22 06:14:54.142913+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	0
f5a508b0-40c0-4136-a2c7-f297916bbc77	6bd3e6f3-15e6-4636-bd26-772f06141498	1f9b4b10-7f5e-4667-a66f-755b112e4fa2	Define WBS & High-Level Timeline		todo	medium	\N	2025-12-21	2025-09-22 06:14:54.431999+00	2025-09-22 06:14:54.431999+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	1
6508539a-7d20-47ad-801f-3fd5752c27b8	6bd3e6f3-15e6-4636-bd26-772f06141498	1f9b4b10-7f5e-4667-a66f-755b112e4fa2	Estimate Effort & Set Initial Backlog		todo	medium	\N	2025-12-21	2025-09-22 06:14:54.710911+00	2025-09-22 06:14:54.710911+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	2
7029749d-8774-4b53-9b73-32d5b6d822f7	6bd3e6f3-15e6-4636-bd26-772f06141498	1f9b4b10-7f5e-4667-a66f-755b112e4fa2	Schedule Kickoff Meeting & Share Agenda		todo	medium	\N	2025-12-21	2025-09-22 06:14:54.991182+00	2025-09-22 06:14:54.991182+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	3
f86e0682-328c-4579-954f-0a75a8954a3a	6bd3e6f3-15e6-4636-bd26-772f06141498	1f9b4b10-7f5e-4667-a66f-755b112e4fa2	Capture Minutes & Decisions from Kickoff		todo	medium	\N	2025-12-21	2025-09-22 06:14:55.26703+00	2025-09-22 06:14:55.26703+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	4
b4fbe18f-22e4-41bb-81aa-7044be0c5d19	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	2b74cc95-05f3-4430-826d-1d19dd2e727c	Safety Requirements Analysis - H160 Enhanced Safety	Analyze and document all safety-critical requirements	completed	critical	047d806e-0383-4fb9-be97-f8770856bcee	2024-07-25	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c	f	\N	\N	f	\N	0
1c23a45d-ad49-42ca-b6b7-945fd61b1d9c	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	2b74cc95-05f3-4430-826d-1d19dd2e727c	Hardware Integration Testing - H160 Enhanced Safety	Perform integration testing with hardware components	todo	medium	4a6763e0-65b0-4a0c-84cc-9a7b20155609	2024-07-25	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c	f	\N	\N	f	\N	1
7faa7430-8158-4dde-8f6b-adb4f3f6662b	25ba5197-10fc-4ad6-9c50-453a171c9e58	3aeee9c2-4f08-4b44-a7cb-ec7c54f58d33	Hardware Integration Testing - Military SATCOM Netw	Perform integration testing with hardware components	todo	medium	3d81d6c0-f4b8-4686-91b5-1c81d334f0b6	2024-03-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	0
43431b15-9e88-439c-8bf0-011644ba8017	6bd3e6f3-15e6-4636-bd26-772f06141498	3e79a012-0328-4f57-afe1-ca71ec87d77b	Draft Project Charter (scope, objectives, success criteria)		todo	medium	\N	2025-11-11	2025-09-22 06:14:55.826031+00	2025-09-22 06:14:55.826031+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	0
4e34df61-c72a-453a-bc8c-ce8eb1b1f868	6bd3e6f3-15e6-4636-bd26-772f06141498	3e79a012-0328-4f57-afe1-ca71ec87d77b	Identify Stakeholders & Create RACI		todo	medium	\N	2025-12-21	2025-09-22 06:14:56.103353+00	2025-09-22 06:14:56.103353+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	1
1ba7bec3-1957-4efb-b706-9f5a60d7daf8	6bd3e6f3-15e6-4636-bd26-772f06141498	3e79a012-0328-4f57-afe1-ca71ec87d77b	Set up Communication Plan (cadence, channels, owners)		todo	medium	\N	2025-12-21	2025-09-22 06:14:56.379184+00	2025-09-22 06:14:56.379184+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	2
cbb8fa95-6c5a-4349-afc4-3be91f393809	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	51b5e4af-b488-4789-879e-3a9d93b081b7	Code Review Process - H160 Enhanced Safety	Conduct thorough code review for critical modules	in_progress	high	4a6763e0-65b0-4a0c-84cc-9a7b20155609	2024-06-25	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c	f	\N	\N	f	\N	2
c5569069-cca9-46ac-a0f5-5406f85958b3	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	527f0dd3-a778-4c06-aebe-3a9494f99349	Safety Requirements Analysis - A350 XWB Avionics Sy	Analyze and document all safety-critical requirements	completed	critical	c5d2167d-6bfd-4a36-af6b-461603a5702e	2024-05-09	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1	f	\N	\N	f	\N	0
5d66d5f4-f587-4e55-adee-c11f3e776fe6	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	527f0dd3-a778-4c06-aebe-3a9494f99349	Hardware Integration Testing - A350 XWB Avionics Sy	Perform integration testing with hardware components	todo	medium	c5d2167d-6bfd-4a36-af6b-461603a5702e	2024-05-09	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1	f	\N	\N	f	\N	1
de71bad0-e1c5-41ab-acfd-fadae00e6443	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	527f0dd3-a778-4c06-aebe-3a9494f99349	Software Architecture Design - A350 XWB Avionics Sy	Design the overall software architecture and component interfaces	in_progress	high	f2b38efc-d128-4916-a8f9-0ed785a8c982	2024-05-09	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1	f	\N	\N	f	\N	2
fad66d97-5592-4f4a-8fc2-365bb4e74a40	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	5535eee4-4a8c-43bb-aec1-67499ce53c1b	Code Review Process - H160 Enhanced Safety	Conduct thorough code review for critical modules	in_progress	high	c7999a37-4f5d-4382-8fd7-ea2995967ea6	2025-03-27	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c	f	\N	\N	f	\N	0
ae7c3964-f6de-4690-99d7-64fccdd64706	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	6effe7a7-62e0-4cae-826a-a8fa393f12c4	Code Review Process - H160 Enhanced Safety	Conduct thorough code review for critical modules	in_progress	high	45d15e4b-7fdd-4456-bfdf-90dc3e9d1d0f	2024-04-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c	f	\N	\N	f	\N	0
9fa1e40c-0397-4583-aca7-9ce612731915	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	6effe7a7-62e0-4cae-826a-a8fa393f12c4	Documentation Update - H160 Enhanced Safety	Update technical documentation and user manuals	todo	low	4a6763e0-65b0-4a0c-84cc-9a7b20155609	2024-04-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c	f	\N	\N	f	\N	1
eb93b3b9-21f5-4279-a714-fea54a7f97e1	95abd628-d6dc-4365-a06b-8f86f7a6b233	7415b1eb-8163-4773-be90-0f946039f6f2	Identify Stakeholders & Create RACI		todo	medium	\N	2025-09-01	2025-09-23 07:44:04.977564+00	2025-09-23 07:44:37.126+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	0
6a39d315-f492-465f-911e-91ff3ea3445b	95abd628-d6dc-4365-a06b-8f86f7a6b233	7415b1eb-8163-4773-be90-0f946039f6f2	Create Risk Register & Initial Risk Assessment		todo	medium	\N	2025-12-22	2025-09-23 07:44:05.266283+00	2025-09-23 07:44:05.266283+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	1
4fa5e48f-54f3-45b7-898a-637807d8cda3	95abd628-d6dc-4365-a06b-8f86f7a6b233	7415b1eb-8163-4773-be90-0f946039f6f2	Estimate Effort & Set Initial Backlog		todo	medium	\N	2025-12-22	2025-09-23 07:44:05.547345+00	2025-09-23 07:44:05.547345+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	2
889b460d-9308-4b2e-9f25-1f5a727f108d	95abd628-d6dc-4365-a06b-8f86f7a6b233	7415b1eb-8163-4773-be90-0f946039f6f2	Capture Minutes & Decisions from Kickoff		todo	medium	\N	2025-12-22	2025-09-23 07:44:05.828846+00	2025-09-23 07:44:05.828846+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	3
361ae3c2-a3b4-4fc0-85c5-4ad420ea9cc3	25ba5197-10fc-4ad6-9c50-453a171c9e58	76e5ad20-b6b9-4e1f-b0e8-c9f5f7db37b7	Software Architecture Design - Military SATCOM Netw	Design the overall software architecture and component interfaces	in_progress	high	59f1d946-955c-430d-9fcf-73fa43760bd9	2024-08-23	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	0
63d2f17e-a946-4bd3-8f9e-dd0459d80f51	25ba5197-10fc-4ad6-9c50-453a171c9e58	76e5ad20-b6b9-4e1f-b0e8-c9f5f7db37b7	Documentation Update - Military SATCOM Netw	Update technical documentation and user manuals	todo	low	8f923f9f-6ba5-490d-b649-3ca76f52954d	2024-08-23	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	1
ae41d4d3-f72b-40ad-8ab3-e4d2a8bd0cbd	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	8a11b82c-6dc0-415c-a6a7-1780bd12161c	Hardware Integration Testing - A350 XWB Avionics Sy	Perform integration testing with hardware components	todo	medium	06759708-65e1-423a-b9b2-586c4c93bfbd	2025-01-09	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1	f	\N	\N	f	\N	0
4ee5ea5a-19f9-48e5-8714-24ef1d33ce1a	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	8dc77f99-8461-45bf-9227-d5cecf7e6a83	Hardware Integration Testing - A350 XWB Avionics Sy	Perform integration testing with hardware components	todo	medium	06759708-65e1-423a-b9b2-586c4c93bfbd	2024-02-09	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1	f	\N	\N	f	\N	0
564ba4e2-c93c-4690-acd9-da1d70cc4866	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	8dc77f99-8461-45bf-9227-d5cecf7e6a83	Code Review Process - A350 XWB Avionics Sy	Conduct thorough code review for critical modules	blocked	high	6dc39f1e-2af3-4b78-8488-317d90f4f538	2024-02-09	2025-09-21 06:08:15.931518+00	2025-09-23 05:15:58.229+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1	f	\N	\N	f	\N	1
2b1f55c5-192d-4728-a7cb-07f5c5b7d1c4	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	9447ed02-0274-4fca-9e5a-c74816a3c5ff	Safety Requirements Analysis - A380 Predictive Main	Analyze and document all safety-critical requirements	completed	critical	ad752c7c-16d6-4bab-ac91-802632d779da	2024-11-22	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d	f	\N	\N	f	\N	0
a75d195c-370c-4e42-ba9f-9b830a6b6dff	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	9447ed02-0274-4fca-9e5a-c74816a3c5ff	Documentation Update - A380 Predictive Main	Update technical documentation and user manuals	todo	low	c822cf2b-6891-4548-9d33-22c1e966eb44	2024-11-22	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d	f	\N	\N	f	\N	1
56fb6b6f-edba-4ad7-bf2b-3fdc1bfd4669	df4a2bef-087b-49ad-9513-59d5714d1f34	97bf7539-e5aa-491e-b823-19b67f25105e	Software Architecture Design - ESA Mars Sample Retu	Design the overall software architecture and component interfaces	in_progress	high	671d7a28-fde6-446d-8c4d-b6656952ae60	2024-08-25	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	0
a13d995e-74a7-403c-83f7-e4cdeca25f6e	25ba5197-10fc-4ad6-9c50-453a171c9e58	9d4cd0f0-008c-486e-8560-6f325f83bf8a	Documentation Update - Military SATCOM Netw	Update technical documentation and user manuals	todo	low	8f923f9f-6ba5-490d-b649-3ca76f52954d	2024-10-22	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	0
2ea0fa77-09c8-4310-a146-f2ed5e1a22d4	25ba5197-10fc-4ad6-9c50-453a171c9e58	9d4cd0f0-008c-486e-8560-6f325f83bf8a	Safety Requirements Analysis - Military SATCOM Netw	Analyze and document all safety-critical requirements	completed	critical	59f1d946-955c-430d-9fcf-73fa43760bd9	2024-10-22	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	1
966e0016-5d6e-4615-9df3-ba1548581ef9	df4a2bef-087b-49ad-9513-59d5714d1f34	a4c5d90e-8480-4fd4-b02b-eec95427da67	Documentation Update - ESA Mars Sample Retu	Update technical documentation and user manuals	todo	low	edf60860-3af5-4411-9fbe-856940bd2a10	2024-06-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	0
4a642f45-6e85-4c41-a353-6e408ae4485f	df4a2bef-087b-49ad-9513-59d5714d1f34	a520d890-a17c-40c6-a0de-01ea6b8a24af	Documentation Update - ESA Mars Sample Retu	Update technical documentation and user manuals	todo	low	3a8fef38-f7bc-4af7-b9a8-0351ffa0dc75	2025-01-22	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	0
44c205c9-13d1-4091-a0a9-9a8323d7a3f1	df4a2bef-087b-49ad-9513-59d5714d1f34	a520d890-a17c-40c6-a0de-01ea6b8a24af	Hardware Integration Testing - ESA Mars Sample Retu	Perform integration testing with hardware components	todo	medium	3a8fef38-f7bc-4af7-b9a8-0351ffa0dc75	2025-01-22	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	1
a0dc5649-9acc-42de-9f44-11017d2c7579	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	a9ab3ea3-613d-44d2-b8c2-938fb4665330	Software Architecture Design - A380 Predictive Main	Design the overall software architecture and component interfaces	in_progress	high	9da21628-c5b1-42e8-ac2f-ba015a0e8e85	2024-02-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d	f	\N	\N	f	\N	0
ecded63c-bbc8-4e3d-8791-6dadc86f0eb3	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	a9ab3ea3-613d-44d2-b8c2-938fb4665330	Safety Requirements Analysis - A380 Predictive Main	Analyze and document all safety-critical requirements	completed	critical	9da21628-c5b1-42e8-ac2f-ba015a0e8e85	2024-02-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d	f	\N	\N	f	\N	1
cfc444ad-82e3-46e5-8d04-c729959977de	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	a9ab3ea3-613d-44d2-b8c2-938fb4665330	Documentation Update - A380 Predictive Main	Update technical documentation and user manuals	todo	low	b7a2b154-c638-4f4c-82c8-d3c17075287b	2024-02-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d	f	\N	\N	f	\N	2
e18176a8-3c1e-497a-b997-86f0aabf3981	482ef260-d258-45d1-9231-b36cd4e38e1a	a9d11e1a-e3aa-4522-b3ce-037e3ee1c9a4	Create Risk Register & Initial Risk Assessment		todo	medium	\N	2025-12-22	2025-09-23 04:48:09.322757+00	2025-09-23 04:48:09.322757+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	0
e553c898-0195-4824-b337-dd80fcf56335	482ef260-d258-45d1-9231-b36cd4e38e1a	a9d11e1a-e3aa-4522-b3ce-037e3ee1c9a4	Define WBS & High-Level Timeline		todo	medium	\N	2025-12-22	2025-09-23 04:48:09.62529+00	2025-09-23 04:48:09.62529+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	1
7870ff12-8ae8-4a96-bc9a-af06b1329b07	482ef260-d258-45d1-9231-b36cd4e38e1a	a9d11e1a-e3aa-4522-b3ce-037e3ee1c9a4	Estimate Effort & Set Initial Backlog		todo	medium	\N	2025-12-22	2025-09-23 04:48:09.907432+00	2025-09-23 04:48:09.907432+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	2
8d6de883-cdf6-4e8b-baca-bd3001969892	482ef260-d258-45d1-9231-b36cd4e38e1a	a9d11e1a-e3aa-4522-b3ce-037e3ee1c9a4	Schedule Kickoff Meeting & Share Agenda		todo	medium	\N	2025-12-22	2025-09-23 04:48:10.210018+00	2025-09-23 04:48:10.210018+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	3
2faedd22-081a-4a76-b216-69ded0d04c5c	482ef260-d258-45d1-9231-b36cd4e38e1a	a9d11e1a-e3aa-4522-b3ce-037e3ee1c9a4	Capture Minutes & Decisions from Kickoff		todo	medium	\N	2025-12-22	2025-09-23 04:48:10.495978+00	2025-09-23 04:48:10.495978+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	4
e44eba6e-9e35-49a0-8745-a1fa37113625	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	acb266d0-c399-4737-acaf-c65a7654a46e	Software Architecture Design - A380 Predictive Main	Design the overall software architecture and component interfaces	completed	high	d01f728c-ac13-45d8-b59c-662bf6447870	2025-01-26	2025-09-21 06:08:15.931518+00	2025-09-23 07:33:24.579+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d	f	\N	\N	f	\N	0
4c6ff79e-cdd5-47cc-b884-465a6b7793fa	482ef260-d258-45d1-9231-b36cd4e38e1a	ae6d839c-4d52-457c-8e53-0eac5cbcea34	Draft Project Charter (scope, objectives, success criteria)		todo	medium	\N	2025-12-22	2025-09-23 04:48:11.062995+00	2025-09-23 04:48:11.062995+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	0
3cd6abeb-4dc3-4f29-ba5e-88aead0d085d	482ef260-d258-45d1-9231-b36cd4e38e1a	ae6d839c-4d52-457c-8e53-0eac5cbcea34	Identify Stakeholders & Create RACI		todo	medium	\N	2025-12-22	2025-09-23 04:48:11.339831+00	2025-09-23 04:48:11.339831+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	1
a331a5c1-0c39-45e5-8187-d18d6249439c	482ef260-d258-45d1-9231-b36cd4e38e1a	ae6d839c-4d52-457c-8e53-0eac5cbcea34	Set up Communication Plan (cadence, channels, owners)		todo	medium	\N	2025-12-22	2025-09-23 04:48:11.61875+00	2025-09-23 04:48:11.61875+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	2
fa56a83c-a841-4ab8-9c89-09a7f4bd40e5	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	b61ada94-bcc0-459b-a569-ae6895f6818a	Code Review Process - A350 XWB Avionics Sy	Conduct thorough code review for critical modules	in_progress	high	f2b38efc-d128-4916-a8f9-0ed785a8c982	2024-11-05	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1	f	\N	\N	f	\N	0
97e617db-5af0-402e-93d9-5a1db4f038ec	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	b61ada94-bcc0-459b-a569-ae6895f6818a	Safety Requirements Analysis - A350 XWB Avionics Sy	Analyze and document all safety-critical requirements	completed	critical	06759708-65e1-423a-b9b2-586c4c93bfbd	2024-11-05	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1	f	\N	\N	f	\N	1
e301bfdc-c4a3-46e2-8d2b-e2cfd11cb33c	25ba5197-10fc-4ad6-9c50-453a171c9e58	c1034815-20be-435e-96ec-1bccc856f745	Software Architecture Design - Military SATCOM Netw	Design the overall software architecture and component interfaces	in_progress	high	f44b9e76-cab3-4bb5-bb86-ed4eba0bd327	2024-01-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	0
c3b975d9-dafe-4446-bebf-6136791eff02	25ba5197-10fc-4ad6-9c50-453a171c9e58	c1034815-20be-435e-96ec-1bccc856f745	Code Review Process - Military SATCOM Netw	Conduct thorough code review for critical modules	in_progress	high	6eff10c8-a62e-4c33-8ce6-caabac4dd008	2024-01-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	1
2756a1d5-2ac7-4684-a2d3-d10c65c8cc5b	25ba5197-10fc-4ad6-9c50-453a171c9e58	c1034815-20be-435e-96ec-1bccc856f745	Hardware Integration Testing - Military SATCOM Netw	Perform integration testing with hardware components	todo	medium	f44b9e76-cab3-4bb5-bb86-ed4eba0bd327	2024-01-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	2
0ce83aab-ec6b-4e5c-8e12-0a23b1a617cb	25ba5197-10fc-4ad6-9c50-453a171c9e58	c1034815-20be-435e-96ec-1bccc856f745	Safety Requirements Analysis - Military SATCOM Netw	Analyze and document all safety-critical requirements	completed	critical	e3f67f97-9d8a-47b4-ab9b-f766572bc5bd	2024-01-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	3
1433a011-a25f-4dba-8be0-fcf09f7f6b65	25ba5197-10fc-4ad6-9c50-453a171c9e58	c70d5328-7766-49e5-ae58-26ef261d659c	Hardware Integration Testing - Military SATCOM Netw	Perform integration testing with hardware components	todo	medium	3d81d6c0-f4b8-4686-91b5-1c81d334f0b6	2024-12-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	0
bb3acd87-0d90-4946-a970-8c4e5034999e	25ba5197-10fc-4ad6-9c50-453a171c9e58	c70d5328-7766-49e5-ae58-26ef261d659c	Safety Requirements Analysis - Military SATCOM Netw	Analyze and document all safety-critical requirements	completed	critical	f44b9e76-cab3-4bb5-bb86-ed4eba0bd327	2024-12-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	1
f4cf5261-a17e-4138-9897-f8571b631723	6299037b-2bc3-4e30-9ed6-23b0efed7bda	c87d70ec-a185-40c9-a94a-b2015eecff2e	Define Acceptance Criteria		in_progress	medium	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-10	2025-09-23 04:59:58.103871+00	2025-09-23 05:18:50.228+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	0
305459e3-1c17-49bd-aae2-64a61c78fe3c	6299037b-2bc3-4e30-9ed6-23b0efed7bda	c87d70ec-a185-40c9-a94a-b2015eecff2e	Prepare Test Data & Environments		completed	medium	\N	2025-12-22	2025-09-23 04:59:58.391573+00	2025-09-23 05:07:18.413+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	1
58007dc8-f80f-44dd-a0f2-7c30204c33e8	95abd628-d6dc-4365-a06b-8f86f7a6b233	da364780-606b-48a1-aaff-f2847dbff144	Draft Project Charter (scope, objectives, success criteria)		todo	medium	\N	2025-09-23	2025-09-23 07:44:06.392366+00	2025-09-23 07:44:06.392366+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	0
dabbb696-1b8d-45cc-afb3-5b1f2772c707	95abd628-d6dc-4365-a06b-8f86f7a6b233	da364780-606b-48a1-aaff-f2847dbff144	Set up Communication Plan (cadence, channels, owners)		todo	medium	\N	2025-09-25	2025-09-23 07:44:06.671593+00	2025-09-23 07:44:06.671593+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	1
565c78fa-851e-433f-9810-8e5926aca3d8	95abd628-d6dc-4365-a06b-8f86f7a6b233	da364780-606b-48a1-aaff-f2847dbff144	Define WBS & High-Level Timeline		todo	medium	\N	2025-09-26	2025-09-23 07:44:06.953801+00	2025-09-23 07:44:06.953801+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	2
b3a3df98-7d5d-4143-a884-273467d2dc79	95abd628-d6dc-4365-a06b-8f86f7a6b233	da364780-606b-48a1-aaff-f2847dbff144	Schedule Kickoff Meeting & Share Agenda		todo	medium	\N	2025-10-22	2025-09-23 07:44:07.232738+00	2025-09-23 07:44:07.232738+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	3
2e9d2ef4-acc6-4279-96f4-ce94bedcbb4e	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	db5918de-d61f-4dd8-ab99-f425ce02a7f4	Safety Requirements Analysis - A380 Predictive Main	Analyze and document all safety-critical requirements	completed	critical	dda03693-d9f7-4135-b9fd-63f656a050e1	2024-05-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d	f	\N	\N	f	\N	0
9a368855-20aa-4db7-a7e0-8a407057c07c	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	e88696ea-5d3b-43da-ae7e-32f3dde5b550	Code Review Process - A380 Predictive Main	Conduct thorough code review for critical modules	blocked	high	dda03693-d9f7-4135-b9fd-63f656a050e1	2024-04-26	2025-09-21 06:08:15.931518+00	2025-09-23 07:33:27.537+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d	f	\N	\N	f	\N	0
2f929c35-f827-4b0c-8f3d-2f3207cb4512	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	e88696ea-5d3b-43da-ae7e-32f3dde5b550	Hardware Integration Testing - A380 Predictive Main	Perform integration testing with hardware components	blocked	medium	d01f728c-ac13-45d8-b59c-662bf6447870	2024-04-26	2025-09-21 06:08:15.931518+00	2025-09-23 07:33:34.464+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d	f	\N	\N	f	\N	1
f7943266-b4e5-46ec-9003-22bfd13885de	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	51b5e4af-b488-4789-879e-3a9d93b081b7	Documentation Update - H160 Enhanced Safety	Update technical documentation and user manuals	todo	low	7aa038c7-a95e-42ce-961f-8409f31bbf6a	2024-06-25	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c	f	\N	\N	f	\N	0
a0616a97-06dc-4b8b-a5b7-7f54f2994958	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	51b5e4af-b488-4789-879e-3a9d93b081b7	Software Architecture Design - H160 Enhanced Safety	Design the overall software architecture and component interfaces	in_progress	high	7aa038c7-a95e-42ce-961f-8409f31bbf6a	2024-06-25	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2315f0d1-d6ab-4adc-8139-df02baaf2a51	7e406794-ff1e-4ba1-8d76-28fa49df582c	f	\N	\N	f	\N	1
122a3792-b581-485e-8751-7d3e8dccf1ef	91c40ffd-2121-4e87-90dd-d3082387d0bb	f6dde51d-1d2c-45d6-9dec-543453c9de6d	Define Acceptance Criteria		blocked	medium	\N	2026-12-24	2025-09-25 05:43:34.121212+00	2025-09-25 06:47:08.967+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	0
bd41c1f7-e896-4989-877e-4371ee50752f	c6e97940-2466-419e-8bcd-3bad66159288	3a06e334-d4b5-4520-878b-b0068b5b38f2	Documentation Update - Hamburg Factory Digi	Update technical documentation and user manuals	todo	low	2451de4f-4732-4ad0-986c-5c5fc06ac8c7	2024-12-21	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9	f	\N	\N	f	\N	0
766d567f-2a5f-4cc5-9b07-99f17d72ad35	c6e97940-2466-419e-8bcd-3bad66159288	3a06e334-d4b5-4520-878b-b0068b5b38f2	Code Review Process - Hamburg Factory Digi	Conduct thorough code review for critical modules	in_progress	high	44d6534f-08b4-41de-95c5-5a04760b01df	2024-12-21	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9	f	\N	\N	f	\N	1
398c0227-b469-4cfe-aeab-bca917d3cd9a	c6e97940-2466-419e-8bcd-3bad66159288	e381b114-4f01-4e4f-9515-74620e572f6b	Safety Requirements Analysis - Hamburg Factory Digi	Analyze and document all safety-critical requirements	completed	critical	e19d228f-36e5-4ee0-a497-bfea703fd376	2024-03-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9	f	\N	\N	f	\N	0
72428898-59e6-47d5-9a72-c0b975b70d8d	c6e97940-2466-419e-8bcd-3bad66159288	e381b114-4f01-4e4f-9515-74620e572f6b	Hardware Integration Testing - Hamburg Factory Digi	Perform integration testing with hardware components	todo	medium	44d6534f-08b4-41de-95c5-5a04760b01df	2024-03-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9	f	\N	\N	f	\N	1
00333fa3-8b00-4620-aba7-ae5518a807ca	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	e88696ea-5d3b-43da-ae7e-32f3dde5b550	Documentation Update - A380 Predictive Main	Update technical documentation and user manuals	todo	low	dda03693-d9f7-4135-b9fd-63f656a050e1	2024-04-26	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	9fa7e715-a5c7-413d-8ded-d90bc377ed78	5025cd18-dad2-4d19-87ae-e3d06463338d	f	\N	\N	f	\N	2
e8b6a26f-3d49-4453-92f2-714556e702da	25ba5197-10fc-4ad6-9c50-453a171c9e58	eda559f4-598c-4500-b876-207c5a8cc8e7	Software Architecture Design - Military SATCOM Netw	Design the overall software architecture and component interfaces	in_progress	high	6bad5310-17b9-4d97-be50-8485bb88b7eb	2024-04-25	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	0
5d7cca55-fcda-4da3-9100-40acf1435383	25ba5197-10fc-4ad6-9c50-453a171c9e58	eda559f4-598c-4500-b876-207c5a8cc8e7	Documentation Update - Military SATCOM Netw	Update technical documentation and user manuals	todo	low	4bf4b017-0213-4382-a863-93e551484fea	2024-04-25	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	1
e9e9d3ef-1e79-4653-9d1a-db78d525b1e0	c6e97940-2466-419e-8bcd-3bad66159288	f1514348-7045-4c50-9383-ac40f994d119	Safety Requirements Analysis - Hamburg Factory Digi	Analyze and document all safety-critical requirements	completed	critical	44d6534f-08b4-41de-95c5-5a04760b01df	2024-05-25	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9	f	\N	\N	f	\N	0
f06cb2ac-c663-49bd-9d77-005014a320e4	c6e97940-2466-419e-8bcd-3bad66159288	f1514348-7045-4c50-9383-ac40f994d119	Hardware Integration Testing - Hamburg Factory Digi	Perform integration testing with hardware components	todo	medium	44d6534f-08b4-41de-95c5-5a04760b01df	2024-05-25	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9	f	\N	\N	f	\N	1
56f8b2e3-0424-4084-b3f7-78d8dce0f60c	c6e97940-2466-419e-8bcd-3bad66159288	f29eb476-78ef-4989-a1ae-1d7f836b7c01	Safety Requirements Analysis - Hamburg Factory Digi	Analyze and document all safety-critical requirements	completed	critical	e19d228f-36e5-4ee0-a497-bfea703fd376	2024-06-24	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	568c7ca9-fcad-4d24-9754-bc9bb994c462	7a1ac6ec-05da-4eae-a466-f40c89a124b9	f	\N	\N	f	\N	0
5beae923-4224-40b8-b157-4b259aaef649	df4a2bef-087b-49ad-9513-59d5714d1f34	f405edd8-4d76-420a-a94d-4a7ba2bdf2d1	Documentation Update - ESA Mars Sample Retu	Update technical documentation and user manuals	todo	low	3a8fef38-f7bc-4af7-b9a8-0351ffa0dc75	2025-03-23	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	0
92e2bf66-2636-41fc-b96a-18ee8c0e8e59	df4a2bef-087b-49ad-9513-59d5714d1f34	f405edd8-4d76-420a-a94d-4a7ba2bdf2d1	Code Review Process - ESA Mars Sample Retu	Conduct thorough code review for critical modules	in_progress	high	3a8fef38-f7bc-4af7-b9a8-0351ffa0dc75	2025-03-23	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	1
7cac1526-02a7-4259-9b91-f5c3a2bd2d64	df4a2bef-087b-49ad-9513-59d5714d1f34	f405edd8-4d76-420a-a94d-4a7ba2bdf2d1	Software Architecture Design - ESA Mars Sample Retu	Design the overall software architecture and component interfaces	in_progress	high	b141db5e-146d-4f70-b43b-d7189763f2b8	2025-03-23	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	2
3a98b27a-9aeb-49b9-b734-8214d56ccab3	df4a2bef-087b-49ad-9513-59d5714d1f34	f405edd8-4d76-420a-a94d-4a7ba2bdf2d1	Safety Requirements Analysis - ESA Mars Sample Retu	Analyze and document all safety-critical requirements	completed	critical	3a8fef38-f7bc-4af7-b9a8-0351ffa0dc75	2025-03-23	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	2e11a1d3-59bd-459b-9b40-3894af73d981	74b8a101-fd14-431c-b2d3-6a42354a850c	f	\N	\N	f	\N	3
b3eb0c0c-c62a-434b-a492-a61f05429e4e	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	f50d3d47-b5b2-4d27-8af3-ed74788a4819	Documentation Update - A350 XWB Avionics Sy	Update technical documentation and user manuals	blocked	low	9ac2d735-3ee8-4591-a74d-ba10fb7c3288	2024-04-09	2025-09-21 06:08:15.931518+00	2025-09-23 07:15:00.887+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1	f	\N	\N	f	\N	0
300df76b-73a7-41cf-8aea-74f9633dafae	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	f50d3d47-b5b2-4d27-8af3-ed74788a4819	Safety Requirements Analysis - A350 XWB Avionics Sy	Analyze and document all safety-critical requirements	completed	critical	9ac2d735-3ee8-4591-a74d-ba10fb7c3288	2024-04-09	2025-09-21 06:08:15.931518+00	2025-09-21 06:08:15.931518+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1	f	\N	\N	f	\N	1
a6f30622-b467-402d-87a5-68e192fd4fb5	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	f50d3d47-b5b2-4d27-8af3-ed74788a4819	Code Review Process - A350 XWB Avionics Sy	Conduct thorough code review for critical modules	in_progress	high	c5d2167d-6bfd-4a36-af6b-461603a5702e	2024-04-09	2025-09-21 06:08:15.931518+00	2025-09-23 07:29:33.006+00	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	c21d35c1-d5ea-463c-9141-53d4e06abed1	f	\N	\N	f	\N	2
16825dc1-701e-4e00-8419-73f1d113cde1	91c40ffd-2121-4e87-90dd-d3082387d0bb	f6dde51d-1d2c-45d6-9dec-543453c9de6d	Prepare Test Data & Environments		todo	high	5f52a6ef-ee23-4e56-af5f-451f99caf5c3	2025-08-21	2025-09-25 05:43:34.406887+00	2025-09-25 06:39:30.6+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	1
264fbc8f-e629-478d-81b0-940a8d077d43	91c40ffd-2121-4e87-90dd-d3082387d0bb	f6dde51d-1d2c-45d6-9dec-543453c9de6d	Draft Test Cases & Assign Owners-1		todo	medium	\N	2026-12-24	2025-09-25 05:43:34.67813+00	2025-09-25 06:38:17.369+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	2
2c2425bb-73fb-4c36-a6f3-b9ab781ce2ae	91c40ffd-2121-4e87-90dd-d3082387d0bb	f6dde51d-1d2c-45d6-9dec-543453c9de6d	Schedule UAT Window		todo	medium	\N	2026-12-24	2025-09-25 05:43:34.95111+00	2025-09-25 06:36:01.162+00	6dc39f1e-2af3-4b78-8488-317d90f4f538	\N	f	\N	\N	f	\N	3
\.


--
-- Data for Name: team_capacity_iterations; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.team_capacity_iterations (id, project_id, iteration_name, start_date, end_date, working_days, committed_story_points, created_by, created_at, updated_at, department_id, team_id) FROM stdin;
6e5ef355-787e-417d-9d41-9745f655a467	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	Sprint 1	2024-01-15	2024-01-28	10	25	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	c21d35c1-d5ea-463c-9141-53d4e06abed1	07ea9f17-799d-4d5d-8253-628430df4e91
42df710a-64ae-4a80-a6ab-12eb9fd8b8fd	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	Sprint 2	2024-01-29	2024-02-11	10	21	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	c21d35c1-d5ea-463c-9141-53d4e06abed1	07ea9f17-799d-4d5d-8253-628430df4e91
3747f9d9-d18f-4667-bb37-744421e2ceac	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	Sprint 3	2024-02-12	2024-02-25	10	31	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	c21d35c1-d5ea-463c-9141-53d4e06abed1	07ea9f17-799d-4d5d-8253-628430df4e91
75e4f1a7-b121-4080-93ec-525c40d5b2a9	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	Sprint 4	2024-02-26	2024-03-10	10	43	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	c21d35c1-d5ea-463c-9141-53d4e06abed1	07ea9f17-799d-4d5d-8253-628430df4e91
6782b3d1-0145-4b73-9d7f-4954e82dedc9	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	Sprint 1	2024-02-01	2024-02-14	10	41	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	5025cd18-dad2-4d19-87ae-e3d06463338d	6b145d16-fed5-498f-9f70-52c81707a6b7
80cdbad3-586b-4229-a6d4-7d803eb26c92	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	Sprint 2	2024-02-15	2024-02-28	10	47	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	5025cd18-dad2-4d19-87ae-e3d06463338d	6b145d16-fed5-498f-9f70-52c81707a6b7
b0039525-6626-4285-bba8-387031ac76d9	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	Sprint 3	2024-02-29	2024-03-13	10	26	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	5025cd18-dad2-4d19-87ae-e3d06463338d	6b145d16-fed5-498f-9f70-52c81707a6b7
3acce905-5780-45f8-ad0d-c5cef2a5377d	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	Sprint 4	2024-03-14	2024-03-27	10	32	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	5025cd18-dad2-4d19-87ae-e3d06463338d	6b145d16-fed5-498f-9f70-52c81707a6b7
1536e1e9-18cf-4bd2-b71e-08afc892474c	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Sprint 1	2024-04-01	2024-04-14	10	32	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	7e406794-ff1e-4ba1-8d76-28fa49df582c	d51eba5d-b9be-4127-ae0b-b17fdf403e8e
0d6189f5-eb95-4e2c-8427-8c2f8cdd5f3f	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Sprint 2	2024-04-15	2024-04-28	10	33	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	7e406794-ff1e-4ba1-8d76-28fa49df582c	d51eba5d-b9be-4127-ae0b-b17fdf403e8e
e94fe6de-bfe9-40ca-bafc-08a89d8c303b	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Sprint 3	2024-04-29	2024-05-12	10	39	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	7e406794-ff1e-4ba1-8d76-28fa49df582c	d51eba5d-b9be-4127-ae0b-b17fdf403e8e
e169f637-e5c2-40cf-aa06-6092c926c37d	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Sprint 4	2024-05-13	2024-05-26	10	35	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	7e406794-ff1e-4ba1-8d76-28fa49df582c	d51eba5d-b9be-4127-ae0b-b17fdf403e8e
fdc2729d-c00e-4d24-8bdc-1678504d0e18	25ba5197-10fc-4ad6-9c50-453a171c9e58	Sprint 1	2024-01-01	2024-01-14	10	48	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	74b8a101-fd14-431c-b2d3-6a42354a850c	e229c34c-6e82-493b-9c7b-bbdc1b0585a1
1edc0ebe-1b19-40f0-a090-71130b445eb2	25ba5197-10fc-4ad6-9c50-453a171c9e58	Sprint 2	2024-01-15	2024-01-28	10	24	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	74b8a101-fd14-431c-b2d3-6a42354a850c	e229c34c-6e82-493b-9c7b-bbdc1b0585a1
b4b12bc8-2e9f-48e0-8dc6-9e83feaef3a2	25ba5197-10fc-4ad6-9c50-453a171c9e58	Sprint 3	2024-01-29	2024-02-11	10	36	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	74b8a101-fd14-431c-b2d3-6a42354a850c	e229c34c-6e82-493b-9c7b-bbdc1b0585a1
dc01b3ae-be8e-49e6-9a1a-db720c5aa5c1	25ba5197-10fc-4ad6-9c50-453a171c9e58	Sprint 4	2024-02-12	2024-02-25	10	36	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	74b8a101-fd14-431c-b2d3-6a42354a850c	e229c34c-6e82-493b-9c7b-bbdc1b0585a1
2ab1941a-a28c-4ec8-9432-792e25dbddca	df4a2bef-087b-49ad-9513-59d5714d1f34	Sprint 1	2024-06-01	2024-06-14	10	26	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	74b8a101-fd14-431c-b2d3-6a42354a850c	7d1f7512-7f32-4c44-a3d6-bd3e506b8def
f46a44da-fc66-44c3-980c-4d91ae7212e5	df4a2bef-087b-49ad-9513-59d5714d1f34	Sprint 2	2024-06-15	2024-06-28	10	46	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	74b8a101-fd14-431c-b2d3-6a42354a850c	7d1f7512-7f32-4c44-a3d6-bd3e506b8def
60408989-038e-4d69-94b8-d9a7d3adfcd9	df4a2bef-087b-49ad-9513-59d5714d1f34	Sprint 3	2024-06-29	2024-07-12	10	27	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	74b8a101-fd14-431c-b2d3-6a42354a850c	7d1f7512-7f32-4c44-a3d6-bd3e506b8def
6552e261-c148-4073-b5e1-4b304d161c1e	df4a2bef-087b-49ad-9513-59d5714d1f34	Sprint 4	2024-07-13	2024-07-26	10	39	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	74b8a101-fd14-431c-b2d3-6a42354a850c	7d1f7512-7f32-4c44-a3d6-bd3e506b8def
2c91f456-ef38-473a-aa01-21e83295d6b9	c6e97940-2466-419e-8bcd-3bad66159288	Sprint 1	2024-03-01	2024-03-14	10	49	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	7a1ac6ec-05da-4eae-a466-f40c89a124b9	83d96bd1-ffcc-4824-85d7-fe5edb416b51
3bcad6a5-6363-403a-b0e7-8aeffe8e4479	c6e97940-2466-419e-8bcd-3bad66159288	Sprint 2	2024-03-15	2024-03-28	10	28	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	7a1ac6ec-05da-4eae-a466-f40c89a124b9	83d96bd1-ffcc-4824-85d7-fe5edb416b51
5cbd4644-189e-4552-a00c-39196e295768	c6e97940-2466-419e-8bcd-3bad66159288	Sprint 3	2024-03-29	2024-04-11	10	29	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	7a1ac6ec-05da-4eae-a466-f40c89a124b9	83d96bd1-ffcc-4824-85d7-fe5edb416b51
66e29b08-ccc0-4f60-ad7f-f1fe20a45f61	c6e97940-2466-419e-8bcd-3bad66159288	Sprint 4	2024-04-12	2024-04-25	10	34	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:06:48.937547+00	2025-09-21 06:06:48.937547+00	7a1ac6ec-05da-4eae-a466-f40c89a124b9	83d96bd1-ffcc-4824-85d7-fe5edb416b51
a6b278c0-0c15-4989-a44e-aa7846749324	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	popo	2025-09-23	2025-09-25	5	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-22 08:28:21.872545+00	2025-09-22 08:28:21.872545+00	\N	07ea9f17-799d-4d5d-8253-628430df4e91
f49577d2-1357-4a71-8594-0012a6973db5	6299037b-2bc3-4e30-9ed6-23b0efed7bda	PI 24- It 1	2025-09-23	2025-10-14	20	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-23 05:42:18.50909+00	2025-09-23 05:42:18.50909+00	\N	334279cb-550f-47d4-b822-c49f224c117a
\.


--
-- Data for Name: team_capacity_members; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.team_capacity_members (id, iteration_id, member_name, role, work_mode, leaves, availability_percent, effective_capacity_days, created_by, created_at, updated_at, department_id, stakeholder_id, team_id, team_member_id) FROM stdin;
d5c349b5-0277-4a09-b6b7-2a9b7fd5d34d	6e5ef355-787e-417d-9d41-9745f655a467	Hans Mueller	Lead Engineer	office	1	93	8.40	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
d8bcd039-b78e-4a32-b99b-60e4744d5668	6e5ef355-787e-417d-9d41-9745f655a467	Anna Kowalski	Test Engineer	office	1	89	8.97	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
aa599e10-3d34-41fa-ae4e-06c0d9e564e7	6e5ef355-787e-417d-9d41-9745f655a467	Lucia Rossi	Systems Engineer	office	2	91	9.40	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
927c12f9-69d4-4f05-b8bb-ff151ff9ace8	6e5ef355-787e-417d-9d41-9745f655a467	Jean Dupont	Software Engineer	office	0	90	8.50	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
0369ef56-842b-43cd-b69f-32b74ef6a587	6e5ef355-787e-417d-9d41-9745f655a467	Maria Garcia	Senior Engineer	office	0	87	8.04	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
5bd09031-72d5-4ce0-8270-69d6ae1aaa5d	42df710a-64ae-4a80-a6ab-12eb9fd8b8fd	Hans Mueller	Lead Engineer	office	2	92	9.99	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
4f3ce3db-6112-4554-b40f-e1e020f5f016	42df710a-64ae-4a80-a6ab-12eb9fd8b8fd	Anna Kowalski	Test Engineer	office	0	99	8.16	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
5b8879b4-47af-40df-860f-98622d86d865	42df710a-64ae-4a80-a6ab-12eb9fd8b8fd	Lucia Rossi	Systems Engineer	office	1	93	8.03	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
fb049e59-17be-4a96-9c8f-81a8c58302c8	42df710a-64ae-4a80-a6ab-12eb9fd8b8fd	Jean Dupont	Software Engineer	office	0	92	8.92	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
15a44b86-0907-44bf-a98c-189a650502be	42df710a-64ae-4a80-a6ab-12eb9fd8b8fd	Maria Garcia	Senior Engineer	office	2	97	9.90	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
dc77d941-2611-4f0d-88c1-9b5f1e7eb94c	3747f9d9-d18f-4667-bb37-744421e2ceac	Hans Mueller	Lead Engineer	office	1	81	9.32	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
99c146ca-e5f7-4d3d-ae91-6826f7849fe3	3747f9d9-d18f-4667-bb37-744421e2ceac	Anna Kowalski	Test Engineer	office	1	82	8.46	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
270031d1-412a-4c15-ae23-bd60d5ca54a0	3747f9d9-d18f-4667-bb37-744421e2ceac	Lucia Rossi	Systems Engineer	office	1	94	8.57	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
6ae993a1-83ef-419e-b679-014079176872	3747f9d9-d18f-4667-bb37-744421e2ceac	Jean Dupont	Software Engineer	office	1	90	9.62	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
c3a28944-efad-46bd-b020-fb7ad36a4169	3747f9d9-d18f-4667-bb37-744421e2ceac	Maria Garcia	Senior Engineer	office	1	92	8.87	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
bcb8c167-d237-4403-9a9b-976f2bf5d0d6	75e4f1a7-b121-4080-93ec-525c40d5b2a9	Hans Mueller	Lead Engineer	office	1	96	9.11	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
6c4ea7fc-22d9-4666-a115-e78241964393	75e4f1a7-b121-4080-93ec-525c40d5b2a9	Anna Kowalski	Test Engineer	office	1	95	9.33	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
63678617-e5d2-47dd-964c-159c3136406c	75e4f1a7-b121-4080-93ec-525c40d5b2a9	Lucia Rossi	Systems Engineer	office	1	95	9.83	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
162945d7-03ed-4941-89b4-dffb38b5c007	75e4f1a7-b121-4080-93ec-525c40d5b2a9	Jean Dupont	Software Engineer	office	1	93	9.61	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
dfe5d264-2ede-4270-a4f9-d68d0d763ca4	75e4f1a7-b121-4080-93ec-525c40d5b2a9	Maria Garcia	Senior Engineer	office	0	99	9.45	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	07ea9f17-799d-4d5d-8253-628430df4e91	\N
c40e2124-f875-4fc1-97c1-a846095e1fb1	6782b3d1-0145-4b73-9d7f-4954e82dedc9	Hans Mueller	Software Engineer	office	0	82	8.31	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
c7851494-6f0a-4ab1-a45b-2f2e923528d8	6782b3d1-0145-4b73-9d7f-4954e82dedc9	Lisa Chen	Senior Engineer	office	1	93	9.96	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
52802ea6-e33b-4aac-ad16-2505005c78d3	6782b3d1-0145-4b73-9d7f-4954e82dedc9	Sarah Johnson	Lead Engineer	office	0	82	8.73	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
4d81ffda-d47e-4b15-bad5-8ccfcd26c7c5	6782b3d1-0145-4b73-9d7f-4954e82dedc9	Carlos Lopez	Test Engineer	office	2	94	9.56	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
16c8ea7a-14ad-4847-af45-37a6d46a78e1	6782b3d1-0145-4b73-9d7f-4954e82dedc9	Michael Brown	Systems Engineer	office	1	94	9.28	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
bde64561-d4ec-474b-ad85-73cb4b449485	6782b3d1-0145-4b73-9d7f-4954e82dedc9	Jean Dupont	Software Engineer	office	1	96	9.71	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
7e4ad674-666d-44ea-af6e-799b65b13805	6782b3d1-0145-4b73-9d7f-4954e82dedc9	David Wilson	Senior Engineer	office	1	83	8.27	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
d231c6db-9d59-46ef-b6c6-03c2a85e63b2	80cdbad3-586b-4229-a6d4-7d803eb26c92	Hans Mueller	Software Engineer	office	1	82	8.89	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
4da35b23-d395-44f1-b59d-9a3319f6d542	80cdbad3-586b-4229-a6d4-7d803eb26c92	Lisa Chen	Senior Engineer	office	1	90	9.48	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
062cad1f-448f-4073-bc09-4af59eb75b53	80cdbad3-586b-4229-a6d4-7d803eb26c92	Sarah Johnson	Lead Engineer	office	1	91	8.88	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
df1804bd-a589-4e80-aa28-23d327160c26	80cdbad3-586b-4229-a6d4-7d803eb26c92	Carlos Lopez	Test Engineer	office	2	84	9.62	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
7979c847-7c2c-481c-b689-2bd463fb5c5a	80cdbad3-586b-4229-a6d4-7d803eb26c92	Michael Brown	Systems Engineer	office	2	89	9.21	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
c760b422-e421-4319-ada4-d6fe886f58d4	80cdbad3-586b-4229-a6d4-7d803eb26c92	Jean Dupont	Software Engineer	office	0	92	9.27	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
0dfbccf2-82e4-4c6c-bbc1-6a46ed564cb4	80cdbad3-586b-4229-a6d4-7d803eb26c92	David Wilson	Senior Engineer	office	0	98	9.93	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
d016ad96-3534-42c6-ab5e-7ea11d0e9043	b0039525-6626-4285-bba8-387031ac76d9	Hans Mueller	Software Engineer	office	1	97	9.62	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
c5afc9b9-51f2-4dc8-ba01-c3a27ce7c3a2	b0039525-6626-4285-bba8-387031ac76d9	Lisa Chen	Senior Engineer	office	2	92	9.94	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
d6bbebb6-ad37-4ed2-a699-28eac0a473ee	b0039525-6626-4285-bba8-387031ac76d9	Sarah Johnson	Lead Engineer	office	0	88	9.14	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
3c213e2e-1757-46cd-9979-2a7f87c05915	b0039525-6626-4285-bba8-387031ac76d9	Carlos Lopez	Test Engineer	office	2	83	8.28	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
ae6bda3b-7e06-4fdd-896b-189dc504fc77	b0039525-6626-4285-bba8-387031ac76d9	Michael Brown	Systems Engineer	office	0	85	9.21	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
915634d6-cc3f-42ca-84b6-1a1a18bd8d1d	b0039525-6626-4285-bba8-387031ac76d9	Jean Dupont	Software Engineer	office	1	84	9.33	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
f3cef890-7a97-400e-ae48-6fe425b77bae	b0039525-6626-4285-bba8-387031ac76d9	David Wilson	Senior Engineer	office	0	92	8.32	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
299018e1-749d-4d9a-9674-0670830c4528	3acce905-5780-45f8-ad0d-c5cef2a5377d	Hans Mueller	Software Engineer	office	2	100	9.04	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
892fd2d9-51ab-4fb6-870e-d8170e7dee2a	3acce905-5780-45f8-ad0d-c5cef2a5377d	Lisa Chen	Senior Engineer	office	2	94	9.84	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
8fd5e8d1-d4e5-4d59-8e08-a67383dc8f86	3acce905-5780-45f8-ad0d-c5cef2a5377d	Sarah Johnson	Lead Engineer	office	1	94	9.86	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
e76e9c31-5ea4-4423-a519-2edc73929e5b	3acce905-5780-45f8-ad0d-c5cef2a5377d	Carlos Lopez	Test Engineer	office	2	93	9.24	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
d301edb4-21a6-4619-b329-54b772429e9c	3acce905-5780-45f8-ad0d-c5cef2a5377d	Michael Brown	Systems Engineer	office	1	94	9.74	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
2bce163e-58c4-4ab8-b535-ecadb1f19dcc	3acce905-5780-45f8-ad0d-c5cef2a5377d	Jean Dupont	Software Engineer	office	1	96	8.63	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
d0a3de36-ca93-463a-9556-ddb50e5947c5	3acce905-5780-45f8-ad0d-c5cef2a5377d	David Wilson	Senior Engineer	office	0	95	8.12	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	6b145d16-fed5-498f-9f70-52c81707a6b7	\N
4412bd87-16de-46ce-859b-59514ba8a1d5	1536e1e9-18cf-4bd2-b71e-08afc892474c	Carlos Lopez	Software Engineer	office	2	84	9.05	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
e84eda37-2a75-4c2a-aeaf-83cd3c8bcb3c	1536e1e9-18cf-4bd2-b71e-08afc892474c	Maria Garcia	Senior Engineer	office	1	82	8.54	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
efc4fe9b-68d1-4670-bd34-7cd69c4d1b9a	1536e1e9-18cf-4bd2-b71e-08afc892474c	Anna Kowalski	Lead Engineer	office	0	81	8.95	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
78b1f9fc-914a-4302-a048-928ced95ba76	1536e1e9-18cf-4bd2-b71e-08afc892474c	David Wilson	Test Engineer	office	0	95	9.44	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
3ffda4ac-1223-46d6-899a-012fe2116d88	1536e1e9-18cf-4bd2-b71e-08afc892474c	Lucia Rossi	Systems Engineer	office	1	83	8.29	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
8031d18d-3bb9-4ffc-b952-64eb2aa3c2c9	1536e1e9-18cf-4bd2-b71e-08afc892474c	Sarah Johnson	Software Engineer	office	1	88	9.47	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
9c5524c5-dd9a-4e85-8c32-9cb720c59efc	1536e1e9-18cf-4bd2-b71e-08afc892474c	Lisa Chen	Senior Engineer	office	1	98	8.54	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
7bad6641-f963-4ab7-9d71-3d42eb7b3329	0d6189f5-eb95-4e2c-8427-8c2f8cdd5f3f	Carlos Lopez	Software Engineer	office	1	98	8.02	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
99935dd8-f892-4912-91ee-e04ed52ce617	0d6189f5-eb95-4e2c-8427-8c2f8cdd5f3f	Maria Garcia	Senior Engineer	office	2	97	8.46	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
8802d592-dbb6-4817-97d4-730f460c3996	0d6189f5-eb95-4e2c-8427-8c2f8cdd5f3f	Anna Kowalski	Lead Engineer	office	1	98	9.60	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
d05dc97c-bacb-4254-b744-8624fb30acc4	0d6189f5-eb95-4e2c-8427-8c2f8cdd5f3f	David Wilson	Test Engineer	office	1	87	8.69	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
1827e643-c36c-4367-833c-b799e4936c68	0d6189f5-eb95-4e2c-8427-8c2f8cdd5f3f	Lucia Rossi	Systems Engineer	office	1	93	8.09	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
fd5ab71b-9a02-4fb3-8cb4-73e6b100eb25	0d6189f5-eb95-4e2c-8427-8c2f8cdd5f3f	Sarah Johnson	Software Engineer	office	0	83	9.05	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
cc380ea9-448e-4420-81f0-8f573513927e	0d6189f5-eb95-4e2c-8427-8c2f8cdd5f3f	Lisa Chen	Senior Engineer	office	1	99	9.94	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
d6251dfe-0df1-4109-be35-dd616bbbfe31	e94fe6de-bfe9-40ca-bafc-08a89d8c303b	Carlos Lopez	Software Engineer	office	0	94	9.96	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
064b076b-f0a7-416a-a912-087affb982b7	e94fe6de-bfe9-40ca-bafc-08a89d8c303b	Maria Garcia	Senior Engineer	office	0	88	8.90	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
1031e79a-0c41-465e-9589-690fd83dd188	e94fe6de-bfe9-40ca-bafc-08a89d8c303b	Anna Kowalski	Lead Engineer	office	2	86	9.58	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
f83529ea-e6a5-4e05-a8a1-9ef64f6ed1c4	e94fe6de-bfe9-40ca-bafc-08a89d8c303b	David Wilson	Test Engineer	office	1	98	9.05	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
774b7f12-94ec-47e0-a956-c31da57f0eb8	e94fe6de-bfe9-40ca-bafc-08a89d8c303b	Lucia Rossi	Systems Engineer	office	2	92	9.59	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
67372c6c-cd45-42b8-ac65-46b12f7de3f7	e94fe6de-bfe9-40ca-bafc-08a89d8c303b	Sarah Johnson	Software Engineer	office	1	86	8.31	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
5c193186-05f3-4efe-9060-688dce1b427f	e94fe6de-bfe9-40ca-bafc-08a89d8c303b	Lisa Chen	Senior Engineer	office	0	81	8.55	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
e3d703e8-694c-45a3-95af-d2d52b080c73	e169f637-e5c2-40cf-aa06-6092c926c37d	Carlos Lopez	Software Engineer	office	2	96	9.09	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
fcedb3b1-de5a-4e25-bcea-bf75eb193d7e	e169f637-e5c2-40cf-aa06-6092c926c37d	Maria Garcia	Senior Engineer	office	0	80	9.22	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
91d76db0-6b62-452b-a9b7-b756c5dcb261	e169f637-e5c2-40cf-aa06-6092c926c37d	Anna Kowalski	Lead Engineer	office	2	91	9.81	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
7f90311a-0c5c-4590-a1b1-e8f8a0c7a973	e169f637-e5c2-40cf-aa06-6092c926c37d	David Wilson	Test Engineer	office	2	84	9.67	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
6960822b-e043-4c6c-97e0-dd38b91e0bf3	e169f637-e5c2-40cf-aa06-6092c926c37d	Lucia Rossi	Systems Engineer	office	1	92	8.02	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
5997bd3b-d531-41b8-8d34-8f3241fcb24f	e169f637-e5c2-40cf-aa06-6092c926c37d	Sarah Johnson	Software Engineer	office	1	99	8.85	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
a818c11a-1d00-4a70-b550-74e51816d571	e169f637-e5c2-40cf-aa06-6092c926c37d	Lisa Chen	Senior Engineer	office	1	86	9.44	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	\N
70fd21a9-74ea-48b2-bd4c-b37e1d27bf42	fdc2729d-c00e-4d24-8bdc-1678504d0e18	Erik Andersson	Systems Engineer	office	1	97	8.94	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
417de820-725b-4612-8183-e62f712c21ca	fdc2729d-c00e-4d24-8bdc-1678504d0e18	Carlos Lopez	Software Engineer	office	1	86	8.23	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
91d8124a-df29-4279-95ab-57dbc0e2610b	fdc2729d-c00e-4d24-8bdc-1678504d0e18	Hans Mueller	Senior Engineer	office	1	81	9.78	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
1f75e0ab-67fe-479d-9173-12e63f391657	fdc2729d-c00e-4d24-8bdc-1678504d0e18	Anna Kowalski	Lead Engineer	office	2	97	8.06	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
a376b55a-e91f-47a7-8503-cce251f2e0ad	fdc2729d-c00e-4d24-8bdc-1678504d0e18	Lisa Chen	Test Engineer	office	2	85	9.79	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
89abd712-952b-45d5-8714-e9441275b047	fdc2729d-c00e-4d24-8bdc-1678504d0e18	David Wilson	Systems Engineer	office	1	95	8.93	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
64cbd20a-95dd-44e2-990a-e550bb9bbe2f	fdc2729d-c00e-4d24-8bdc-1678504d0e18	Michael Brown	Software Engineer	office	1	86	9.04	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
9a24af3d-b363-42ed-a458-428853028821	fdc2729d-c00e-4d24-8bdc-1678504d0e18	Pierre Martin	Senior Engineer	office	0	94	8.66	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
dbdeb94b-db90-4c37-9827-897bd53b2614	1edc0ebe-1b19-40f0-a090-71130b445eb2	Erik Andersson	Systems Engineer	office	2	86	8.44	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
973295b6-594f-4e7b-846d-10406fb7b6c7	1edc0ebe-1b19-40f0-a090-71130b445eb2	Carlos Lopez	Software Engineer	office	1	83	9.05	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
81120c4b-c7c6-4ebf-b21a-35d1d579be6b	1edc0ebe-1b19-40f0-a090-71130b445eb2	Hans Mueller	Senior Engineer	office	1	85	9.78	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
1fbf8c1b-4979-4fa9-8b48-1366bd8a9832	1edc0ebe-1b19-40f0-a090-71130b445eb2	Anna Kowalski	Lead Engineer	office	0	85	9.24	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
fbdb3c20-8e1f-4f49-8f0d-f9b1adf0de9d	1edc0ebe-1b19-40f0-a090-71130b445eb2	Lisa Chen	Test Engineer	office	1	93	8.84	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
856d31b8-dc9e-408f-b862-b52f104b290e	1edc0ebe-1b19-40f0-a090-71130b445eb2	David Wilson	Systems Engineer	office	0	90	8.24	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
e83eff2b-806d-4761-956e-2cb9188086d6	1edc0ebe-1b19-40f0-a090-71130b445eb2	Michael Brown	Software Engineer	office	1	98	8.49	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
c3d287ab-3d38-4c89-b0e9-702ea880ed0a	1edc0ebe-1b19-40f0-a090-71130b445eb2	Pierre Martin	Senior Engineer	office	1	91	8.91	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
c7e1bec5-64fb-45ab-b0b4-b819ce18bdda	b4b12bc8-2e9f-48e0-8dc6-9e83feaef3a2	Erik Andersson	Systems Engineer	office	1	85	9.14	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
26b136f3-f3f7-41ca-a9a2-bf94b30d2c4c	b4b12bc8-2e9f-48e0-8dc6-9e83feaef3a2	Carlos Lopez	Software Engineer	office	2	88	8.13	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
4f53f7cf-dcf8-43f7-951b-46b6667a7c7e	b4b12bc8-2e9f-48e0-8dc6-9e83feaef3a2	Hans Mueller	Senior Engineer	office	0	81	9.51	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
368c0fb1-8330-4cb4-a210-69e9e9710724	b4b12bc8-2e9f-48e0-8dc6-9e83feaef3a2	Anna Kowalski	Lead Engineer	office	0	89	9.48	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
061fa426-f911-4558-a133-db1572ff698d	b4b12bc8-2e9f-48e0-8dc6-9e83feaef3a2	Lisa Chen	Test Engineer	office	1	97	8.63	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
f9c9cae3-8c6b-4db6-969e-fe23411397a6	b4b12bc8-2e9f-48e0-8dc6-9e83feaef3a2	David Wilson	Systems Engineer	office	2	98	8.32	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
0bf262d7-38c6-44e2-8a5e-23feb3fdc2fc	b4b12bc8-2e9f-48e0-8dc6-9e83feaef3a2	Michael Brown	Software Engineer	office	2	82	9.09	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
307866a6-dea9-4774-9816-fbc362da47d3	b4b12bc8-2e9f-48e0-8dc6-9e83feaef3a2	Pierre Martin	Senior Engineer	office	0	84	8.06	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
7944be96-ec11-476d-b92c-1369a16da455	dc01b3ae-be8e-49e6-9a1a-db720c5aa5c1	Erik Andersson	Systems Engineer	office	2	94	10.00	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
136d079a-f863-4827-aa7a-a1b821d52e77	dc01b3ae-be8e-49e6-9a1a-db720c5aa5c1	Carlos Lopez	Software Engineer	office	1	88	9.79	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
f76e5670-9419-4b03-826b-ddfe808b928e	dc01b3ae-be8e-49e6-9a1a-db720c5aa5c1	Hans Mueller	Senior Engineer	office	2	91	8.20	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
6926d7b6-a087-4655-ada1-085f2c584555	dc01b3ae-be8e-49e6-9a1a-db720c5aa5c1	Anna Kowalski	Lead Engineer	office	0	89	8.32	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
286d6770-d1bb-4046-9c8d-8349fed58f6e	dc01b3ae-be8e-49e6-9a1a-db720c5aa5c1	Lisa Chen	Test Engineer	office	1	86	8.35	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
569fa3ab-8743-48dd-a5cc-5bbc552d59a2	dc01b3ae-be8e-49e6-9a1a-db720c5aa5c1	David Wilson	Systems Engineer	office	1	80	9.38	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
0c42eab4-6dde-48a2-915b-de6ce64f7e95	dc01b3ae-be8e-49e6-9a1a-db720c5aa5c1	Michael Brown	Software Engineer	office	0	84	8.84	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
fe9c732e-e191-43e7-909e-57892d8f7379	dc01b3ae-be8e-49e6-9a1a-db720c5aa5c1	Pierre Martin	Senior Engineer	office	2	81	9.31	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	\N
02dfce81-a3e6-471b-8a0f-d42d5769543b	2ab1941a-a28c-4ec8-9432-792e25dbddca	Erik Andersson	Test Engineer	office	2	90	9.74	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	\N
d7dd30ce-48af-403f-a2c9-0a30efa5d52e	2ab1941a-a28c-4ec8-9432-792e25dbddca	Anna Kowalski	Systems Engineer	office	0	81	9.89	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	\N
23523b9f-5ed2-4905-a010-4eafb1a9a8de	2ab1941a-a28c-4ec8-9432-792e25dbddca	Hans Mueller	Software Engineer	office	1	96	9.39	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	\N
fa95f40a-72a7-4de7-bf67-fbeb0056c9cd	2ab1941a-a28c-4ec8-9432-792e25dbddca	Michael Brown	Senior Engineer	office	0	98	8.05	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	\N
fc6a2574-3353-4df2-b2ba-9f2ae45f04b0	f46a44da-fc66-44c3-980c-4d91ae7212e5	Erik Andersson	Test Engineer	office	1	91	8.64	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	\N
a7b61354-8163-45ec-bb62-5c97ffc47677	f46a44da-fc66-44c3-980c-4d91ae7212e5	Anna Kowalski	Systems Engineer	office	2	91	8.86	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	\N
c249bef1-6c9e-4603-b8ff-f1e3ddb2afe3	f46a44da-fc66-44c3-980c-4d91ae7212e5	Hans Mueller	Software Engineer	office	1	93	8.08	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	\N
17efc862-6ab6-404a-b6d2-d16b169bfd66	f46a44da-fc66-44c3-980c-4d91ae7212e5	Michael Brown	Senior Engineer	office	1	81	9.14	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	\N
51964c79-688f-4c80-810f-f2bf0af14f5e	60408989-038e-4d69-94b8-d9a7d3adfcd9	Erik Andersson	Test Engineer	office	2	83	8.85	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	\N
5f255ff4-4af3-4c1d-8390-9b7b2e001d25	60408989-038e-4d69-94b8-d9a7d3adfcd9	Anna Kowalski	Systems Engineer	office	1	83	9.58	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	\N
80a5a6ed-b4fa-4ae2-905f-ad8284bf6896	60408989-038e-4d69-94b8-d9a7d3adfcd9	Hans Mueller	Software Engineer	office	1	83	9.71	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	\N
1cada5db-8ccb-46c3-ae7d-6474eab600c2	60408989-038e-4d69-94b8-d9a7d3adfcd9	Michael Brown	Senior Engineer	office	1	99	8.89	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	\N
4388f3a9-ca3c-4a23-972a-cbcdb0eaae7b	6552e261-c148-4073-b5e1-4b304d161c1e	Erik Andersson	Test Engineer	office	1	89	8.84	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	\N
8f266e55-4f50-41e7-894f-09237b8b3dd2	6552e261-c148-4073-b5e1-4b304d161c1e	Anna Kowalski	Systems Engineer	office	2	97	8.17	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	\N
3d19ae84-6a14-416f-a40c-a72a1cc0409d	6552e261-c148-4073-b5e1-4b304d161c1e	Hans Mueller	Software Engineer	office	0	84	8.50	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	\N
34439472-6ad5-4445-a451-789bb909f2ec	6552e261-c148-4073-b5e1-4b304d161c1e	Michael Brown	Senior Engineer	office	2	82	8.87	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	\N
104a03f9-ea56-410d-8587-662dcd4696ff	2c91f456-ef38-473a-aa01-21e83295d6b9	Pierre Martin	Systems Engineer	office	1	92	8.62	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	83d96bd1-ffcc-4824-85d7-fe5edb416b51	\N
abc41fb9-cf97-4d1c-b6bf-03dc431803e4	2c91f456-ef38-473a-aa01-21e83295d6b9	Hans Mueller	Software Engineer	office	1	80	9.48	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	83d96bd1-ffcc-4824-85d7-fe5edb416b51	\N
edf33b24-cc31-46d9-baad-9b9a4c89d1f5	2c91f456-ef38-473a-aa01-21e83295d6b9	Michael Brown	Senior Engineer	office	1	99	8.29	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	83d96bd1-ffcc-4824-85d7-fe5edb416b51	\N
00eb853a-66fd-47ee-b9ba-9486ae07596f	3bcad6a5-6363-403a-b0e7-8aeffe8e4479	Pierre Martin	Systems Engineer	office	0	90	9.31	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	83d96bd1-ffcc-4824-85d7-fe5edb416b51	\N
1616345a-0218-4c1e-bf57-c3d48d6f44dc	3bcad6a5-6363-403a-b0e7-8aeffe8e4479	Hans Mueller	Software Engineer	office	0	99	8.07	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	83d96bd1-ffcc-4824-85d7-fe5edb416b51	\N
2b2c65ff-0824-4544-9b53-4e2ab77c46f0	3bcad6a5-6363-403a-b0e7-8aeffe8e4479	Michael Brown	Senior Engineer	office	1	82	8.79	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	83d96bd1-ffcc-4824-85d7-fe5edb416b51	\N
0501b8ed-5f47-437d-8212-e843a023abee	5cbd4644-189e-4552-a00c-39196e295768	Pierre Martin	Systems Engineer	office	1	80	8.73	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	83d96bd1-ffcc-4824-85d7-fe5edb416b51	\N
28383c65-7739-43ac-9256-251d4875a11b	5cbd4644-189e-4552-a00c-39196e295768	Hans Mueller	Software Engineer	office	2	98	8.43	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	83d96bd1-ffcc-4824-85d7-fe5edb416b51	\N
718741f5-eddd-4349-84b3-080b3b438bc0	5cbd4644-189e-4552-a00c-39196e295768	Michael Brown	Senior Engineer	office	2	97	9.59	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	83d96bd1-ffcc-4824-85d7-fe5edb416b51	\N
eeedfc35-a279-4b1f-a3d0-12cbfabb28aa	66e29b08-ccc0-4f60-ad7f-f1fe20a45f61	Pierre Martin	Systems Engineer	office	1	93	8.66	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	83d96bd1-ffcc-4824-85d7-fe5edb416b51	\N
d80076e2-4dcf-4c2b-bae0-951b1a3c9b00	66e29b08-ccc0-4f60-ad7f-f1fe20a45f61	Hans Mueller	Software Engineer	office	1	91	8.89	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	83d96bd1-ffcc-4824-85d7-fe5edb416b51	\N
6d4b398c-72ab-4bc8-8952-6db2943d974a	66e29b08-ccc0-4f60-ad7f-f1fe20a45f61	Michael Brown	Senior Engineer	office	2	86	8.48	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:07:07.086395+00	2025-09-21 06:07:07.086395+00	\N	\N	83d96bd1-ffcc-4824-85d7-fe5edb416b51	\N
\.


--
-- Data for Name: team_capacity_settings; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.team_capacity_settings (id, project_id, iteration_basis, work_week, office_weight, wfh_weight, hybrid_weight, created_by, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: team_definitions; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.team_definitions (id, team_id, stakeholder_id, default_availability_percent, default_leaves, created_by, created_at, updated_at) FROM stdin;
39b2abb1-7588-4aa7-9a53-0215c4c0de20	e16ee4af-6ddd-4d89-9a06-3705dbc16cb7	2bd737ef-1518-4965-980f-40aa4aaec5d1	100	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 06:15:14.401274+00	2025-08-30 06:15:14.401274+00
07f9cd5d-edf9-4b14-a84b-acf0f5504f2c	e16ee4af-6ddd-4d89-9a06-3705dbc16cb7	4cb39d75-47c6-46a9-9a15-4db8e1bca73c	100	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 06:15:14.401274+00	2025-08-30 06:15:14.401274+00
be53a233-0617-42e5-b256-4ecb07b1ce47	e16ee4af-6ddd-4d89-9a06-3705dbc16cb7	98b27245-a57e-4def-9fd3-bb7373ffd67c	100	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 06:15:14.401274+00	2025-08-30 06:15:14.401274+00
0dd4215a-2c92-4ef3-b801-8a002ba5835d	e16ee4af-6ddd-4d89-9a06-3705dbc16cb7	9e8ba70d-d542-4004-83d1-fcd235b58458	100	0	6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-08-30 06:15:14.401274+00	2025-08-30 06:15:14.401274+00
\.


--
-- Data for Name: team_members; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.team_members (id, team_id, display_name, role, email, work_mode, created_at, updated_at) FROM stdin;
8d2a5e4a-e894-4738-a1f8-5e961b625d02	07ea9f17-799d-4d5d-8253-628430df4e91	Maria Garcia	Senior Engineer	maria.garcia@airbus.com	office	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
ddff7a47-4f72-4a64-ad84-e7007fbab785	07ea9f17-799d-4d5d-8253-628430df4e91	Jean Dupont	Software Engineer	jean.dupont@airbus.com	office	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
8d3e4c23-8990-4e80-b3fb-c34ca8b8db36	07ea9f17-799d-4d5d-8253-628430df4e91	Lucia Rossi	Systems Engineer	lucia.rossi@airbus.com	hybrid	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
c876b4dd-c9d3-4c28-a4e9-2af120639144	07ea9f17-799d-4d5d-8253-628430df4e91	Anna Kowalski	Test Engineer	anna.kowalski@airbus.com	hybrid	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
3e75647c-23bf-444a-9105-0608e01f73f3	07ea9f17-799d-4d5d-8253-628430df4e91	Hans Mueller	Lead Engineer	hans.mueller@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
4cd9e346-7c03-4f77-aece-91dde1a7d3a2	6b145d16-fed5-498f-9f70-52c81707a6b7	David Wilson	Senior Engineer	david.wilson@airbus.com	office	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
7b5d2c59-0e71-42c8-80fd-031f1d073fb5	6b145d16-fed5-498f-9f70-52c81707a6b7	Jean Dupont	Software Engineer	jean.dupont@airbus.com	office	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
c2cc3243-d04a-4297-9328-5fa955cc745a	6b145d16-fed5-498f-9f70-52c81707a6b7	Michael Brown	Systems Engineer	michael.brown@airbus.com	hybrid	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
adedb1fc-ea33-482e-9609-a4d0061ca324	6b145d16-fed5-498f-9f70-52c81707a6b7	Carlos Lopez	Test Engineer	carlos.lopez@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
72f9a4d0-4c98-4526-8f13-1d26c14cec7c	6b145d16-fed5-498f-9f70-52c81707a6b7	Sarah Johnson	Lead Engineer	sarah.johnson@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
7d8e1e3e-e118-46f0-b934-a0605ad032e0	6b145d16-fed5-498f-9f70-52c81707a6b7	Lisa Chen	Senior Engineer	lisa.chen@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
b1fb8b0b-9d2a-4957-8eb1-580fd802f449	6b145d16-fed5-498f-9f70-52c81707a6b7	Hans Mueller	Software Engineer	hans.mueller@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
92c1299d-4948-4196-8245-4262a553c352	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	Michael Brown	Senior Engineer	michael.brown@airbus.com	hybrid	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
54478f17-a351-41b0-bf2f-57f141633b1a	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	Hans Mueller	Software Engineer	hans.mueller@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
222be352-986d-45db-bbef-2d3b38b6fe80	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	Anna Kowalski	Systems Engineer	anna.kowalski@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
f7e2067b-4415-4e1e-bd00-8e12740dc594	7d1f7512-7f32-4c44-a3d6-bd3e506b8def	Erik Andersson	Test Engineer	erik.andersson@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
393ef4e4-f284-4caf-9731-9a1b2901bb30	83d96bd1-ffcc-4824-85d7-fe5edb416b51	Michael Brown	Senior Engineer	michael.brown@airbus.com	office	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
b37d5110-88a9-4a27-a8a1-7696ac1020fe	83d96bd1-ffcc-4824-85d7-fe5edb416b51	Hans Mueller	Software Engineer	hans.mueller@airbus.com	hybrid	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
d6f9c1dd-1e32-4c71-a4d5-84afe3f2a465	83d96bd1-ffcc-4824-85d7-fe5edb416b51	Pierre Martin	Systems Engineer	pierre.martin@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
cc4bd832-03a7-47b1-8646-c6d8ddf44f2d	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	Lisa Chen	Senior Engineer	lisa.chen@airbus.com	office	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
90acb880-b882-4401-b9e9-231887337305	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	Sarah Johnson	Software Engineer	sarah.johnson@airbus.com	office	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
6a4132f5-580f-4301-abd7-bf26e15d6f31	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	Lucia Rossi	Systems Engineer	lucia.rossi@airbus.com	office	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
6bb4ac2c-d15d-4e92-b870-538b4296b617	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	David Wilson	Test Engineer	david.wilson@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
0834b389-fb76-466e-97e0-2dd06505457e	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	Anna Kowalski	Lead Engineer	anna.kowalski@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
0758660d-8338-42c2-9988-ca381cfdfb6a	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	Maria Garcia	Senior Engineer	maria.garcia@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
fc4ac009-84cf-4826-8e8c-9bd4b43f7b2f	d51eba5d-b9be-4127-ae0b-b17fdf403e8e	Carlos Lopez	Software Engineer	carlos.lopez@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
cd97dd9d-ce56-403e-88af-6ecb7c3728be	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	Pierre Martin	Senior Engineer	pierre.martin@airbus.com	office	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
57977e04-510b-4697-a374-5be8e1c551d8	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	Michael Brown	Software Engineer	michael.brown@airbus.com	hybrid	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
5591780d-2d5d-4c09-9f3b-2b31415e68c6	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	David Wilson	Systems Engineer	david.wilson@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
f1e2c3e4-0178-4944-b04f-e87ae1be70f1	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	Lisa Chen	Test Engineer	lisa.chen@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
e2f2fd71-7036-4834-a779-cff63e184624	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	Anna Kowalski	Lead Engineer	anna.kowalski@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
d81ac68c-ece3-4eb1-b22c-5dc5e5da81e6	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	Hans Mueller	Senior Engineer	hans.mueller@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
df62dc44-9ab4-4a10-b716-cbcaa6c70a0b	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	Carlos Lopez	Software Engineer	carlos.lopez@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
a188570f-7dda-457c-a241-33feae1a68d7	e229c34c-6e82-493b-9c7b-bbdc1b0585a1	Erik Andersson	Systems Engineer	erik.andersson@airbus.com	remote	2025-09-21 06:06:38.609389+00	2025-09-21 06:06:38.609389+00
acad599c-0eae-4a98-9050-45d8616f85b4	334279cb-550f-47d4-b822-c49f224c117a	Guy	Architect		office	2025-09-23 05:40:41.230385+00	2025-09-23 05:40:41.230385+00
d03eeb1e-5fec-48d4-98f8-b3ac491d1e6c	334279cb-550f-47d4-b822-c49f224c117a	Hocine	Architect		office	2025-09-23 05:40:41.543734+00	2025-09-23 05:40:41.543734+00
f5b34bda-7d29-45ee-aeb1-de9fc375e054	334279cb-550f-47d4-b822-c49f224c117a	Ren	Architect		office	2025-09-23 05:40:41.824081+00	2025-09-23 05:40:41.824081+00
83dddd0d-2166-4eff-a670-3bf651eee8da	334279cb-550f-47d4-b822-c49f224c117a	Jean Pierre	PM		office	2025-09-23 05:40:42.102445+00	2025-09-23 05:40:42.102445+00
669fbc1b-7f96-482f-8287-fac84b71f313	334279cb-550f-47d4-b822-c49f224c117a	Fabien	Architect		office	2025-09-23 05:40:42.388175+00	2025-09-23 05:40:42.388175+00
2757195a-3b23-472d-8d4b-6aafd6c2b822	334279cb-550f-47d4-b822-c49f224c117a	Prateek	SR Lead		office	2025-09-23 05:40:42.667387+00	2025-09-23 05:40:42.667387+00
992fca45-7107-4acf-af86-6efcc0679c5a	334279cb-550f-47d4-b822-c49f224c117a	Nareindra	Developer		office	2025-09-23 05:40:42.948989+00	2025-09-23 05:40:42.948989+00
\.


--
-- Data for Name: teams; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.teams (id, project_id, name, description, created_by, created_at, updated_at) FROM stdin;
07ea9f17-799d-4d5d-8253-628430df4e91	c5a12a04-b019-48d2-98dd-5e0c7abe46d2	Avionics Development Team	Specialized team for avionics systems development and certification	30a8c6dc-f0a5-4550-98a7-248c5ba6132a	2025-09-21 06:06:35.3423+00	2025-09-21 06:06:35.3423+00
6b145d16-fed5-498f-9f70-52c81707a6b7	d2a6c265-e546-4cbf-a3c1-d41641eae9ee	AI/ML Engineering Team	Cross-functional team combining AI/ML expertise with aircraft maintenance knowledge	9fa7e715-a5c7-413d-8ded-d90bc377ed78	2025-09-21 06:06:35.3423+00	2025-09-21 06:06:35.3423+00
d51eba5d-b9be-4127-ae0b-b17fdf403e8e	fa7d1d5e-9bda-4647-8e67-6d6be57fd558	Helicopter Safety Team	Safety engineers and certification specialists for helicopter systems	2315f0d1-d6ab-4adc-8139-df02baaf2a51	2025-09-21 06:06:35.3423+00	2025-09-21 06:06:35.3423+00
e229c34c-6e82-493b-9c7b-bbdc1b0585a1	25ba5197-10fc-4ad6-9c50-453a171c9e58	Defense Systems Team	Defense and security specialists for satellite communication systems	fc1f66ac-e329-4e53-9dc3-acd8246d085b	2025-09-21 06:06:35.3423+00	2025-09-21 06:06:35.3423+00
7d1f7512-7f32-4c44-a3d6-bd3e506b8def	df4a2bef-087b-49ad-9513-59d5714d1f34	Space Mission Support Team	Space systems engineers and mission control specialists	2e11a1d3-59bd-459b-9b40-3894af73d981	2025-09-21 06:06:35.3423+00	2025-09-21 06:06:35.3423+00
83d96bd1-ffcc-4824-85d7-fe5edb416b51	c6e97940-2466-419e-8bcd-3bad66159288	Digital Factory Team	Industry 4.0 specialists and manufacturing engineers	568c7ca9-fcad-4d24-9754-bc9bb994c462	2025-09-21 06:06:35.3423+00	2025-09-21 06:06:35.3423+00
334279cb-550f-47d4-b822-c49f224c117a	6299037b-2bc3-4e30-9ed6-23b0efed7bda	Deva		6dc39f1e-2af3-4b78-8488-317d90f4f538	2025-09-23 05:40:40.907299+00	2025-09-23 05:40:40.907299+00
\.


--
-- Data for Name: user_roles; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.user_roles (id, user_id, role, assigned_at) FROM stdin;
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.users (id, email, password_hash, role, created_at, updated_at) FROM stdin;
831a1496-7241-4b2f-af73-a98046a68f23	jean.dupont@airbus.com	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	admin	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
30a8c6dc-f0a5-4550-98a7-248c5ba6132a	maria.garcia@airbus.com	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	project_coordinator	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
9fa7e715-a5c7-413d-8ded-d90bc377ed78	hans.mueller@airbus.com	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	project_coordinator	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
2315f0d1-d6ab-4adc-8139-df02baaf2a51	sarah.johnson@airbus.com	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	user	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
fc1f66ac-e329-4e53-9dc3-acd8246d085b	pierre.martin@airbus.com	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	user	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
2e11a1d3-59bd-459b-9b40-3894af73d981	anna.kowalski@airbus.com	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	user	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
568c7ca9-fcad-4d24-9754-bc9bb994c462	michael.brown@airbus.com	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	user	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
db6b9855-b37c-47df-ad7d-cd82777866fa	lucia.rossi@airbus.com	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	user	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
8a9937ff-9b8e-4417-9c9f-f85893d59ed7	erik.andersson@airbus.com	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	user	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
50c0c920-6f52-4090-9eff-f9c160f0f99e	carlos.lopez@airbus.com	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	user	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
af4233eb-dc29-4067-872a-98be14d610fc	lisa.chen@airbus.com	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	user	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
bc988474-2ec3-46bd-ba36-db70c8c84293	david.wilson@airbus.com	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	user	2025-09-21 06:04:30.981227+00	2025-09-21 06:04:30.981227+00
6dc39f1e-2af3-4b78-8488-317d90f4f538	ms861000@gmail.com	$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi	user	2025-09-21 06:12:06.85188+00	2025-09-21 06:12:06.85188+00
987eb9cd-4dd8-4770-a394-b441e0b3ea17	a@b.com	$2b$10$/H8CL8bByToy4yhFqNkeC.XLBMGQM2GhzRfXnI2Nh81j3mq5Ew1Ou	user	2025-09-22 08:30:41.105+00	2025-09-22 08:30:41.105+00
28216705-e0de-490b-84cb-f0e8d300f0be	test.newuser@example.com	$2b$10$KRM7DmPn/1FejtaXIiqbPuk.HCNM1ssabAuoqt5d9uTWhpyi3hak2	user	2025-09-22 08:35:06.857+00	2025-09-22 08:35:06.857+00
921798c4-86c6-448f-8b6f-0d6c2acc910c	b@c.com	$2b$10$AYPpQdZl2inv/8DOzr1wIO916SuxPk4JyEtjgoBtvyv93Q6F7tvIe	user	2025-09-22 08:39:18.782+00	2025-09-22 08:39:18.782+00
88a87974-f258-4a16-91ef-d98ed1b805b6	s@s.com	$2b$10$bJ/lQIbPeJhnefMGcdEbP.m7hvf7ogROqFCDVrdzkHo3uHF3goZNa	user	2025-09-23 04:47:45.716+00	2025-09-23 04:47:45.716+00
1058279c-43c9-47ae-be4a-465fadb98111	sagar@sharma.com	$2b$10$FnWxp1/ToVCt.FFSWcPVpe0r0xf6wEAxMS0J153Z8n3WNCrTSJjeO	project_coordinator	2025-09-23 05:09:08.173+00	2025-09-23 05:09:08.173+00
3fedd1a9-9e84-4b7e-a484-9bd625bafb42	rudransh@gmail.com	$2b$10$QhbBXuBYeQmW/04Sc.ugaOeAhLyqMRewzbBBVDtXW9N9nkl95BRrS	project_coordinator	2025-09-25 05:41:45.784+00	2025-09-25 05:41:45.784+00
\.


--
-- Data for Name: verification_results; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.verification_results (id, job_id, schema_name, table_name, expected_count, actual_count, verified, created_at) FROM stdin;
\.


--
-- Data for Name: weekly_availability; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.weekly_availability (id, iteration_id, iteration_week_id, team_member_id, availability_percent, leaves, calculated_days_present, calculated_days_total, effective_capacity, notes, created_at, updated_at) FROM stdin;
52f2c9a3-099e-4bba-8a6b-bce6c622b080	a6b278c0-0c15-4989-a44e-aa7846749324	51d80c8e-7411-4d29-90a7-3210ee434349	8d2a5e4a-e894-4738-a1f8-5e961b625d02	33	0	2	5	5.00	\N	2025-09-22 08:28:39.341233+00	2025-09-22 08:28:39.341233+00
e6953820-0cb4-476d-8bd2-e0a0dd5f039a	a6b278c0-0c15-4989-a44e-aa7846749324	51d80c8e-7411-4d29-90a7-3210ee434349	ddff7a47-4f72-4a64-ad84-e7007fbab785	100	0	5	5	5.00	\N	2025-09-22 08:28:39.423753+00	2025-09-22 08:28:39.423753+00
63d83898-6fc5-42ca-85da-0139ce79db4a	a6b278c0-0c15-4989-a44e-aa7846749324	51d80c8e-7411-4d29-90a7-3210ee434349	8d3e4c23-8990-4e80-b3fb-c34ca8b8db36	100	0	5	5	5.00	\N	2025-09-22 08:28:39.492874+00	2025-09-22 08:28:39.492874+00
b435ee5b-b8f2-45f9-8555-39af504e9b06	a6b278c0-0c15-4989-a44e-aa7846749324	51d80c8e-7411-4d29-90a7-3210ee434349	c876b4dd-c9d3-4c28-a4e9-2af120639144	100	0	5	5	5.00	\N	2025-09-22 08:28:39.557217+00	2025-09-22 08:28:39.557217+00
7fb749b5-1631-44d4-9821-e3fc26ecdf50	a6b278c0-0c15-4989-a44e-aa7846749324	51d80c8e-7411-4d29-90a7-3210ee434349	3e75647c-23bf-444a-9105-0608e01f73f3	100	0	5	5	5.00	\N	2025-09-22 08:28:39.623112+00	2025-09-22 08:28:39.623112+00
5389236c-5511-4c1b-a280-b6d911584781	f49577d2-1357-4a71-8594-0012a6973db5	24b82553-8293-4bb5-a931-a95696a3ee9d	acad599c-0eae-4a98-9050-45d8616f85b4	80	0	4	5	5.00	\N	2025-09-23 05:42:43.281934+00	2025-09-23 05:42:43.281934+00
13073ae5-4cc1-4d58-9efa-152079a2cc00	f49577d2-1357-4a71-8594-0012a6973db5	2351168a-128b-47ac-8185-bdb237e31ea4	acad599c-0eae-4a98-9050-45d8616f85b4	100	0	5	5	5.00	\N	2025-09-23 05:42:43.365653+00	2025-09-23 05:42:43.365653+00
0c6c36b9-a6f2-486d-9d6f-68d3e65a4d8d	f49577d2-1357-4a71-8594-0012a6973db5	6f18b375-bc42-44b2-bdb3-9e9f327dcb4b	acad599c-0eae-4a98-9050-45d8616f85b4	100	0	5	5	5.00	\N	2025-09-23 05:42:43.431838+00	2025-09-23 05:42:43.431838+00
1e2ba369-5730-47c3-9126-320aa5a85290	f49577d2-1357-4a71-8594-0012a6973db5	907bff06-3a6a-47d6-98ab-f219235d9f06	acad599c-0eae-4a98-9050-45d8616f85b4	100	0	5	5	5.00	\N	2025-09-23 05:42:43.497968+00	2025-09-23 05:42:43.497968+00
60cd91cf-e1e3-463b-b007-62299cdd4a93	f49577d2-1357-4a71-8594-0012a6973db5	24b82553-8293-4bb5-a931-a95696a3ee9d	d03eeb1e-5fec-48d4-98f8-b3ac491d1e6c	100	0	5	5	5.00	\N	2025-09-23 05:42:43.563183+00	2025-09-23 05:42:43.563183+00
7cb25772-eb1b-46e9-8383-e738f4b05f3f	f49577d2-1357-4a71-8594-0012a6973db5	2351168a-128b-47ac-8185-bdb237e31ea4	d03eeb1e-5fec-48d4-98f8-b3ac491d1e6c	100	0	5	5	5.00	\N	2025-09-23 05:42:43.629771+00	2025-09-23 05:42:43.629771+00
90b2afb6-fab2-4391-8ea0-cd2e369396f0	f49577d2-1357-4a71-8594-0012a6973db5	6f18b375-bc42-44b2-bdb3-9e9f327dcb4b	d03eeb1e-5fec-48d4-98f8-b3ac491d1e6c	100	0	5	5	5.00	\N	2025-09-23 05:42:43.695734+00	2025-09-23 05:42:43.695734+00
bd71b99e-6374-4f6b-9cff-44785ddba29c	f49577d2-1357-4a71-8594-0012a6973db5	907bff06-3a6a-47d6-98ab-f219235d9f06	d03eeb1e-5fec-48d4-98f8-b3ac491d1e6c	100	0	5	5	5.00	\N	2025-09-23 05:42:43.761892+00	2025-09-23 05:42:43.761892+00
2d012cb8-72f1-4d17-8a0f-2b997d013a23	f49577d2-1357-4a71-8594-0012a6973db5	24b82553-8293-4bb5-a931-a95696a3ee9d	f5b34bda-7d29-45ee-aeb1-de9fc375e054	100	0	5	5	5.00	\N	2025-09-23 05:42:43.828563+00	2025-09-23 05:42:43.828563+00
a045141c-e13a-44fd-8808-bc0fbd91a30a	f49577d2-1357-4a71-8594-0012a6973db5	2351168a-128b-47ac-8185-bdb237e31ea4	f5b34bda-7d29-45ee-aeb1-de9fc375e054	100	0	5	5	5.00	\N	2025-09-23 05:42:43.897049+00	2025-09-23 05:42:43.897049+00
25e6a565-666e-4b19-85f7-c2e7a9e04d49	f49577d2-1357-4a71-8594-0012a6973db5	6f18b375-bc42-44b2-bdb3-9e9f327dcb4b	f5b34bda-7d29-45ee-aeb1-de9fc375e054	100	0	5	5	5.00	\N	2025-09-23 05:42:43.963745+00	2025-09-23 05:42:43.963745+00
05f5458e-6eac-496b-937d-4e840f92894a	f49577d2-1357-4a71-8594-0012a6973db5	907bff06-3a6a-47d6-98ab-f219235d9f06	f5b34bda-7d29-45ee-aeb1-de9fc375e054	100	0	5	5	5.00	\N	2025-09-23 05:42:44.030007+00	2025-09-23 05:42:44.030007+00
170ad8a4-372a-4a89-b2f6-3705b3730fb7	f49577d2-1357-4a71-8594-0012a6973db5	24b82553-8293-4bb5-a931-a95696a3ee9d	83dddd0d-2166-4eff-a670-3bf651eee8da	100	0	5	5	5.00	\N	2025-09-23 05:42:44.095979+00	2025-09-23 05:42:44.095979+00
b6ca79af-4b9b-44ae-b49c-583322262c87	f49577d2-1357-4a71-8594-0012a6973db5	2351168a-128b-47ac-8185-bdb237e31ea4	83dddd0d-2166-4eff-a670-3bf651eee8da	100	0	5	5	5.00	\N	2025-09-23 05:42:44.163328+00	2025-09-23 05:42:44.163328+00
9308435c-9464-4f54-a972-a89894f92d06	f49577d2-1357-4a71-8594-0012a6973db5	6f18b375-bc42-44b2-bdb3-9e9f327dcb4b	83dddd0d-2166-4eff-a670-3bf651eee8da	100	0	5	5	5.00	\N	2025-09-23 05:42:44.230253+00	2025-09-23 05:42:44.230253+00
25a3a90f-d9e6-467f-9c1c-2282dc269a66	f49577d2-1357-4a71-8594-0012a6973db5	907bff06-3a6a-47d6-98ab-f219235d9f06	83dddd0d-2166-4eff-a670-3bf651eee8da	100	0	5	5	5.00	\N	2025-09-23 05:42:44.296836+00	2025-09-23 05:42:44.296836+00
8ab84897-7549-4d48-b457-60cd6fec3a3d	f49577d2-1357-4a71-8594-0012a6973db5	24b82553-8293-4bb5-a931-a95696a3ee9d	669fbc1b-7f96-482f-8287-fac84b71f313	100	0	5	5	5.00	\N	2025-09-23 05:42:44.363015+00	2025-09-23 05:42:44.363015+00
f489b6e3-cfc1-46a4-ba20-952417f4ddfe	f49577d2-1357-4a71-8594-0012a6973db5	2351168a-128b-47ac-8185-bdb237e31ea4	669fbc1b-7f96-482f-8287-fac84b71f313	100	0	5	5	5.00	\N	2025-09-23 05:42:44.429749+00	2025-09-23 05:42:44.429749+00
457b0c17-0d93-4b59-8eae-9af96d42de4b	f49577d2-1357-4a71-8594-0012a6973db5	6f18b375-bc42-44b2-bdb3-9e9f327dcb4b	669fbc1b-7f96-482f-8287-fac84b71f313	100	0	5	5	5.00	\N	2025-09-23 05:42:44.496029+00	2025-09-23 05:42:44.496029+00
88e1d74a-a020-4bfc-b100-335f39b0c8ff	f49577d2-1357-4a71-8594-0012a6973db5	907bff06-3a6a-47d6-98ab-f219235d9f06	669fbc1b-7f96-482f-8287-fac84b71f313	100	0	5	5	5.00	\N	2025-09-23 05:42:44.562459+00	2025-09-23 05:42:44.562459+00
938a291d-51b3-4ad2-9f90-6aa855c31046	f49577d2-1357-4a71-8594-0012a6973db5	24b82553-8293-4bb5-a931-a95696a3ee9d	2757195a-3b23-472d-8d4b-6aafd6c2b822	100	0	5	5	5.00	\N	2025-09-23 05:42:44.628565+00	2025-09-23 05:42:44.628565+00
a1a37c4c-623e-4afe-8889-17ce3a4ecc2b	f49577d2-1357-4a71-8594-0012a6973db5	2351168a-128b-47ac-8185-bdb237e31ea4	2757195a-3b23-472d-8d4b-6aafd6c2b822	100	0	5	5	5.00	\N	2025-09-23 05:42:44.694714+00	2025-09-23 05:42:44.694714+00
3cc2edf1-f31e-47cb-aacc-6cb3883ea9ca	f49577d2-1357-4a71-8594-0012a6973db5	6f18b375-bc42-44b2-bdb3-9e9f327dcb4b	2757195a-3b23-472d-8d4b-6aafd6c2b822	100	0	5	5	5.00	\N	2025-09-23 05:42:44.760835+00	2025-09-23 05:42:44.760835+00
93151e53-d038-4066-945b-7f261f8bef53	f49577d2-1357-4a71-8594-0012a6973db5	907bff06-3a6a-47d6-98ab-f219235d9f06	2757195a-3b23-472d-8d4b-6aafd6c2b822	100	0	5	5	5.00	\N	2025-09-23 05:42:44.830221+00	2025-09-23 05:42:44.830221+00
ad93ba71-8df6-4a65-ad6d-8481e6c1225e	f49577d2-1357-4a71-8594-0012a6973db5	24b82553-8293-4bb5-a931-a95696a3ee9d	992fca45-7107-4acf-af86-6efcc0679c5a	100	0	5	5	5.00	\N	2025-09-23 05:42:44.896514+00	2025-09-23 05:42:44.896514+00
48389d26-ebef-4da9-8291-62e814b0c4ce	f49577d2-1357-4a71-8594-0012a6973db5	2351168a-128b-47ac-8185-bdb237e31ea4	992fca45-7107-4acf-af86-6efcc0679c5a	100	0	5	5	5.00	\N	2025-09-23 05:42:44.962801+00	2025-09-23 05:42:44.962801+00
fcc9c7a0-e030-488c-96b1-fc50373788aa	f49577d2-1357-4a71-8594-0012a6973db5	6f18b375-bc42-44b2-bdb3-9e9f327dcb4b	992fca45-7107-4acf-af86-6efcc0679c5a	100	0	5	5	5.00	\N	2025-09-23 05:42:45.028159+00	2025-09-23 05:42:45.028159+00
13890641-1a6b-481f-8e84-ce17f4beae77	f49577d2-1357-4a71-8594-0012a6973db5	907bff06-3a6a-47d6-98ab-f219235d9f06	992fca45-7107-4acf-af86-6efcc0679c5a	100	0	5	5	5.00	\N	2025-09-23 05:42:45.094624+00	2025-09-23 05:42:45.094624+00
\.


--
-- Data for Name: weekly_member_availability; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.weekly_member_availability (id, iteration_week_id, team_member_id, availability_percent, leaves, effective_capacity, notes, created_at, updated_at) FROM stdin;
\.


--
-- Name: audit_log audit_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_log
    ADD CONSTRAINT audit_log_pkey PRIMARY KEY (id);


--
-- Name: budget_alert_rules budget_alert_rules_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.budget_alert_rules
    ADD CONSTRAINT budget_alert_rules_pkey PRIMARY KEY (id);


--
-- Name: budget_categories budget_categories_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.budget_categories
    ADD CONSTRAINT budget_categories_pkey PRIMARY KEY (id);


--
-- Name: budget_comments budget_comments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.budget_comments
    ADD CONSTRAINT budget_comments_pkey PRIMARY KEY (id);


--
-- Name: budget_receipts budget_receipts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.budget_receipts
    ADD CONSTRAINT budget_receipts_pkey PRIMARY KEY (id);


--
-- Name: budget_spending budget_spending_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.budget_spending
    ADD CONSTRAINT budget_spending_pkey PRIMARY KEY (id);


--
-- Name: budget_type_config budget_type_config_code_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.budget_type_config
    ADD CONSTRAINT budget_type_config_code_key UNIQUE (code);


--
-- Name: budget_type_config budget_type_config_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.budget_type_config
    ADD CONSTRAINT budget_type_config_pkey PRIMARY KEY (id);


--
-- Name: departments departments_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_name_key UNIQUE (name);


--
-- Name: departments departments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.departments
    ADD CONSTRAINT departments_pkey PRIMARY KEY (id);


--
-- Name: discussion_action_items discussion_action_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.discussion_action_items
    ADD CONSTRAINT discussion_action_items_pkey PRIMARY KEY (id);


--
-- Name: discussion_change_log discussion_change_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.discussion_change_log
    ADD CONSTRAINT discussion_change_log_pkey PRIMARY KEY (id);


--
-- Name: iteration_weeks iteration_weeks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.iteration_weeks
    ADD CONSTRAINT iteration_weeks_pkey PRIMARY KEY (id);


--
-- Name: iterations iterations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.iterations
    ADD CONSTRAINT iterations_pkey PRIMARY KEY (id);


--
-- Name: jira_integrations jira_integrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jira_integrations
    ADD CONSTRAINT jira_integrations_pkey PRIMARY KEY (id);


--
-- Name: jira_sync_history jira_sync_history_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jira_sync_history
    ADD CONSTRAINT jira_sync_history_pkey PRIMARY KEY (id);


--
-- Name: member_weekly_availability member_weekly_availability_iteration_week_id_team_member_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.member_weekly_availability
    ADD CONSTRAINT member_weekly_availability_iteration_week_id_team_member_id_key UNIQUE (iteration_week_id, team_member_id);


--
-- Name: member_weekly_availability member_weekly_availability_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.member_weekly_availability
    ADD CONSTRAINT member_weekly_availability_pkey PRIMARY KEY (id);


--
-- Name: migration_jobs migration_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.migration_jobs
    ADD CONSTRAINT migration_jobs_pkey PRIMARY KEY (id);


--
-- Name: milestones milestones_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.milestones
    ADD CONSTRAINT milestones_pkey PRIMARY KEY (id);


--
-- Name: module_access_audit module_access_audit_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.module_access_audit
    ADD CONSTRAINT module_access_audit_pkey PRIMARY KEY (id);


--
-- Name: module_permissions module_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.module_permissions
    ADD CONSTRAINT module_permissions_pkey PRIMARY KEY (id);


--
-- Name: module_permissions module_permissions_project_id_user_id_module_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.module_permissions
    ADD CONSTRAINT module_permissions_project_id_user_id_module_key UNIQUE (project_id, user_id, module);


--
-- Name: profiles profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT profiles_pkey PRIMARY KEY (id);


--
-- Name: project_budgets project_budgets_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_budgets
    ADD CONSTRAINT project_budgets_pkey PRIMARY KEY (id);


--
-- Name: project_discussions project_discussions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_discussions
    ADD CONSTRAINT project_discussions_pkey PRIMARY KEY (id);


--
-- Name: project_members project_members_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_members
    ADD CONSTRAINT project_members_pkey PRIMARY KEY (id);


--
-- Name: project_members project_members_project_id_user_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_members
    ADD CONSTRAINT project_members_project_id_user_id_key UNIQUE (project_id, user_id);


--
-- Name: projects projects_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_pkey PRIMARY KEY (id);


--
-- Name: restoration_logs restoration_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.restoration_logs
    ADD CONSTRAINT restoration_logs_pkey PRIMARY KEY (id);


--
-- Name: retrospective_action_items retrospective_action_items_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.retrospective_action_items
    ADD CONSTRAINT retrospective_action_items_pkey PRIMARY KEY (id);


--
-- Name: retrospective_card_votes retrospective_card_votes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.retrospective_card_votes
    ADD CONSTRAINT retrospective_card_votes_pkey PRIMARY KEY (id);


--
-- Name: retrospective_cards retrospective_cards_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.retrospective_cards
    ADD CONSTRAINT retrospective_cards_pkey PRIMARY KEY (id);


--
-- Name: retrospective_columns retrospective_columns_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.retrospective_columns
    ADD CONSTRAINT retrospective_columns_pkey PRIMARY KEY (id);


--
-- Name: retrospectives retrospectives_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.retrospectives
    ADD CONSTRAINT retrospectives_pkey PRIMARY KEY (id);


--
-- Name: risk_register risk_register_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.risk_register
    ADD CONSTRAINT risk_register_pkey PRIMARY KEY (id);


--
-- Name: stakeholders stakeholders_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stakeholders
    ADD CONSTRAINT stakeholders_pkey PRIMARY KEY (id);


--
-- Name: task_backlog task_backlog_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.task_backlog
    ADD CONSTRAINT task_backlog_pkey PRIMARY KEY (id);


--
-- Name: task_status_history task_status_history_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.task_status_history
    ADD CONSTRAINT task_status_history_pkey PRIMARY KEY (id);


--
-- Name: tasks tasks_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_pkey PRIMARY KEY (id);


--
-- Name: team_capacity_iterations team_capacity_iterations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.team_capacity_iterations
    ADD CONSTRAINT team_capacity_iterations_pkey PRIMARY KEY (id);


--
-- Name: team_capacity_members team_capacity_members_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.team_capacity_members
    ADD CONSTRAINT team_capacity_members_pkey PRIMARY KEY (id);


--
-- Name: team_capacity_settings team_capacity_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.team_capacity_settings
    ADD CONSTRAINT team_capacity_settings_pkey PRIMARY KEY (id);


--
-- Name: team_definitions team_definitions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.team_definitions
    ADD CONSTRAINT team_definitions_pkey PRIMARY KEY (id);


--
-- Name: team_definitions team_definitions_team_id_stakeholder_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.team_definitions
    ADD CONSTRAINT team_definitions_team_id_stakeholder_id_key UNIQUE (team_id, stakeholder_id);


--
-- Name: team_members team_members_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.team_members
    ADD CONSTRAINT team_members_pkey PRIMARY KEY (id);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (id);


--
-- Name: risk_register uq_risk_code_per_project; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.risk_register
    ADD CONSTRAINT uq_risk_code_per_project UNIQUE (project_id, risk_code);


--
-- Name: user_roles user_roles_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT user_roles_pkey PRIMARY KEY (id);


--
-- Name: user_roles user_roles_user_id_role_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_roles
    ADD CONSTRAINT user_roles_user_id_role_key UNIQUE (user_id, role);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: verification_results verification_results_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.verification_results
    ADD CONSTRAINT verification_results_pkey PRIMARY KEY (id);


--
-- Name: weekly_availability weekly_availability_iteration_week_id_team_member_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.weekly_availability
    ADD CONSTRAINT weekly_availability_iteration_week_id_team_member_id_key UNIQUE (iteration_week_id, team_member_id);


--
-- Name: weekly_availability weekly_availability_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.weekly_availability
    ADD CONSTRAINT weekly_availability_pkey PRIMARY KEY (id);


--
-- Name: weekly_member_availability weekly_member_availability_iteration_week_id_team_member_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.weekly_member_availability
    ADD CONSTRAINT weekly_member_availability_iteration_week_id_team_member_id_key UNIQUE (iteration_week_id, team_member_id);


--
-- Name: weekly_member_availability weekly_member_availability_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.weekly_member_availability
    ADD CONSTRAINT weekly_member_availability_pkey PRIMARY KEY (id);


--
-- Name: idx_budget_alert_rules_project_budget_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_budget_alert_rules_project_budget_id ON public.budget_alert_rules USING btree (project_budget_id);


--
-- Name: idx_budget_categories_project_budget_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_budget_categories_project_budget_id ON public.budget_categories USING btree (project_budget_id);


--
-- Name: idx_budget_comments_project_budget_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_budget_comments_project_budget_id ON public.budget_comments USING btree (project_budget_id);


--
-- Name: idx_budget_receipts_project_budget_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_budget_receipts_project_budget_id ON public.budget_receipts USING btree (project_budget_id);


--
-- Name: idx_budget_spending_category_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_budget_spending_category_id ON public.budget_spending USING btree (budget_category_id);


--
-- Name: idx_milestones_department_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_milestones_department_id ON public.milestones USING btree (department_id);


--
-- Name: idx_milestones_due_date; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_milestones_due_date ON public.milestones USING btree (due_date);


--
-- Name: idx_milestones_project_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_milestones_project_id ON public.milestones USING btree (project_id);


--
-- Name: idx_project_members_department_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_project_members_department_id ON public.project_members USING btree (department_id);


--
-- Name: idx_projects_department_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_projects_department_id ON public.projects USING btree (department_id);


--
-- Name: idx_retrospective_action_items_backlog_task; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_retrospective_action_items_backlog_task ON public.retrospective_action_items USING btree (backlog_task_id) WHERE (backlog_task_id IS NOT NULL);


--
-- Name: idx_retrospective_card_votes_card_user; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_retrospective_card_votes_card_user ON public.retrospective_card_votes USING btree (card_id, user_id);


--
-- Name: idx_retrospective_card_votes_unique; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_retrospective_card_votes_unique ON public.retrospective_card_votes USING btree (card_id, user_id);


--
-- Name: idx_risk_register_department; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_risk_register_department ON public.risk_register USING btree (department_id);


--
-- Name: idx_risk_register_project; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_risk_register_project ON public.risk_register USING btree (project_id);


--
-- Name: idx_risk_register_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_risk_register_status ON public.risk_register USING btree (status);


--
-- Name: idx_task_status_history_changed_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_task_status_history_changed_at ON public.task_status_history USING btree (changed_at);


--
-- Name: idx_task_status_history_task_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_task_status_history_task_id ON public.task_status_history USING btree (task_id);


--
-- Name: idx_tasks_department_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_tasks_department_id ON public.tasks USING btree (department_id);


--
-- Name: idx_tasks_milestone_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_tasks_milestone_id ON public.tasks USING btree (milestone_id);


--
-- Name: idx_tasks_owner_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_tasks_owner_id ON public.tasks USING btree (owner_id);


--
-- Name: idx_tasks_project_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_tasks_project_id ON public.tasks USING btree (project_id);


--
-- Name: idx_tasks_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_tasks_status ON public.tasks USING btree (status);


--
-- Name: idx_team_capacity_members_stakeholder_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_team_capacity_members_stakeholder_id ON public.team_capacity_members USING btree (stakeholder_id);


--
-- Name: idx_team_capacity_members_team_member_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_team_capacity_members_team_member_id ON public.team_capacity_members USING btree (team_member_id);


--
-- Name: uniq_tcm_iteration_member; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uniq_tcm_iteration_member ON public.team_capacity_members USING btree (iteration_id, team_member_id) WHERE (team_member_id IS NOT NULL);


--
-- Name: audit_log audit_log_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_log
    ADD CONSTRAINT audit_log_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: discussion_action_items discussion_action_items_discussion_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.discussion_action_items
    ADD CONSTRAINT discussion_action_items_discussion_id_fkey FOREIGN KEY (discussion_id) REFERENCES public.project_discussions(id) ON DELETE CASCADE;


--
-- Name: budget_alert_rules fk_budget_alert_rules_project_budget; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.budget_alert_rules
    ADD CONSTRAINT fk_budget_alert_rules_project_budget FOREIGN KEY (project_budget_id) REFERENCES public.project_budgets(id) ON DELETE CASCADE;


--
-- Name: budget_categories fk_budget_categories_project_budget; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.budget_categories
    ADD CONSTRAINT fk_budget_categories_project_budget FOREIGN KEY (project_budget_id) REFERENCES public.project_budgets(id) ON DELETE CASCADE;


--
-- Name: budget_comments fk_budget_comments_project_budget; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.budget_comments
    ADD CONSTRAINT fk_budget_comments_project_budget FOREIGN KEY (project_budget_id) REFERENCES public.project_budgets(id) ON DELETE CASCADE;


--
-- Name: budget_receipts fk_budget_receipts_project_budget; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.budget_receipts
    ADD CONSTRAINT fk_budget_receipts_project_budget FOREIGN KEY (project_budget_id) REFERENCES public.project_budgets(id) ON DELETE CASCADE;


--
-- Name: budget_spending fk_budget_spending_category; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.budget_spending
    ADD CONSTRAINT fk_budget_spending_category FOREIGN KEY (budget_category_id) REFERENCES public.budget_categories(id) ON DELETE CASCADE;


--
-- Name: retrospective_action_items fk_retrospective_action_items_retrospective_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.retrospective_action_items
    ADD CONSTRAINT fk_retrospective_action_items_retrospective_id FOREIGN KEY (retrospective_id) REFERENCES public.retrospectives(id) ON DELETE CASCADE;


--
-- Name: retrospective_cards fk_retrospective_cards_column_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.retrospective_cards
    ADD CONSTRAINT fk_retrospective_cards_column_id FOREIGN KEY (column_id) REFERENCES public.retrospective_columns(id) ON DELETE CASCADE;


--
-- Name: retrospective_columns fk_retrospective_columns_retrospective_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.retrospective_columns
    ADD CONSTRAINT fk_retrospective_columns_retrospective_id FOREIGN KEY (retrospective_id) REFERENCES public.retrospectives(id) ON DELETE CASCADE;


--
-- Name: iterations iterations_team_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.iterations
    ADD CONSTRAINT iterations_team_id_fkey FOREIGN KEY (team_id) REFERENCES public.teams(id) ON DELETE CASCADE;


--
-- Name: jira_integrations jira_integrations_created_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jira_integrations
    ADD CONSTRAINT jira_integrations_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.users(id);


--
-- Name: jira_integrations jira_integrations_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jira_integrations
    ADD CONSTRAINT jira_integrations_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: jira_sync_history jira_sync_history_performed_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jira_sync_history
    ADD CONSTRAINT jira_sync_history_performed_by_fkey FOREIGN KEY (performed_by) REFERENCES public.users(id);


--
-- Name: jira_sync_history jira_sync_history_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jira_sync_history
    ADD CONSTRAINT jira_sync_history_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: jira_sync_history jira_sync_history_task_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.jira_sync_history
    ADD CONSTRAINT jira_sync_history_task_id_fkey FOREIGN KEY (task_id) REFERENCES public.tasks(id) ON DELETE SET NULL;


--
-- Name: member_weekly_availability member_weekly_availability_iteration_week_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.member_weekly_availability
    ADD CONSTRAINT member_weekly_availability_iteration_week_id_fkey FOREIGN KEY (iteration_week_id) REFERENCES public.iteration_weeks(id) ON DELETE CASCADE;


--
-- Name: member_weekly_availability member_weekly_availability_team_member_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.member_weekly_availability
    ADD CONSTRAINT member_weekly_availability_team_member_id_fkey FOREIGN KEY (team_member_id) REFERENCES public.team_members(id) ON DELETE CASCADE;


--
-- Name: milestones milestones_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.milestones
    ADD CONSTRAINT milestones_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(id);


--
-- Name: milestones milestones_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.milestones
    ADD CONSTRAINT milestones_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: module_permissions module_permissions_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.module_permissions
    ADD CONSTRAINT module_permissions_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: profiles profiles_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.profiles
    ADD CONSTRAINT profiles_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(id);


--
-- Name: project_members project_members_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_members
    ADD CONSTRAINT project_members_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(id);


--
-- Name: project_members project_members_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.project_members
    ADD CONSTRAINT project_members_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: projects projects_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.projects
    ADD CONSTRAINT projects_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(id);


--
-- Name: restoration_logs restoration_logs_job_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.restoration_logs
    ADD CONSTRAINT restoration_logs_job_id_fkey FOREIGN KEY (job_id) REFERENCES public.migration_jobs(id) ON DELETE CASCADE;


--
-- Name: retrospective_action_items retrospective_action_items_backlog_task_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.retrospective_action_items
    ADD CONSTRAINT retrospective_action_items_backlog_task_id_fkey FOREIGN KEY (backlog_task_id) REFERENCES public.task_backlog(id);


--
-- Name: retrospective_action_items retrospective_action_items_task_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.retrospective_action_items
    ADD CONSTRAINT retrospective_action_items_task_id_fkey FOREIGN KEY (task_id) REFERENCES public.task_backlog(id) ON DELETE SET NULL;


--
-- Name: retrospective_card_votes retrospective_card_votes_card_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.retrospective_card_votes
    ADD CONSTRAINT retrospective_card_votes_card_id_fkey FOREIGN KEY (card_id) REFERENCES public.retrospective_cards(id) ON DELETE CASCADE;


--
-- Name: stakeholders stakeholders_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stakeholders
    ADD CONSTRAINT stakeholders_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: tasks tasks_department_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_department_id_fkey FOREIGN KEY (department_id) REFERENCES public.departments(id);


--
-- Name: tasks tasks_milestone_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_milestone_id_fkey FOREIGN KEY (milestone_id) REFERENCES public.milestones(id) ON DELETE SET NULL;


--
-- Name: tasks tasks_owner_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_owner_id_fkey FOREIGN KEY (owner_id) REFERENCES public.stakeholders(id) ON DELETE SET NULL;


--
-- Name: tasks tasks_project_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tasks
    ADD CONSTRAINT tasks_project_id_fkey FOREIGN KEY (project_id) REFERENCES public.projects(id) ON DELETE CASCADE;


--
-- Name: team_capacity_members team_capacity_members_stakeholder_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.team_capacity_members
    ADD CONSTRAINT team_capacity_members_stakeholder_id_fkey FOREIGN KEY (stakeholder_id) REFERENCES public.stakeholders(id) ON DELETE SET NULL;


--
-- Name: team_members team_members_team_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.team_members
    ADD CONSTRAINT team_members_team_id_fkey FOREIGN KEY (team_id) REFERENCES public.teams(id) ON DELETE CASCADE;


--
-- Name: verification_results verification_results_job_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.verification_results
    ADD CONSTRAINT verification_results_job_id_fkey FOREIGN KEY (job_id) REFERENCES public.migration_jobs(id) ON DELETE CASCADE;


--
-- Name: weekly_availability weekly_availability_iteration_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.weekly_availability
    ADD CONSTRAINT weekly_availability_iteration_id_fkey FOREIGN KEY (iteration_id) REFERENCES public.team_capacity_iterations(id) ON DELETE CASCADE;


--
-- Name: weekly_availability weekly_availability_iteration_week_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.weekly_availability
    ADD CONSTRAINT weekly_availability_iteration_week_id_fkey FOREIGN KEY (iteration_week_id) REFERENCES public.iteration_weeks(id) ON DELETE CASCADE;


--
-- Name: weekly_member_availability weekly_member_availability_team_member_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.weekly_member_availability
    ADD CONSTRAINT weekly_member_availability_team_member_id_fkey FOREIGN KEY (team_member_id) REFERENCES public.team_capacity_members(id) ON DELETE CASCADE;


--
-- Name: budget_type_config Everyone can view budget types; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Everyone can view budget types" ON public.budget_type_config FOR SELECT USING (true);


--
-- Name: departments Everyone can view departments; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Everyone can view departments" ON public.departments FOR SELECT USING (true);


--
-- Name: module_access_audit System can create audit entries; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "System can create audit entries" ON public.module_access_audit FOR INSERT TO authenticated WITH CHECK (true);


--
-- Name: audit_log System can create audit log entries; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "System can create audit log entries" ON public.audit_log FOR INSERT WITH CHECK (true);


--
-- Name: task_status_history System can log task status changes; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "System can log task status changes" ON public.task_status_history FOR INSERT WITH CHECK (true);


--
-- Name: project_members Users can view project memberships; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY "Users can view project memberships" ON public.project_members FOR SELECT TO authenticated USING (true);


--
-- Name: audit_log; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.audit_log ENABLE ROW LEVEL SECURITY;

--
-- Name: budget_alert_rules; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.budget_alert_rules ENABLE ROW LEVEL SECURITY;

--
-- Name: budget_categories; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.budget_categories ENABLE ROW LEVEL SECURITY;

--
-- Name: budget_comments; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.budget_comments ENABLE ROW LEVEL SECURITY;

--
-- Name: budget_receipts; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.budget_receipts ENABLE ROW LEVEL SECURITY;

--
-- Name: budget_spending; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.budget_spending ENABLE ROW LEVEL SECURITY;

--
-- Name: budget_type_config; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.budget_type_config ENABLE ROW LEVEL SECURITY;

--
-- Name: departments; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.departments ENABLE ROW LEVEL SECURITY;

--
-- Name: discussion_action_items; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.discussion_action_items ENABLE ROW LEVEL SECURITY;

--
-- Name: discussion_change_log; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.discussion_change_log ENABLE ROW LEVEL SECURITY;

--
-- Name: iteration_weeks; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.iteration_weeks ENABLE ROW LEVEL SECURITY;

--
-- Name: iterations; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.iterations ENABLE ROW LEVEL SECURITY;

--
-- Name: member_weekly_availability; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.member_weekly_availability ENABLE ROW LEVEL SECURITY;

--
-- Name: milestones; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.milestones ENABLE ROW LEVEL SECURITY;

--
-- Name: module_access_audit; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.module_access_audit ENABLE ROW LEVEL SECURITY;

--
-- Name: module_permissions; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.module_permissions ENABLE ROW LEVEL SECURITY;

--
-- Name: profiles; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;

--
-- Name: project_budgets; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.project_budgets ENABLE ROW LEVEL SECURITY;

--
-- Name: project_discussions; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.project_discussions ENABLE ROW LEVEL SECURITY;

--
-- Name: project_members; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.project_members ENABLE ROW LEVEL SECURITY;

--
-- Name: projects; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.projects ENABLE ROW LEVEL SECURITY;

--
-- Name: retrospective_action_items; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.retrospective_action_items ENABLE ROW LEVEL SECURITY;

--
-- Name: retrospective_card_votes; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.retrospective_card_votes ENABLE ROW LEVEL SECURITY;

--
-- Name: retrospective_cards; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.retrospective_cards ENABLE ROW LEVEL SECURITY;

--
-- Name: retrospective_columns; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.retrospective_columns ENABLE ROW LEVEL SECURITY;

--
-- Name: retrospectives; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.retrospectives ENABLE ROW LEVEL SECURITY;

--
-- Name: risk_register; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.risk_register ENABLE ROW LEVEL SECURITY;

--
-- Name: stakeholders; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.stakeholders ENABLE ROW LEVEL SECURITY;

--
-- Name: task_backlog; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.task_backlog ENABLE ROW LEVEL SECURITY;

--
-- Name: task_status_history; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.task_status_history ENABLE ROW LEVEL SECURITY;

--
-- Name: tasks; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.tasks ENABLE ROW LEVEL SECURITY;

--
-- Name: team_capacity_iterations; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.team_capacity_iterations ENABLE ROW LEVEL SECURITY;

--
-- Name: team_capacity_members; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.team_capacity_members ENABLE ROW LEVEL SECURITY;

--
-- Name: team_capacity_settings; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.team_capacity_settings ENABLE ROW LEVEL SECURITY;

--
-- Name: team_definitions; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.team_definitions ENABLE ROW LEVEL SECURITY;

--
-- Name: team_members; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.team_members ENABLE ROW LEVEL SECURITY;

--
-- Name: teams; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.teams ENABLE ROW LEVEL SECURITY;

--
-- Name: user_roles; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.user_roles ENABLE ROW LEVEL SECURITY;

--
-- Name: weekly_member_availability; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.weekly_member_availability ENABLE ROW LEVEL SECURITY;

--
-- Name: supabase_realtime; Type: PUBLICATION; Schema: -; Owner: -
--

CREATE PUBLICATION supabase_realtime WITH (publish = 'insert, update, delete, truncate');


--
-- PostgreSQL database dump complete
--

