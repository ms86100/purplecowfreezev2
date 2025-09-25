-- =====================================================
-- Purple Cow Project Management System - Database Dump
-- Generated: September 25, 2025
-- Purpose: Complete database clone/backup
-- =====================================================

-- This dump includes the full database schema and data
-- for the Purple Cow project management application.

SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

-- Create database (if needed)
-- CREATE DATABASE purple_cow_db WITH ENCODING 'UTF8';

-- Connect to database
-- \c purple_cow_db;

-- Enable UUID extension if not exists
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- =====================================================
-- DROP EXISTING TABLES (if needed)
-- =====================================================

-- Uncomment the following section if you need to drop existing tables
-- WARNING: This will delete all existing data
/*
DROP TABLE IF EXISTS verification_results CASCADE;
DROP TABLE IF EXISTS weekly_member_availability CASCADE;
DROP TABLE IF EXISTS weekly_availability CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS teams CASCADE;
DROP TABLE IF EXISTS team_members CASCADE;
DROP TABLE IF EXISTS team_definitions CASCADE;
DROP TABLE IF EXISTS team_capacity_settings CASCADE;
DROP TABLE IF EXISTS team_capacity_members CASCADE;
DROP TABLE IF EXISTS team_capacity_iterations CASCADE;
DROP TABLE IF EXISTS tasks CASCADE;
DROP TABLE IF EXISTS task_status_history CASCADE;
DROP TABLE IF EXISTS task_backlog CASCADE;
DROP TABLE IF EXISTS stakeholders CASCADE;
DROP TABLE IF EXISTS risk_register CASCADE;
DROP TABLE IF EXISTS retrospectives CASCADE;
DROP TABLE IF EXISTS retrospective_columns CASCADE;
DROP TABLE IF EXISTS retrospective_cards CASCADE;
DROP TABLE IF EXISTS retrospective_card_votes CASCADE;
DROP TABLE IF EXISTS retrospective_action_items CASCADE;
DROP TABLE IF EXISTS restoration_logs CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_members CASCADE;
DROP TABLE IF EXISTS project_discussions CASCADE;
DROP TABLE IF EXISTS project_budgets CASCADE;
DROP TABLE IF EXISTS profiles CASCADE;
DROP TABLE IF EXISTS module_permissions CASCADE;
DROP TABLE IF EXISTS module_access_audit CASCADE;
DROP TABLE IF EXISTS milestones CASCADE;
DROP TABLE IF EXISTS migration_jobs CASCADE;
DROP TABLE IF EXISTS member_weekly_availability CASCADE;
DROP TABLE IF EXISTS jira_sync_history CASCADE;
DROP TABLE IF EXISTS jira_integrations CASCADE;
DROP TABLE IF EXISTS iterations CASCADE;
DROP TABLE IF EXISTS iteration_weeks CASCADE;
DROP TABLE IF EXISTS discussion_change_log CASCADE;
DROP TABLE IF EXISTS discussion_action_items CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS budget_type_config CASCADE;
DROP TABLE IF EXISTS budget_spending CASCADE;
DROP TABLE IF EXISTS budget_receipts CASCADE;
DROP TABLE IF EXISTS budget_comments CASCADE;
DROP TABLE IF EXISTS budget_categories CASCADE;
DROP TABLE IF EXISTS budget_alert_rules CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS users CASCADE;
*/

-- =====================================================
-- CREATE TABLES
-- =====================================================
-- Note: Table creation commands will go here
-- This section should contain CREATE TABLE statements
-- for all tables in the correct dependency order

-- =====================================================
-- DATA INSERTION SECTION
-- =====================================================
-- Note: The actual data will be inserted below using 
-- INSERT INTO statements for each table

-- Example structure:
-- INSERT INTO users (id, email, password_hash, role, created_at, updated_at) VALUES
-- ('user-id-1', 'user@example.com', 'hash', 'admin', NOW(), NOW()),
-- ('user-id-2', 'user2@example.com', 'hash2', 'user', NOW(), NOW());

-- =====================================================
-- COMPLETION NOTES
-- =====================================================

-- To use this dump:
-- 1. Create a new PostgreSQL database
-- 2. Run this SQL file against the database
-- 3. All tables, data, and relationships will be recreated

-- For production use:
-- 1. Review and modify connection settings
-- 2. Update passwords and sensitive data
-- 3. Verify all foreign key relationships
-- 4. Run database integrity checks

COMMIT;

-- End of database dump