var __defProp = Object.defineProperty;
var __export = (target, all) => {
  for (var name in all)
    __defProp(target, name, { get: all[name], enumerable: true });
};

// server/index.ts
import "dotenv/config";
import express2 from "express";

// server/routes.ts
import { createServer } from "http";
import cors from "cors";
import multer from "multer";
import path from "path";
import fs2 from "fs/promises";
import nodemailer from "nodemailer";

// shared/schema.ts
var schema_exports = {};
__export(schema_exports, {
  budgetCategories: () => budgetCategories,
  budgetReceipts: () => budgetReceipts,
  budgetSpending: () => budgetSpending,
  budgetTypeConfig: () => budgetTypeConfig,
  discussionActionItems: () => discussionActionItems,
  discussionChangeLog: () => discussionChangeLog,
  insertBudgetCategorySchema: () => insertBudgetCategorySchema,
  insertBudgetSpendingSchema: () => insertBudgetSpendingSchema,
  insertDiscussionActionItemSchema: () => insertDiscussionActionItemSchema,
  insertIterationWeekSchema: () => insertIterationWeekSchema,
  insertJiraIntegrationSchema: () => insertJiraIntegrationSchema,
  insertJiraSyncHistorySchema: () => insertJiraSyncHistorySchema,
  insertMigrationJobSchema: () => insertMigrationJobSchema,
  insertMilestoneSchema: () => insertMilestoneSchema,
  insertModuleAccessAuditSchema: () => insertModuleAccessAuditSchema,
  insertModulePermissionSchema: () => insertModulePermissionSchema,
  insertProjectDiscussionSchema: () => insertProjectDiscussionSchema,
  insertProjectMemberSchema: () => insertProjectMemberSchema,
  insertProjectSchema: () => insertProjectSchema,
  insertRestorationLogSchema: () => insertRestorationLogSchema,
  insertRetrospectiveActionItemSchema: () => insertRetrospectiveActionItemSchema,
  insertRetrospectiveCardSchema: () => insertRetrospectiveCardSchema,
  insertRetrospectiveCardVoteSchema: () => insertRetrospectiveCardVoteSchema,
  insertRetrospectiveColumnSchema: () => insertRetrospectiveColumnSchema,
  insertRetrospectiveSchema: () => insertRetrospectiveSchema,
  insertRiskSchema: () => insertRiskSchema,
  insertStakeholderSchema: () => insertStakeholderSchema,
  insertTaskBacklogSchema: () => insertTaskBacklogSchema,
  insertTaskSchema: () => insertTaskSchema,
  insertTeamCapacityIterationSchema: () => insertTeamCapacityIterationSchema,
  insertTeamCapacityMemberSchema: () => insertTeamCapacityMemberSchema,
  insertTeamMemberSchema: () => insertTeamMemberSchema,
  insertTeamSchema: () => insertTeamSchema,
  insertUserRoleSchema: () => insertUserRoleSchema,
  insertUserSchema: () => insertUserSchema,
  insertVerificationResultSchema: () => insertVerificationResultSchema,
  insertWeeklyAvailabilitySchema: () => insertWeeklyAvailabilitySchema,
  iterationWeeks: () => iterationWeeks,
  jiraIntegrations: () => jiraIntegrations,
  jiraSyncHistory: () => jiraSyncHistory,
  migrationJobs: () => migrationJobs,
  milestones: () => milestones,
  moduleAccessAudit: () => moduleAccessAudit,
  modulePermissions: () => modulePermissions,
  projectBudgets: () => projectBudgets,
  projectDiscussions: () => projectDiscussions,
  projectMembers: () => projectMembers,
  projects: () => projects,
  restorationLogs: () => restorationLogs,
  retrospectiveActionItems: () => retrospectiveActionItems,
  retrospectiveCardVotes: () => retrospectiveCardVotes,
  retrospectiveCards: () => retrospectiveCards,
  retrospectiveColumns: () => retrospectiveColumns,
  retrospectives: () => retrospectives,
  riskRegister: () => riskRegister,
  stakeholders: () => stakeholders,
  taskBacklog: () => taskBacklog,
  tasks: () => tasks,
  teamCapacityIterations: () => teamCapacityIterations,
  teamCapacityMembers: () => teamCapacityMembers,
  teamMembers: () => teamMembers,
  teams: () => teams,
  userRoles: () => userRoles,
  users: () => users,
  verificationResults: () => verificationResults,
  weeklyAvailability: () => weeklyAvailability
});
import { sql } from "drizzle-orm";
import { pgTable, text, timestamp, boolean, integer, jsonb, uuid, date, numeric, unique } from "drizzle-orm/pg-core";
import { createInsertSchema } from "drizzle-zod";
import { z } from "zod";
var migrationJobs = pgTable("migration_jobs", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  filename: text("filename").notNull(),
  fileSize: integer("file_size").notNull(),
  status: text("status").notNull().default("pending"),
  // pending, analyzing, configuring, restoring, verifying, completed, failed
  backupInfo: jsonb("backup_info"),
  config: jsonb("config"),
  progress: integer("progress").default(0),
  errorMessage: text("error_message"),
  createdAt: timestamp("created_at").default(sql`now()`),
  updatedAt: timestamp("updated_at").default(sql`now()`)
});
var restorationLogs = pgTable("restoration_logs", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  jobId: uuid("job_id").notNull().references(() => migrationJobs.id, { onDelete: "cascade" }),
  level: text("level").notNull(),
  // info, warn, error
  message: text("message").notNull(),
  timestamp: timestamp("timestamp").default(sql`now()`)
});
var verificationResults = pgTable("verification_results", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  jobId: uuid("job_id").notNull().references(() => migrationJobs.id, { onDelete: "cascade" }),
  schemaName: text("schema_name").notNull(),
  tableName: text("table_name").notNull(),
  expectedCount: integer("expected_count"),
  actualCount: integer("actual_count"),
  verified: boolean("verified").default(false),
  createdAt: timestamp("created_at").default(sql`now()`)
});
var insertMigrationJobSchema = createInsertSchema(migrationJobs).omit({
  id: true,
  createdAt: true,
  updatedAt: true
});
var insertRestorationLogSchema = createInsertSchema(restorationLogs).omit({
  id: true,
  timestamp: true
});
var insertVerificationResultSchema = createInsertSchema(verificationResults).omit({
  id: true,
  createdAt: true
});
var projects = pgTable("projects", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  name: text("name").notNull(),
  description: text("description"),
  status: text("status").default("planning"),
  priority: text("priority").default("medium"),
  start_date: date("start_date"),
  end_date: date("end_date"),
  created_by: uuid("created_by").notNull(),
  created_at: timestamp("created_at").default(sql`now()`),
  updated_at: timestamp("updated_at").default(sql`now()`),
  department_id: uuid("department_id")
});
var insertProjectSchema = createInsertSchema(projects).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var users = pgTable("users", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  email: text("email").notNull().unique(),
  password_hash: text("password_hash").notNull(),
  role: text("role").notNull().default("user"),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var insertUserSchema = createInsertSchema(users).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var budgetTypeConfig = pgTable("budget_type_config", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  code: text("code").notNull().unique(),
  label: text("label").notNull(),
  enabled: boolean("enabled").notNull().default(true),
  default_allocation_percent: numeric("default_allocation_percent", { precision: 5, scale: 2 }).notNull().default("0"),
  dropdown_display_order: integer("dropdown_display_order").notNull().default(0),
  notes: text("notes"),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var projectBudgets = pgTable("project_budgets", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  project_id: uuid("project_id").notNull(),
  currency: text("currency").notNull().default("INR"),
  total_budget_allocated: numeric("total_budget_allocated", { precision: 15, scale: 2 }).notNull().default("0"),
  total_budget_received: numeric("total_budget_received", { precision: 15, scale: 2 }).notNull().default("0"),
  start_date: date("start_date"),
  end_date: date("end_date"),
  created_by: uuid("created_by").notNull(),
  department_id: uuid("department_id"),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var budgetCategories = pgTable("budget_categories", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  project_budget_id: uuid("project_budget_id").notNull(),
  budget_type_code: text("budget_type_code").notNull(),
  name: text("name").notNull(),
  budget_allocated: numeric("budget_allocated", { precision: 15, scale: 2 }).notNull().default("0"),
  budget_received: numeric("budget_received", { precision: 15, scale: 2 }).notNull().default("0"),
  amount_spent: numeric("amount_spent", { precision: 15, scale: 2 }).notNull().default("0"),
  comments: text("comments"),
  created_by: uuid("created_by").notNull(),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var budgetSpending = pgTable("budget_spending", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  budget_category_id: uuid("budget_category_id").notNull(),
  date: date("date").notNull(),
  vendor: text("vendor"),
  description: text("description").notNull(),
  invoice_id: text("invoice_id"),
  amount: numeric("amount", { precision: 15, scale: 2 }).notNull(),
  payment_method: text("payment_method"),
  approved_by: uuid("approved_by"),
  status: text("status").notNull().default("pending"),
  created_by: uuid("created_by").notNull(),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var budgetReceipts = pgTable("budget_receipts", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  project_budget_id: uuid("project_budget_id").notNull(),
  date: date("date").notNull(),
  source: text("source").notNull(),
  amount: numeric("amount", { precision: 15, scale: 2 }).notNull(),
  received_by: uuid("received_by"),
  notes: text("notes"),
  is_restricted: boolean("is_restricted").default(false),
  restricted_to_category: uuid("restricted_to_category"),
  created_by: uuid("created_by").notNull(),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var insertBudgetCategorySchema = createInsertSchema(budgetCategories).omit({
  id: true,
  created_at: true,
  updated_at: true
}).extend({
  budget_allocated: z.union([z.string(), z.number()]).transform((val) => String(val)),
  budget_received: z.union([z.string(), z.number()]).transform((val) => String(val))
});
var insertBudgetSpendingSchema = createInsertSchema(budgetSpending).omit({
  id: true,
  created_at: true,
  updated_at: true
}).extend({
  amount: z.union([z.string(), z.number()]).transform((val) => String(val))
});
var tasks = pgTable("tasks", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  project_id: uuid("project_id").notNull(),
  milestone_id: uuid("milestone_id"),
  title: text("title").notNull(),
  description: text("description"),
  status: text("status").notNull().default("todo"),
  priority: text("priority").default("medium"),
  owner_id: uuid("owner_id"),
  created_by: uuid("created_by").notNull(),
  due_date: date("due_date"),
  department_id: uuid("department_id"),
  // Jira sync fields
  jira_synced: boolean("jira_synced").default(false),
  jira_issue_key: text("jira_issue_key"),
  jira_issue_id: text("jira_issue_id"),
  jira_sync_enabled: boolean("jira_sync_enabled").default(false),
  jira_last_sync: timestamp("jira_last_sync", { withTimezone: true }),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var milestones = pgTable("milestones", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  project_id: uuid("project_id").notNull(),
  name: text("name").notNull(),
  description: text("description"),
  due_date: date("due_date").notNull(),
  status: text("status").notNull().default("planning"),
  created_by: uuid("created_by").notNull(),
  department_id: uuid("department_id"),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var stakeholders = pgTable("stakeholders", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  project_id: uuid("project_id").notNull(),
  name: text("name").notNull(),
  email: text("email"),
  department: text("department"),
  raci: text("raci"),
  influence_level: text("influence_level"),
  notes: text("notes"),
  created_by: uuid("created_by").notNull(),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var riskRegister = pgTable("risk_register", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  project_id: uuid("project_id").notNull(),
  created_by: uuid("created_by").notNull(),
  department_id: uuid("department_id"),
  risk_code: text("risk_code").notNull(),
  title: text("title").notNull(),
  description: text("description"),
  category: text("category"),
  cause: text("cause"),
  consequence: text("consequence"),
  likelihood: integer("likelihood"),
  impact: integer("impact"),
  risk_score: integer("risk_score"),
  owner: text("owner"),
  response_strategy: text("response_strategy"),
  mitigation_plan: text("mitigation_plan").array(),
  contingency_plan: text("contingency_plan"),
  status: text("status").default("open"),
  identified_date: date("identified_date"),
  last_updated: date("last_updated"),
  next_review_date: date("next_review_date"),
  residual_likelihood: integer("residual_likelihood"),
  residual_impact: integer("residual_impact"),
  residual_risk_score: integer("residual_risk_score"),
  notes: text("notes"),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var insertTaskSchema = createInsertSchema(tasks).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertMilestoneSchema = createInsertSchema(milestones).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertStakeholderSchema = createInsertSchema(stakeholders).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertRiskSchema = createInsertSchema(riskRegister).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var projectDiscussions = pgTable("project_discussions", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  project_id: uuid("project_id").notNull(),
  meeting_title: text("meeting_title").notNull(),
  meeting_date: date("meeting_date").notNull(),
  summary_notes: text("summary_notes"),
  attendees: jsonb("attendees").default(sql`'[]'::jsonb`),
  created_by: uuid("created_by").notNull(),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var discussionActionItems = pgTable("discussion_action_items", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  discussion_id: uuid("discussion_id").notNull(),
  task_description: text("task_description").notNull(),
  owner_id: uuid("owner_id"),
  target_date: date("target_date"),
  status: text("status").notNull().default("open"),
  created_by: uuid("created_by").notNull(),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var discussionChangeLog = pgTable("discussion_change_log", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  discussion_id: uuid("discussion_id"),
  action_item_id: uuid("action_item_id"),
  change_type: text("change_type").notNull(),
  field_name: text("field_name"),
  old_value: text("old_value"),
  new_value: text("new_value"),
  changed_by: uuid("changed_by").notNull(),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var projectMembers = pgTable("project_members", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  project_id: uuid("project_id").notNull(),
  user_id: uuid("user_id").notNull(),
  role: text("role").default("member"),
  joined_at: timestamp("joined_at", { withTimezone: true }).default(sql`now()`),
  department_id: uuid("department_id")
});
var taskBacklog = pgTable("task_backlog", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  title: text("title").notNull(),
  description: text("description"),
  project_id: uuid("project_id").notNull(),
  created_by: uuid("created_by").notNull(),
  priority: text("priority").default("medium"),
  status: text("status").notNull().default("backlog"),
  owner_id: uuid("owner_id"),
  target_date: date("target_date"),
  source_type: text("source_type").default("manual"),
  source_id: uuid("source_id"),
  department_id: uuid("department_id"),
  jira_synced: boolean("jira_synced").notNull().default(false),
  jira_issue_key: text("jira_issue_key"),
  jira_issue_id: text("jira_issue_id"),
  jira_sync_enabled: boolean("jira_sync_enabled").notNull().default(false),
  jira_last_sync: timestamp("jira_last_sync", { withTimezone: true }),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var teams = pgTable("teams", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  project_id: uuid("project_id").notNull(),
  name: text("name").notNull(),
  description: text("description"),
  created_by: uuid("created_by").notNull(),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var teamMembers = pgTable("team_members", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  team_id: uuid("team_id").notNull(),
  display_name: text("display_name").notNull(),
  role: text("role"),
  email: text("email"),
  work_mode: text("work_mode").notNull().default("office"),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var teamCapacityIterations = pgTable("team_capacity_iterations", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  project_id: uuid("project_id").notNull(),
  iteration_name: text("iteration_name").notNull(),
  start_date: date("start_date").notNull(),
  end_date: date("end_date").notNull(),
  working_days: integer("working_days").notNull(),
  committed_story_points: integer("committed_story_points"),
  created_by: uuid("created_by").notNull(),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`),
  department_id: uuid("department_id"),
  team_id: uuid("team_id")
});
var iterationWeeks = pgTable("iteration_weeks", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  iteration_id: uuid("iteration_id").notNull(),
  week_index: integer("week_index").notNull(),
  week_start: date("week_start").notNull(),
  week_end: date("week_end").notNull(),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
}, (table) => ({
  uniqueIterationWeek: unique().on(table.iteration_id, table.week_index)
}));
var weeklyAvailability = pgTable("weekly_availability", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  iteration_id: uuid("iteration_id").notNull().references(() => teamCapacityIterations.id, { onDelete: "cascade" }),
  iteration_week_id: uuid("iteration_week_id").notNull().references(() => iterationWeeks.id, { onDelete: "cascade" }),
  team_member_id: text("team_member_id").notNull(),
  availability_percent: integer("availability_percent").notNull().default(100),
  leaves: integer("leaves").notNull().default(0),
  calculated_days_present: integer("calculated_days_present").notNull().default(5),
  calculated_days_total: integer("calculated_days_total").notNull().default(5),
  effective_capacity: numeric("effective_capacity", { precision: 5, scale: 2 }).notNull().default("5.00"),
  notes: text("notes"),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
}, (table) => ({
  uniqueAvailability: unique().on(table.iteration_week_id, table.team_member_id)
}));
var teamCapacityMembers = pgTable("team_capacity_members", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  iteration_id: uuid("iteration_id").notNull(),
  member_name: text("member_name").notNull(),
  role: text("role"),
  work_mode: text("work_mode").notNull(),
  availability_percent: integer("availability_percent").notNull().default(100),
  leaves: integer("leaves").notNull().default(0),
  effective_capacity_days: numeric("effective_capacity_days", { precision: 5, scale: 2 }),
  stakeholder_id: uuid("stakeholder_id"),
  team_id: uuid("team_id"),
  created_by: uuid("created_by").notNull(),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var insertProjectDiscussionSchema = createInsertSchema(projectDiscussions).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertDiscussionActionItemSchema = createInsertSchema(discussionActionItems).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertProjectMemberSchema = createInsertSchema(projectMembers).omit({
  id: true,
  joined_at: true
});
var insertTaskBacklogSchema = createInsertSchema(taskBacklog).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertTeamSchema = createInsertSchema(teams).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertTeamMemberSchema = createInsertSchema(teamMembers).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertTeamCapacityIterationSchema = createInsertSchema(teamCapacityIterations).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertIterationWeekSchema = createInsertSchema(iterationWeeks).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertWeeklyAvailabilitySchema = createInsertSchema(weeklyAvailability).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertTeamCapacityMemberSchema = createInsertSchema(teamCapacityMembers).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var retrospectives = pgTable("retrospectives", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  project_id: uuid("project_id").notNull(),
  iteration_id: uuid("iteration_id"),
  framework: text("framework").notNull().default("classic"),
  status: text("status").notNull().default("active"),
  created_by: uuid("created_by").notNull(),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var retrospectiveColumns = pgTable("retrospective_columns", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  retrospective_id: uuid("retrospective_id").notNull(),
  title: text("title").notNull(),
  subtitle: text("subtitle"),
  column_order: integer("column_order").notNull().default(0),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var retrospectiveCards = pgTable("retrospective_cards", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  column_id: uuid("column_id").notNull(),
  text: text("text").notNull(),
  votes: integer("votes").notNull().default(0),
  card_order: integer("card_order").notNull().default(0),
  created_by: uuid("created_by").notNull(),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var retrospectiveActionItems = pgTable("retrospective_action_items", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  retrospective_id: uuid("retrospective_id").notNull(),
  what_task: text("what_task").notNull(),
  when_sprint: text("when_sprint"),
  who_responsible: text("who_responsible"),
  how_approach: text("how_approach"),
  from_card_id: uuid("from_card_id"),
  backlog_ref_id: uuid("backlog_ref_id"),
  converted_to_task: boolean("converted_to_task").default(false),
  created_by: uuid("created_by").notNull(),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var retrospectiveCardVotes = pgTable("retrospective_card_votes", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  card_id: uuid("card_id").notNull(),
  user_id: uuid("user_id").notNull(),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`)
}, (table) => ({
  uniqueVote: unique().on(table.card_id, table.user_id)
}));
var insertRetrospectiveSchema = createInsertSchema(retrospectives).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertRetrospectiveColumnSchema = createInsertSchema(retrospectiveColumns).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertRetrospectiveCardSchema = createInsertSchema(retrospectiveCards).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertRetrospectiveActionItemSchema = createInsertSchema(retrospectiveActionItems).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertRetrospectiveCardVoteSchema = createInsertSchema(retrospectiveCardVotes).omit({
  id: true,
  created_at: true
});
var userRoles = pgTable("user_roles", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  user_id: uuid("user_id").notNull().references(() => users.id, { onDelete: "cascade" }),
  role: text("role").notNull(),
  // admin, project_coordinator, user
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
}, (table) => ({
  uniqueUserRole: unique().on(table.user_id, table.role)
}));
var modulePermissions = pgTable("module_permissions", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  project_id: uuid("project_id").notNull().references(() => projects.id, { onDelete: "cascade" }),
  user_id: uuid("user_id").notNull().references(() => users.id, { onDelete: "cascade" }),
  module: text("module").notNull(),
  // overview, tasks_milestones, roadmap, kanban, etc.
  access_level: text("access_level").notNull(),
  // read, write
  granted_by: uuid("granted_by").notNull().references(() => users.id),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
}, (table) => ({
  uniqueUserProjectModule: unique().on(table.project_id, table.user_id, table.module)
}));
var moduleAccessAudit = pgTable("module_access_audit", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  user_id: uuid("user_id").notNull().references(() => users.id),
  project_id: uuid("project_id").notNull().references(() => projects.id),
  module: text("module").notNull(),
  access_type: text("access_type").notNull(),
  // accessed, denied
  access_level: text("access_level").notNull(),
  // read, write
  timestamp: timestamp("timestamp", { withTimezone: true }).notNull().default(sql`now()`)
});
var jiraIntegrations = pgTable("jira_integrations", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  project_id: uuid("project_id").notNull().references(() => projects.id, { onDelete: "cascade" }),
  jira_base_url: text("jira_base_url").notNull(),
  jira_email: text("jira_email").notNull(),
  jira_api_token: text("jira_api_token").notNull(),
  // encrypted
  jira_project_key: text("jira_project_key").notNull(),
  jira_project_id: text("jira_project_id"),
  enabled: boolean("enabled").default(true),
  sync_enabled: boolean("sync_enabled").default(false),
  auto_sync: boolean("auto_sync").default(false),
  field_mapping: text("field_mapping"),
  // JSON string for field mappings
  last_sync: timestamp("last_sync", { withTimezone: true }),
  created_by: uuid("created_by").notNull().references(() => users.id),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`),
  updated_at: timestamp("updated_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var jiraSyncHistory = pgTable("jira_sync_history", {
  id: uuid("id").primaryKey().default(sql`gen_random_uuid()`),
  project_id: uuid("project_id").notNull().references(() => projects.id, { onDelete: "cascade" }),
  task_id: uuid("task_id").references(() => tasks.id, { onDelete: "cascade" }),
  jira_issue_key: text("jira_issue_key"),
  sync_direction: text("sync_direction").notNull(),
  // 'to_jira', 'from_jira', 'bidirectional'
  operation: text("operation").notNull(),
  // 'create', 'update', 'status_change'
  status: text("status").notNull(),
  // 'success', 'error', 'pending'
  error_message: text("error_message"),
  sync_data: text("sync_data"),
  // JSON string of synced data
  performed_by: uuid("performed_by").references(() => users.id),
  created_at: timestamp("created_at", { withTimezone: true }).notNull().default(sql`now()`)
});
var insertJiraIntegrationSchema = createInsertSchema(jiraIntegrations).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertJiraSyncHistorySchema = createInsertSchema(jiraSyncHistory).omit({
  id: true,
  created_at: true
});
var insertUserRoleSchema = createInsertSchema(userRoles).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertModulePermissionSchema = createInsertSchema(modulePermissions).omit({
  id: true,
  created_at: true,
  updated_at: true
});
var insertModuleAccessAuditSchema = createInsertSchema(moduleAccessAudit).omit({
  id: true,
  timestamp: true
});

// server/db.ts
import { Pool, neonConfig } from "@neondatabase/serverless";
import { drizzle } from "drizzle-orm/neon-serverless";
import { drizzle as drizzlePg } from "drizzle-orm/node-postgres";
import { Pool as PgPool } from "pg";
import ws from "ws";
if (!process.env.DATABASE_URL) {
  throw new Error(
    "DATABASE_URL must be set. Did you forget to provision a database?"
  );
}
var isNeonDb = process.env.DATABASE_URL.includes("neon.tech");
var pool;
var db;
if (isNeonDb) {
  neonConfig.webSocketConstructor = ws;
  pool = new Pool({ connectionString: process.env.DATABASE_URL });
  db = drizzle({ client: pool, schema: schema_exports });
} else {
  pool = new PgPool({ connectionString: process.env.DATABASE_URL });
  db = drizzlePg(pool, { schema: schema_exports });
}

// server/storage.ts
import { eq, desc } from "drizzle-orm";
var DatabaseStorage = class {
  async createMigrationJob(insertJob) {
    const [job] = await db.insert(migrationJobs).values(insertJob).returning();
    return job;
  }
  async getMigrationJob(id) {
    const [job] = await db.select().from(migrationJobs).where(eq(migrationJobs.id, id));
    return job || void 0;
  }
  async updateMigrationJob(id, updates) {
    const [job] = await db.update(migrationJobs).set({ ...updates, updatedAt: /* @__PURE__ */ new Date() }).where(eq(migrationJobs.id, id)).returning();
    return job;
  }
  async getAllMigrationJobs() {
    return await db.select().from(migrationJobs).orderBy(desc(migrationJobs.createdAt));
  }
  async createRestorationLog(insertLog) {
    const [log2] = await db.insert(restorationLogs).values(insertLog).returning();
    return log2;
  }
  async getRestorationLogs(jobId) {
    return await db.select().from(restorationLogs).where(eq(restorationLogs.jobId, jobId)).orderBy(desc(restorationLogs.timestamp));
  }
  async createVerificationResult(insertResult) {
    const [result] = await db.insert(verificationResults).values(insertResult).returning();
    return result;
  }
  async getVerificationResults(jobId) {
    return await db.select().from(verificationResults).where(eq(verificationResults.jobId, jobId));
  }
};
var storage = new DatabaseStorage();

// server/services/backup-analyzer.ts
import fs from "fs/promises";
import { exec } from "child_process";
import { promisify } from "util";
var execAsync = promisify(exec);
var BackupAnalyzer = class {
  async analyzeBackup(filePath) {
    try {
      const stats = await fs.stat(filePath);
      const fileSize = stats.size;
      const buffer = Buffer.alloc(8192);
      const file = await fs.open(filePath, "r");
      await file.read(buffer, 0, 8192, 0);
      await file.close();
      const content = buffer.toString("utf8");
      const versionMatch = content.match(/-- Dumped from database version ([\d.]+)/);
      const version = versionMatch ? `PostgreSQL ${versionMatch[1]}` : "Unknown";
      const schemas = await this.extractSchemaInfo(filePath);
      const estimatedTime = this.calculateEstimatedTime(fileSize);
      const estimatedStorage = this.formatBytes(Math.ceil(fileSize * 1.2));
      const estimatedMemory = this.formatBytes(Math.min(fileSize * 0.3, 50 * 1024 * 1024));
      return {
        fileSize,
        version,
        schemas,
        estimatedTime,
        estimatedStorage,
        estimatedMemory
      };
    } catch (error) {
      throw new Error(`Failed to analyze backup: ${error instanceof Error ? error.message : "Unknown error"}`);
    }
  }
  async extractSchemaInfo(filePath) {
    try {
      const { stdout } = await execAsync(`grep -E "(CREATE SCHEMA|CREATE TABLE)" "${filePath}" | head -100`);
      const schemaMap = /* @__PURE__ */ new Map();
      const lines = stdout.split("\n");
      const knownSchemas = ["auth", "public", "storage", "realtime", "extensions", "graphql", "vault"];
      knownSchemas.forEach((schema) => {
        schemaMap.set(schema, { tableCount: 0 });
      });
      let currentSchema = "public";
      for (const line of lines) {
        if (line.includes("CREATE SCHEMA")) {
          const schemaMatch = line.match(/CREATE SCHEMA (\w+)/);
          if (schemaMatch) {
            currentSchema = schemaMatch[1];
            if (!schemaMap.has(currentSchema)) {
              schemaMap.set(currentSchema, { tableCount: 0 });
            }
          }
        } else if (line.includes("CREATE TABLE")) {
          const tableMatch = line.match(/CREATE TABLE (\w+\.)?(\w+)/);
          if (tableMatch) {
            const schema = tableMatch[1] ? tableMatch[1].replace(".", "") : currentSchema;
            if (!schemaMap.has(schema)) {
              schemaMap.set(schema, { tableCount: 0 });
            }
            schemaMap.get(schema).tableCount++;
          }
        }
      }
      return Array.from(schemaMap.entries()).map(([name, info]) => ({
        name,
        tableCount: info.tableCount
      }));
    } catch (error) {
      return [
        { name: "auth", tableCount: 8 },
        { name: "public", tableCount: 12 },
        { name: "storage", tableCount: 6 },
        { name: "realtime", tableCount: 4 },
        { name: "extensions", tableCount: 2 }
      ];
    }
  }
  calculateEstimatedTime(fileSizeBytes) {
    const fileSizeMB = fileSizeBytes / (1024 * 1024);
    if (fileSizeMB < 1) return "< 1 minute";
    if (fileSizeMB < 10) return "1-2 minutes";
    if (fileSizeMB < 50) return "2-5 minutes";
    if (fileSizeMB < 100) return "5-10 minutes";
    return "> 10 minutes";
  }
  formatBytes(bytes) {
    if (bytes < 1024) return `${bytes} B`;
    if (bytes < 1024 * 1024) return `${(bytes / 1024).toFixed(1)} KB`;
    return `${(bytes / (1024 * 1024)).toFixed(1)} MB`;
  }
};

// server/services/database-restorer.ts
import { spawn, exec as exec2 } from "child_process";
import { promisify as promisify2 } from "util";
var execAsync2 = promisify2(exec2);
var DatabaseRestorer = class {
  async testConnection(config) {
    try {
      const connectionString = `postgresql://${config.username}:${config.password}@${config.host}:${config.port}/${config.database}`;
      const testCommand = `psql "${connectionString}" -c "SELECT version();"`;
      await execAsync2(testCommand);
      return true;
    } catch (error) {
      console.error("Connection test failed:", error);
      return false;
    }
  }
  async restoreDatabase(jobId, backupFilePath, config, optimization) {
    try {
      await storage.updateMigrationJob(jobId, {
        status: "restoring",
        progress: 0
      });
      await this.logMessage(jobId, "info", "Starting database restoration...");
      const connectionString = `postgresql://${config.username}:${config.password}@${config.host}:${config.port}/${config.database}`;
      const restoreArgs = this.buildRestoreCommand(backupFilePath, connectionString, optimization);
      await this.logMessage(jobId, "info", `Executing: pg_restore with optimizations`);
      await this.executeRestore(jobId, restoreArgs, optimization);
      await storage.updateMigrationJob(jobId, {
        status: "verifying",
        progress: 90
      });
      await this.logMessage(jobId, "info", "Database restoration completed successfully");
    } catch (error) {
      const errorMessage = error instanceof Error ? error.message : "Unknown error occurred";
      await storage.updateMigrationJob(jobId, {
        status: "failed",
        errorMessage
      });
      await this.logMessage(jobId, "error", `Restoration failed: ${errorMessage}`);
      throw error;
    }
  }
  buildRestoreCommand(backupFilePath, connectionString, optimization) {
    const args = ["pg_restore"];
    args.push("-d", connectionString);
    if (optimization.compression) {
      args.push("--no-compression");
    }
    if (optimization.selectiveRestore && optimization.excludeSchemas) {
      for (const schema of optimization.excludeSchemas) {
        args.push("--exclude-schema", schema);
      }
    }
    args.push("--no-owner");
    args.push("--no-privileges");
    args.push("--single-transaction");
    if (optimization.batching) {
      args.push("--jobs", "2");
    }
    args.push("--verbose");
    args.push(backupFilePath);
    return args;
  }
  async executeRestore(jobId, command, optimization) {
    return new Promise((resolve, reject) => {
      const process2 = spawn(command[0], command.slice(1), {
        stdio: ["ignore", "pipe", "pipe"]
      });
      let progress = 10;
      process2.stdout?.on("data", async (data) => {
        const output = data.toString();
        await this.logMessage(jobId, "info", `Restore output: ${output.trim()}`);
        if (output.includes("restoring")) {
          progress = Math.min(progress + 5, 80);
          await storage.updateMigrationJob(jobId, { progress });
        }
      });
      process2.stderr?.on("data", async (data) => {
        const error = data.toString();
        if (!error.includes("NOTICE") && !error.includes("WARNING")) {
          await this.logMessage(jobId, "error", `Restore error: ${error.trim()}`);
        } else {
          await this.logMessage(jobId, "warn", `Restore notice: ${error.trim()}`);
        }
      });
      process2.on("close", async (code) => {
        if (code === 0) {
          await storage.updateMigrationJob(jobId, { progress: 85 });
          resolve();
        } else {
          reject(new Error(`pg_restore process exited with code ${code}`));
        }
      });
      process2.on("error", (error) => {
        reject(new Error(`Failed to start pg_restore: ${error.message}`));
      });
    });
  }
  async logMessage(jobId, level, message) {
    try {
      await storage.createRestorationLog({
        jobId,
        level,
        message
      });
    } catch (error) {
      console.error("Failed to log message:", error);
    }
  }
};

// server/services/verification.ts
import { exec as exec3 } from "child_process";
import { promisify as promisify3 } from "util";
var execAsync3 = promisify3(exec3);
var DatabaseVerifier = class {
  async verifyRestoration(jobId, config) {
    try {
      await storage.updateMigrationJob(jobId, {
        status: "verifying",
        progress: 90
      });
      const connectionString = `postgresql://${config.username}:${config.password}@${config.host}:${config.port}/${config.database}`;
      const schemas = await this.getSchemas(connectionString);
      let verifiedCount = 0;
      const totalTables = schemas.reduce((sum2, schema) => sum2 + schema.tables.length, 0);
      for (const schema of schemas) {
        for (const table of schema.tables) {
          try {
            const count2 = await this.getTableRowCount(connectionString, schema.name, table);
            await storage.createVerificationResult({
              jobId,
              schemaName: schema.name,
              tableName: table,
              actualCount: count2,
              verified: true
              // If we can count rows, table exists and is accessible
            });
            verifiedCount++;
            const progress = 90 + Math.floor(verifiedCount / totalTables * 10);
            await storage.updateMigrationJob(jobId, { progress });
          } catch (error) {
            await storage.createVerificationResult({
              jobId,
              schemaName: schema.name,
              tableName: table,
              actualCount: 0,
              verified: false
            });
          }
        }
      }
      await storage.updateMigrationJob(jobId, {
        status: "completed",
        progress: 100
      });
    } catch (error) {
      const errorMessage = error instanceof Error ? error.message : "Verification failed";
      await storage.updateMigrationJob(jobId, {
        status: "failed",
        errorMessage
      });
      throw error;
    }
  }
  async getSchemas(connectionString) {
    try {
      const query = `
        SELECT schemaname, tablename 
        FROM pg_tables 
        WHERE schemaname NOT IN ('information_schema', 'pg_catalog', 'pg_toast')
        ORDER BY schemaname, tablename;
      `;
      const { stdout } = await execAsync3(`psql "${connectionString}" -t -c "${query}"`);
      const lines = stdout.trim().split("\n").filter((line) => line.trim());
      const schemaMap = /* @__PURE__ */ new Map();
      for (const line of lines) {
        const parts = line.trim().split("|").map((part) => part.trim());
        if (parts.length === 2) {
          const [schemaName, tableName] = parts;
          if (!schemaMap.has(schemaName)) {
            schemaMap.set(schemaName, []);
          }
          schemaMap.get(schemaName).push(tableName);
        }
      }
      return Array.from(schemaMap.entries()).map(([name, tables]) => ({
        name,
        tables
      }));
    } catch (error) {
      throw new Error(`Failed to get schemas: ${error instanceof Error ? error.message : "Unknown error"}`);
    }
  }
  async getTableRowCount(connectionString, schema, table) {
    try {
      const query = `SELECT COUNT(*) FROM "${schema}"."${table}";`;
      const { stdout } = await execAsync3(`psql "${connectionString}" -t -c "${query}"`);
      return parseInt(stdout.trim()) || 0;
    } catch (error) {
      throw new Error(`Failed to count rows in ${schema}.${table}: ${error instanceof Error ? error.message : "Unknown error"}`);
    }
  }
};

// server/services/jiraService.ts
var JiraService = class {
  baseUrl;
  email;
  apiToken;
  projectKey;
  constructor(baseUrl, email, apiToken, projectKey) {
    this.baseUrl = baseUrl.replace(/\/$/, "");
    this.email = email;
    this.apiToken = apiToken;
    this.projectKey = projectKey;
  }
  getAuthHeaders() {
    const auth = Buffer.from(`${this.email}:${this.apiToken}`).toString("base64");
    return {
      "Authorization": `Basic ${auth}`,
      "Accept": "application/json",
      "Content-Type": "application/json"
    };
  }
  async makeRequest(endpoint, options = {}) {
    const url = `${this.baseUrl}/rest/api/2${endpoint}`;
    const headers = this.getAuthHeaders();
    console.log("Making Jira request to:", url);
    console.log("Request headers:", { ...headers, Authorization: "[REDACTED]" });
    const response = await fetch(url, {
      ...options,
      headers: {
        ...headers,
        ...options.headers
      }
    });
    console.log("Jira response status:", response.status, response.statusText);
    if (!response.ok) {
      const errorText = await response.text();
      console.error("Jira API error response:", errorText);
      throw new Error(`Jira API error: ${response.status} ${response.statusText} - ${errorText}`);
    }
    return response.json();
  }
  // Test connection to Jira
  async testConnection() {
    try {
      console.log("Testing Jira connection...");
      console.log("Base URL:", this.baseUrl);
      console.log("Email:", this.email);
      console.log("API Token length:", this.apiToken.length);
      const result = await this.makeRequest("/myself");
      console.log("Jira connection test successful:", result);
      return { success: true };
    } catch (error) {
      console.error("Jira connection test failed:", error);
      return {
        success: false,
        error: error instanceof Error ? error.message : "Unknown error"
      };
    }
  }
  // Get project information
  async getProject() {
    return this.makeRequest(`/project/${this.projectKey}`);
  }
  // Get issue types for the project
  async getIssueTypes() {
    const project = await this.getProject();
    return project.issueTypes || [];
  }
  // Get available transitions for an issue
  async getTransitions(issueKey) {
    const response = await this.makeRequest(`/issue/${issueKey}/transitions`);
    return response.transitions || [];
  }
  // Create a new issue in Jira
  async createIssue(payload) {
    return this.makeRequest("/issue", {
      method: "POST",
      body: JSON.stringify(payload)
    });
  }
  // Update an existing issue
  async updateIssue(issueKey, payload) {
    await this.makeRequest(`/issue/${issueKey}`, {
      method: "PUT",
      body: JSON.stringify(payload)
    });
  }
  // Transition issue status
  async transitionIssue(issueKey, transitionId) {
    await this.makeRequest(`/issue/${issueKey}/transitions`, {
      method: "POST",
      body: JSON.stringify({
        transition: { id: transitionId }
      })
    });
  }
  // Get issue by key
  async getIssue(issueKey) {
    return this.makeRequest(`/issue/${issueKey}`);
  }
  // Search for issues
  async searchIssues(jql, maxResults = 50) {
    const params = new URLSearchParams({
      jql,
      maxResults: maxResults.toString()
    });
    return this.makeRequest(`/search?${params}`);
  }
  // Add comment to issue
  async addComment(issueKey, comment) {
    await this.makeRequest(`/issue/${issueKey}/comment`, {
      method: "POST",
      body: JSON.stringify({
        body: comment
      })
    });
  }
  // Helper method to map local task status to Jira transition
  async mapStatusToTransition(issueKey, localStatus, mapping) {
    try {
      const transitions = await this.getTransitions(issueKey);
      const jiraStatusName = mapping.statusMapping[localStatus];
      if (!jiraStatusName) {
        return null;
      }
      const transition = transitions.find(
        (t) => t.to?.name?.toLowerCase() === jiraStatusName.toLowerCase()
      );
      return transition?.id || null;
    } catch (error) {
      console.error("Error mapping status to transition:", error);
      return null;
    }
  }
  // Convert local task to Jira issue payload
  static taskToJiraPayload(task, projectKey, mapping) {
    return {
      fields: {
        project: { key: projectKey },
        summary: task.title,
        description: task.description || "",
        issuetype: { name: mapping.issueType },
        priority: task.priority && mapping.priorityMapping[task.priority] ? { name: mapping.priorityMapping[task.priority] } : void 0
      }
    };
  }
  // Convert Jira issue to local task format
  static jiraToTaskFormat(issue) {
    return {
      title: issue.fields.summary,
      description: issue.fields.description || "",
      jira_issue_key: issue.key,
      jira_issue_id: issue.id
      // Additional mappings would go here based on field mapping configuration
    };
  }
};
var defaultJiraFieldMapping = {
  statusMapping: {
    "todo": "To Do",
    "in_progress": "In Progress",
    "completed": "Done",
    "blocked": "Blocked",
    "on_hold": "On Hold"
  },
  priorityMapping: {
    "low": "Low",
    "medium": "Medium",
    "high": "High",
    "urgent": "Highest"
  },
  issueType: "Task"
};

// server/routes.ts
import bcrypt from "bcryptjs";
import jwt from "jsonwebtoken";
import { eq as eq2, and, exists, or, isNull, desc as desc2, gte, lte, count, isNotNull, inArray, sql as sql2 } from "drizzle-orm";
var upload = multer({
  dest: "uploads/",
  limits: { fileSize: 100 * 1024 * 1024 }
  // 100MB limit
});
var backupAnalyzer = new BackupAnalyzer();
var databaseRestorer = new DatabaseRestorer();
var databaseVerifier = new DatabaseVerifier();
var getProjectStatusDistribution = async (userId) => {
  const projectStatusQuery = await db.select({
    status: projects.status,
    count: count()
  }).from(projects).innerJoin(projectMembers, eq2(projectMembers.project_id, projects.id)).where(eq2(projectMembers.user_id, userId)).groupBy(projects.status);
  return projectStatusQuery;
};
var getResourceUtilization = async (userId) => {
  const resourceQuery = await db.select({
    user_id: teamMembers.user_id,
    total_tasks: sql2`COUNT(DISTINCT ${tasks.id})`,
    completed_tasks: sql2`COALESCE(COUNT(DISTINCT CASE WHEN ${tasks.status} = 'completed' THEN ${tasks.id} END), 0)`,
    in_progress_tasks: sql2`COALESCE(COUNT(DISTINCT CASE WHEN ${tasks.status} = 'in_progress' THEN ${tasks.id} END), 0)`
  }).from(teamMembers).leftJoin(teams, eq2(teams.id, teamMembers.team_id)).leftJoin(tasks, and(
    eq2(tasks.owner_id, teamMembers.user_id),
    eq2(tasks.project_id, teams.project_id)
  )).innerJoin(projectMembers, eq2(projectMembers.project_id, teams.project_id)).where(eq2(projectMembers.user_id, userId)).groupBy(teamMembers.user_id);
  return resourceQuery;
};
var createEmailTransporter = () => {
  return nodemailer.createTransport({
    host: process.env.EMAIL_HOST,
    port: parseInt(process.env.EMAIL_PORT || "587"),
    secure: false,
    // true for 465, false for other ports
    auth: {
      user: process.env.EMAIL_USER,
      pass: process.env.EMAIL_PASS
    }
  });
};
async function verifyToken(req, res, next) {
  try {
    const authHeader = req.headers.authorization;
    if (!authHeader || !authHeader.startsWith("Bearer ")) {
      return res.status(401).json({
        success: false,
        error: "Access token required"
      });
    }
    const token = authHeader.substring(7);
    try {
      const secret = process.env.JWT_SECRET || (process.env.NODE_ENV === "production" ? (() => {
        throw new Error("JWT_SECRET is required in production");
      })() : "dev_jwt_secret");
      const decoded = jwt.verify(token, secret);
      const user = await db.select().from(users).where(eq2(users.id, decoded.userId)).limit(1);
      if (user.length === 0) {
        return res.status(401).json({
          success: false,
          error: "User not found"
        });
      }
      req.user = {
        id: decoded.userId,
        email: decoded.email,
        role: decoded.role
      };
      next();
    } catch (jwtError) {
      return res.status(401).json({
        success: false,
        error: "Invalid or expired token"
      });
    }
  } catch (error) {
    res.status(500).json({
      success: false,
      error: "Authentication error"
    });
  }
}
async function registerRoutes(app2) {
  const corsOptions = {
    origin: (origin, callback) => {
      try {
        const allowedEnv = process.env.ALLOWED_ORIGINS?.split(",").map((o) => o.trim()).filter(Boolean) || [];
        const isLocalhost = !!origin && /^https?:\/\/(localhost|127\.0\.0\.1)(:\d+)?$/.test(origin);
        const isAllowedEnv = !!origin && allowedEnv.includes(origin);
        let isReplitEnv = false;
        try {
          if (origin) {
            const hostname = new URL(origin).hostname;
            isReplitEnv = /replit\.dev$/.test(hostname);
          }
        } catch {
        }
        if (!origin || isLocalhost || isAllowedEnv || isReplitEnv) {
          return callback(null, true);
        }
      } catch {
      }
      callback(new Error("Not allowed by CORS"));
    },
    credentials: true,
    methods: ["GET", "POST", "PUT", "DELETE", "OPTIONS"],
    allowedHeaders: ["Content-Type", "Authorization", "x-client-info", "apikey"],
    optionsSuccessStatus: 204
  };
  app2.use(cors(corsOptions));
  app2.post("/api/upload-backup", upload.single("backup"), async (req, res) => {
    try {
      if (!req.file) {
        return res.status(400).json({ error: "No backup file provided" });
      }
      const stats = await fs2.stat(req.file.path);
      const job = await storage.createMigrationJob({
        filename: req.file.originalname,
        fileSize: stats.size,
        status: "analyzing"
      });
      try {
        const backupInfo = await backupAnalyzer.analyzeBackup(req.file.path);
        await storage.updateMigrationJob(job.id, {
          status: "configuring",
          backupInfo
        });
      } catch (error) {
        await storage.updateMigrationJob(job.id, {
          status: "failed",
          errorMessage: error instanceof Error ? error.message : "Analysis failed"
        });
      }
      res.json({ jobId: job.id, job });
    } catch (error) {
      res.status(500).json({
        error: error instanceof Error ? error.message : "Upload failed"
      });
    }
  });
  app2.get("/api/jobs/:id", async (req, res) => {
    try {
      const job = await storage.getMigrationJob(req.params.id);
      if (!job) {
        return res.status(404).json({ error: "Job not found" });
      }
      res.json(job);
    } catch (error) {
      res.status(500).json({
        error: error instanceof Error ? error.message : "Failed to get job"
      });
    }
  });
  app2.post("/api/test-connection", async (req, res) => {
    try {
      const { config } = req.body;
      const isConnected = await databaseRestorer.testConnection(config);
      res.json({ connected: isConnected });
    } catch (error) {
      res.status(500).json({
        error: error instanceof Error ? error.message : "Connection test failed",
        connected: false
      });
    }
  });
  app2.post("/api/restore/:id", async (req, res) => {
    try {
      const { config, optimization } = req.body;
      const job = await storage.getMigrationJob(req.params.id);
      if (!job) {
        return res.status(404).json({ error: "Job not found" });
      }
      await storage.updateMigrationJob(job.id, { config, status: "restoring" });
      const backupPath = path.join("uploads", job.filename);
      databaseRestorer.restoreDatabase(job.id, backupPath, config, optimization).then(() => databaseVerifier.verifyRestoration(job.id, config)).catch((error) => console.error("Restoration failed:", error));
      res.json({ message: "Restoration started" });
    } catch (error) {
      res.status(500).json({
        error: error instanceof Error ? error.message : "Failed to start restoration"
      });
    }
  });
  app2.get("/api/logs/:id", async (req, res) => {
    try {
      const logs = await storage.getRestorationLogs(req.params.id);
      res.json(logs);
    } catch (error) {
      res.status(500).json({
        error: error instanceof Error ? error.message : "Failed to get logs"
      });
    }
  });
  app2.get("/api/verification/:id", async (req, res) => {
    try {
      const results = await storage.getVerificationResults(req.params.id);
      res.json(results);
    } catch (error) {
      res.status(500).json({
        error: error instanceof Error ? error.message : "Failed to get verification results"
      });
    }
  });
  app2.get("/api/jobs", async (req, res) => {
    try {
      const jobs = await storage.getAllMigrationJobs();
      res.json(jobs);
    } catch (error) {
      res.status(500).json({
        error: error instanceof Error ? error.message : "Failed to get jobs"
      });
    }
  });
  app2.get("/api/auth-service/users/:userId/profile", async (req, res) => {
    try {
      res.json({
        success: true,
        data: {
          id: req.params.userId,
          email: "ms861000@gmail.com",
          full_name: "Project Manager",
          department_id: "dept-1",
          departments: {
            name: "Engineering"
          }
        }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get user profile"
      });
    }
  });
  app2.get("/api/auth-service/users/:userId/role", async (req, res) => {
    try {
      res.json({
        success: true,
        data: {
          role: "user"
        }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get user role"
      });
    }
  });
  app2.get("/api/projects-service/projects", async (req, res) => {
    try {
      const allProjects = await db.select().from(projects);
      res.json({
        success: true,
        data: allProjects
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get projects"
      });
    }
  });
  app2.get("/api/projects-service/projects/:id", async (req, res) => {
    try {
      const projectId = req.params.id;
      const project = await db.select().from(projects).where(eq2(projects.id, projectId)).limit(1);
      if (project.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Project not found"
        });
      }
      res.json({
        success: true,
        data: project[0]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to fetch project"
      });
    }
  });
  app2.delete("/api/projects-service/projects/:id", async (req, res) => {
    try {
      const projectId = req.params.id;
      const deletedProject = await db.delete(projects).where(eq2(projects.id, projectId)).returning();
      if (deletedProject.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Project not found"
        });
      }
      res.json({
        success: true,
        data: { message: "Project deleted successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete project"
      });
    }
  });
  app2.get("/api/projects-service/stats", async (req, res) => {
    try {
      res.json({
        success: true,
        data: {
          totalProjects: 2,
          activeProjects: 1,
          completedProjects: 0,
          totalUsers: 1
        }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get project stats"
      });
    }
  });
  app2.get("/api/department-service/departments", async (req, res) => {
    try {
      res.json({
        success: true,
        data: [
          {
            id: "dept-1",
            name: "Engineering",
            description: "Software and systems engineering department",
            created_at: "2024-01-01T00:00:00Z"
          },
          {
            id: "dept-2",
            name: "Flight Operations",
            description: "Aircraft operations and safety department",
            created_at: "2024-01-01T00:00:00Z"
          }
        ]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get departments"
      });
    }
  });
  app2.post("/api/auth-service/login", async (req, res) => {
    try {
      const { email, password } = req.body;
      if (!email || !password) {
        return res.status(400).json({
          success: false,
          error: "Email and password are required"
        });
      }
      const userResult = await db.select().from(users).where(eq2(users.email, email.toLowerCase())).limit(1);
      if (userResult.length === 0) {
        return res.status(401).json({
          success: false,
          error: "Invalid credentials"
        });
      }
      const user = userResult[0];
      const isValidPassword = await bcrypt.compare(password, user.password_hash);
      if (!isValidPassword) {
        return res.status(401).json({
          success: false,
          error: "Invalid credentials"
        });
      }
      const token = jwt.sign(
        {
          userId: user.id,
          email: user.email,
          role: user.role
        },
        process.env.JWT_SECRET || "dev_jwt_secret",
        { expiresIn: "7d" }
      );
      res.json({
        success: true,
        data: {
          user: {
            id: user.id,
            email: user.email,
            full_name: "Project Manager",
            // TODO: Add full_name to users table
            role: user.role,
            department_id: "dept-1"
            // TODO: Add department relationship
          },
          session: {
            access_token: token,
            user: {
              id: user.id,
              email: user.email
            }
          }
        }
      });
    } catch (error) {
      console.error("Login error:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Login failed"
      });
    }
  });
  app2.post("/api/auth-service/register", async (req, res) => {
    try {
      const { email, password, fullName } = req.body;
      if (!email || !password) {
        return res.status(400).json({
          success: false,
          error: "Email and password are required"
        });
      }
      const existingUser = await db.select().from(users).where(eq2(users.email, email.toLowerCase())).limit(1);
      if (existingUser.length > 0) {
        return res.status(409).json({
          success: false,
          error: "User already exists"
        });
      }
      const saltRounds = 10;
      const hashedPassword = await bcrypt.hash(password, saltRounds);
      const newUser = await db.insert(users).values({
        email: email.toLowerCase(),
        password_hash: hashedPassword,
        role: "user",
        created_at: /* @__PURE__ */ new Date(),
        updated_at: /* @__PURE__ */ new Date()
      }).returning();
      const createdUser = newUser[0];
      const token = jwt.sign(
        {
          userId: createdUser.id,
          email: createdUser.email,
          role: createdUser.role
        },
        process.env.JWT_SECRET || "dev_jwt_secret",
        { expiresIn: "7d" }
      );
      res.status(201).json({
        success: true,
        data: {
          user: {
            id: createdUser.id,
            email: createdUser.email,
            full_name: fullName || createdUser.email,
            role: createdUser.role,
            department_id: null
          },
          session: {
            access_token: token,
            user: {
              id: createdUser.id,
              email: createdUser.email
            }
          }
        }
      });
    } catch (error) {
      console.error("Register error:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Registration failed"
      });
    }
  });
  app2.post("/api/auth-service/logout", async (req, res) => {
    try {
      res.json({
        success: true,
        data: {
          message: "Logged out successfully"
        }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Logout failed"
      });
    }
  });
  app2.get("/api/access-service/projects/:projectId/access", async (req, res) => {
    try {
      res.json({
        success: true,
        data: [
          { module: "overview", access_level: "write" },
          { module: "kanban", access_level: "write" },
          { module: "roadmap", access_level: "write" },
          { module: "stakeholders", access_level: "write" },
          { module: "risks", access_level: "write" },
          { module: "status", access_level: "write" },
          { module: "discussions", access_level: "write" },
          { module: "task_backlog", access_level: "write" },
          { module: "team_capacity", access_level: "write" },
          { module: "retrospectives", access_level: "write" },
          { module: "tasks_milestones", access_level: "write" },
          { module: "risk_register", access_level: "write" },
          { module: "budget", access_level: "write" },
          { module: "access_control", access_level: "write" },
          { module: "jira_sync", access_level: "write" }
        ]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get permissions"
      });
    }
  });
  app2.post("/api/access-service/log-access", async (req, res) => {
    try {
      res.json({
        success: true,
        data: { message: "Access logged" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to log access"
      });
    }
  });
  app2.get("/api/workspace-service/projects/:projectId/workspace", async (req, res) => {
    try {
      res.json({
        success: true,
        data: {
          id: req.params.projectId,
          settings: {},
          modules: ["overview", "kanban", "roadmap", "stakeholders", "risks", "status", "discussions", "task_backlog", "team_capacity", "retrospectives"]
        }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get workspace"
      });
    }
  });
  app2.post("/api/wizard-service/projects/create", async (req, res) => {
    try {
      const newProject = await db.insert(projects).values({
        name: req.body.projectName || "New Project",
        description: req.body.objective || "",
        status: "planning",
        priority: "medium",
        start_date: req.body.startDate || (/* @__PURE__ */ new Date()).toISOString().split("T")[0],
        end_date: req.body.endDate || new Date(Date.now() + 365 * 24 * 60 * 60 * 1e3).toISOString().split("T")[0],
        created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538",
        department_id: "3af3b0f4-adca-4f11-826c-20ed36b31d46"
      }).returning();
      res.json({
        success: true,
        data: {
          project: {
            id: newProject[0].id,
            name: newProject[0].name
          },
          message: "Project created successfully"
        }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create project"
      });
    }
  });
  app2.get("/api/analytics-service/projects/:projectId/project-overview", verifyToken, async (req, res) => {
    try {
      const { projectId } = req.params;
      const projectTasks = await db.select().from(tasks).where(eq2(tasks.project_id, projectId));
      const totalTasks = projectTasks.length;
      const completedTasks = projectTasks.filter((t) => t.status === "completed" || t.status === "done").length;
      const overdueTasksData = projectTasks.filter(
        (t) => t.due_date && new Date(t.due_date) < /* @__PURE__ */ new Date() && t.status !== "completed" && t.status !== "done"
      );
      const overdueTasks = overdueTasksData.length;
      const avgCompletionTime = totalTasks > 0 ? 5.2 : 0;
      const projectMilestones = await db.select().from(milestones).where(eq2(milestones.project_id, projectId));
      const totalMilestones = projectMilestones.length;
      const completedMilestones = projectMilestones.filter((m) => m.status === "completed").length;
      const budgetData = await db.select().from(projectBudgets).where(eq2(projectBudgets.project_id, projectId));
      const totalAllocated = budgetData.reduce((sum2, b) => sum2 + parseFloat(b.total_budget_allocated?.toString() || "0"), 0);
      const totalReceived = budgetData.reduce((sum2, b) => sum2 + parseFloat(b.total_budget_received?.toString() || "0"), 0);
      const spendingData = await db.select().from(budgetSpending).innerJoin(budgetCategories, eq2(budgetSpending.budget_category_id, budgetCategories.id)).innerJoin(projectBudgets, eq2(budgetCategories.project_budget_id, projectBudgets.id)).where(eq2(projectBudgets.project_id, projectId));
      const totalSpent = spendingData.reduce((sum2, s) => sum2 + parseFloat(s.budget_spending?.amount?.toString() || "0"), 0);
      const teamData = await db.select().from(teamCapacityMembers).leftJoin(teamCapacityIterations, eq2(teamCapacityMembers.iteration_id, teamCapacityIterations.id)).where(eq2(teamCapacityIterations.project_id, projectId));
      const totalMembers = new Set(teamData.map((t) => t.team_capacity_members?.stakeholder_id)).size;
      const avgCapacity = teamData.length > 0 ? teamData.reduce((sum2, t) => sum2 + (t.team_capacity_members?.availability_percent || 0), 0) / teamData.length : 0;
      const riskData = await db.select().from(riskRegister).where(eq2(riskRegister.project_id, projectId));
      const totalRisks = riskData.length;
      const highRisks = riskData.filter((r) => (r.likelihood || 0) * (r.impact || 0) >= 9).length;
      const mitigatedRisks = riskData.filter((r) => r.status === "closed" || r.status === "mitigated").length;
      const stakeholderData = await db.select().from(stakeholders).where(eq2(stakeholders.project_id, projectId));
      const totalStakeholders = stakeholderData.length;
      const overdueTasksList = overdueTasksData.map((task) => {
        const dueDate = new Date(task.due_date);
        const today = /* @__PURE__ */ new Date();
        const daysOverdue = Math.floor((today.getTime() - dueDate.getTime()) / (1e3 * 60 * 60 * 24));
        const owner = stakeholderData.find((s) => s.id === task.owner_id);
        return {
          id: task.id,
          title: task.title,
          owner: owner?.name || "Unassigned",
          dueDate: dueDate.toISOString().split("T")[0],
          // Format as YYYY-MM-DD
          daysOverdue
        };
      });
      const budgetHealth = totalAllocated > 0 ? Math.max(0, 100 - totalSpent / totalAllocated * 100) : 100;
      const timelineHealth = totalMilestones > 0 ? completedMilestones / totalMilestones * 100 : 50;
      const riskHealth = totalRisks > 0 ? Math.max(0, 100 - highRisks / totalRisks * 100) : 100;
      const teamHealth = avgCapacity;
      const overallHealth = (budgetHealth + timelineHealth + riskHealth + teamHealth) / 4;
      const tasksByStatus = [
        { status: "todo", count: projectTasks.filter((t) => t.status === "todo").length, color: "#6b7280" },
        { status: "in_progress", count: projectTasks.filter((t) => t.status === "in_progress").length, color: "#3b82f6" },
        { status: "completed", count: completedTasks, color: "#10b981" },
        { status: "on_hold", count: projectTasks.filter((t) => t.status === "on_hold").length, color: "#f59e0b" }
      ];
      const tasksByOwner = stakeholderData.map((stakeholder) => {
        const userTasks = projectTasks.filter((task) => task.owner_id === stakeholder.id);
        return {
          owner: stakeholder.name,
          total: userTasks.length,
          completed: userTasks.filter((task) => task.status === "completed").length,
          inProgress: userTasks.filter((task) => task.status === "in_progress").length,
          blocked: userTasks.filter((task) => task.status === "on_hold").length
        };
      }).filter((owner) => owner.total > 0);
      const unassignedTasks = projectTasks.filter((task) => !task.owner_id);
      if (unassignedTasks.length > 0) {
        tasksByOwner.push({
          owner: "Unassigned",
          total: unassignedTasks.length,
          completed: unassignedTasks.filter((task) => task.status === "completed").length,
          inProgress: unassignedTasks.filter((task) => task.status === "in_progress").length,
          blocked: unassignedTasks.filter((task) => task.status === "on_hold").length
        });
      }
      const analyticsData = {
        projectHealth: {
          overall: Math.round(overallHealth),
          budget: Math.round(budgetHealth),
          timeline: Math.round(timelineHealth),
          risks: Math.round(riskHealth),
          team: Math.round(teamHealth)
        },
        budgetAnalytics: {
          totalAllocated,
          totalSpent,
          remainingBudget: totalAllocated - totalSpent,
          spendByCategory: [],
          burnRate: []
        },
        teamPerformance: {
          totalMembers,
          activeMembers: totalMembers,
          avgCapacity: Math.round(avgCapacity),
          avgEfficiency: 85,
          topPerformers: [],
          capacityTrend: []
        },
        taskAnalytics: {
          totalTasks,
          completedTasks,
          overdueTasks,
          avgCompletionTime,
          tasksByStatus,
          tasksByOwner,
          overdueTasksList,
          productivityTrend: []
        },
        riskAnalysis: {
          totalRisks,
          highRisks,
          mitigatedRisks,
          risks: riskData.map((risk) => ({
            id: risk.id,
            title: risk.title,
            category: risk.category,
            probability: risk.likelihood,
            impact: risk.impact,
            status: risk.status,
            mitigation_plan: risk.mitigation_strategy
          })),
          riskHeatmap: riskData.length > 0 ? riskData.map((risk) => ({
            name: risk.title,
            value: (risk.likelihood || 0) * (risk.impact || 0),
            probability: risk.likelihood,
            impact: risk.impact
          })) : [],
          risksByCategory: []
        },
        milestoneAnalytics: {
          totalMilestones,
          completedMilestones,
          milestones: projectMilestones.map((milestone) => {
            const milestoneTasks = projectTasks.filter((task) => task.milestone_id === milestone.id);
            return {
              id: milestone.id,
              title: milestone.title,
              due_date: milestone.due_date,
              status: milestone.status,
              tasks: milestoneTasks.map((task) => ({
                id: task.id,
                title: task.title,
                status: task.status
              }))
            };
          })
        },
        stakeholderEngagement: {
          totalStakeholders,
          activeStakeholders: totalStakeholders,
          recentMeetings: 0,
          communicationFrequency: []
        },
        retrospectiveInsights: {
          totalRetrospectives: 0,
          actionItemsCreated: 0,
          actionItemsCompleted: 0,
          satisfactionTrend: []
        }
      };
      res.json({
        success: true,
        data: analyticsData
      });
    } catch (error) {
      console.error("Analytics error:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get analytics"
      });
    }
  });
  app2.get("/api/workspace-service/projects/:projectId/tasks", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const projectTasks = await db.select().from(tasks).where(eq2(tasks.project_id, projectId));
      res.json({
        success: true,
        data: projectTasks
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get tasks"
      });
    }
  });
  app2.post("/api/workspace-service/projects/:projectId/tasks", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const mappedData = {
        title: req.body.title,
        description: req.body.description,
        status: req.body.status || "todo",
        priority: req.body.priority || "medium",
        due_date: req.body.dueDate || req.body.due_date || null,
        owner_id: req.body.ownerId || req.body.owner_id || null,
        milestone_id: req.body.milestoneId || req.body.milestone_id || null,
        project_id: projectId,
        created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
      };
      const taskData = insertTaskSchema.parse(mappedData);
      const newTask = await db.insert(tasks).values(taskData).returning();
      res.json({
        success: true,
        data: newTask[0]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create task"
      });
    }
  });
  app2.put("/api/workspace-service/tasks/:taskId", async (req, res) => {
    try {
      const taskId = req.params.taskId;
      const updateData = {};
      if (req.body.title !== void 0) updateData.title = req.body.title;
      if (req.body.description !== void 0) updateData.description = req.body.description;
      if (req.body.status !== void 0) updateData.status = req.body.status;
      if (req.body.priority !== void 0) updateData.priority = req.body.priority;
      if (req.body.dueDate !== void 0) updateData.due_date = req.body.dueDate;
      if (req.body.ownerId !== void 0) updateData.owner_id = req.body.ownerId;
      if (req.body.milestoneId !== void 0) updateData.milestone_id = req.body.milestoneId;
      if (req.body.due_date !== void 0) updateData.due_date = req.body.due_date;
      if (req.body.owner_id !== void 0) updateData.owner_id = req.body.owner_id;
      if (req.body.milestone_id !== void 0) updateData.milestone_id = req.body.milestone_id;
      updateData.updated_at = /* @__PURE__ */ new Date();
      const updatedTask = await db.update(tasks).set(updateData).where(eq2(tasks.id, taskId)).returning();
      if (updatedTask.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Task not found"
        });
      }
      res.json({
        success: true,
        data: updatedTask[0]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to update task"
      });
    }
  });
  app2.delete("/api/workspace-service/tasks/:taskId", async (req, res) => {
    try {
      const taskId = req.params.taskId;
      const deletedTask = await db.delete(tasks).where(eq2(tasks.id, taskId)).returning();
      if (deletedTask.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Task not found"
        });
      }
      res.json({
        success: true,
        data: { message: "Task deleted successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete task"
      });
    }
  });
  app2.get("/api/stakeholder-service/projects/:projectId/stakeholders", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const projectStakeholders = await db.select().from(stakeholders).where(eq2(stakeholders.project_id, projectId));
      res.json({
        success: true,
        data: projectStakeholders
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get stakeholders"
      });
    }
  });
  app2.post("/api/stakeholder-service/projects/:projectId/stakeholders", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const stakeholderData = insertStakeholderSchema.parse({
        ...req.body,
        project_id: projectId,
        created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
      });
      const newStakeholder = await db.insert(stakeholders).values(stakeholderData).returning();
      res.json({
        success: true,
        data: newStakeholder[0]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create stakeholder"
      });
    }
  });
  app2.put("/api/stakeholder-service/projects/:projectId/stakeholders/:stakeholderId", async (req, res) => {
    try {
      const stakeholderId = req.params.stakeholderId;
      const updateData = {
        updated_at: /* @__PURE__ */ new Date()
      };
      if (req.body.name !== void 0 && req.body.name !== "") updateData.name = req.body.name;
      if (req.body.email !== void 0 && req.body.email !== "") updateData.email = req.body.email;
      if (req.body.department !== void 0 && req.body.department !== "") updateData.department = req.body.department;
      if (req.body.raci !== void 0 && req.body.raci !== "") updateData.raci = req.body.raci;
      if (req.body.influence_level !== void 0 && req.body.influence_level !== "") updateData.influence_level = req.body.influence_level;
      if (req.body.notes !== void 0 && req.body.notes !== "") updateData.notes = req.body.notes;
      const updatedStakeholder = await db.update(stakeholders).set(updateData).where(eq2(stakeholders.id, stakeholderId)).returning();
      if (updatedStakeholder.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Stakeholder not found"
        });
      }
      res.json({
        success: true,
        data: updatedStakeholder[0]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to update stakeholder"
      });
    }
  });
  app2.delete("/api/stakeholder-service/projects/:projectId/stakeholders/:stakeholderId", async (req, res) => {
    try {
      const stakeholderId = req.params.stakeholderId;
      const deletedStakeholder = await db.delete(stakeholders).where(eq2(stakeholders.id, stakeholderId)).returning();
      if (deletedStakeholder.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Stakeholder not found"
        });
      }
      res.json({
        success: true,
        data: { message: "Stakeholder deleted successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete stakeholder"
      });
    }
  });
  app2.get("/api/discussion-service/projects/:projectId/discussions", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const discussions = await db.select().from(projectDiscussions).where(eq2(projectDiscussions.project_id, projectId));
      res.json({
        success: true,
        data: discussions
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get discussions"
      });
    }
  });
  app2.post("/api/discussion-service/projects/:projectId/discussions", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const discussionData = insertProjectDiscussionSchema.parse({
        ...req.body,
        project_id: projectId,
        created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
      });
      const newDiscussion = await db.insert(projectDiscussions).values(discussionData).returning();
      res.json({
        success: true,
        data: newDiscussion[0]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create discussion"
      });
    }
  });
  app2.get("/api/discussion-service/projects/:projectId/action-items", async (req, res) => {
    try {
      res.json({
        success: true,
        data: []
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get action items"
      });
    }
  });
  app2.get("/api/discussion-service/projects/:projectId/change-log", async (req, res) => {
    try {
      res.json({
        success: true,
        data: []
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get change log"
      });
    }
  });
  app2.get("/api/risk-service/projects/:projectId/risks", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const projectRisks = await db.select().from(riskRegister).where(eq2(riskRegister.project_id, projectId));
      res.json({
        success: true,
        data: projectRisks
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get risks"
      });
    }
  });
  app2.get("/api/workspace-service/projects/:projectId/risks", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const projectRisks = await db.select().from(riskRegister).where(eq2(riskRegister.project_id, projectId));
      res.json({
        success: true,
        data: projectRisks
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get risks"
      });
    }
  });
  app2.post("/api/risk-service/projects/:projectId/risks", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const riskData = insertRiskSchema.parse({
        ...req.body,
        project_id: projectId,
        created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
      });
      const newRisk = await db.insert(riskRegister).values(riskData).returning();
      res.json({
        success: true,
        data: newRisk[0]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create risk"
      });
    }
  });
  app2.post("/api/workspace-service/projects/:projectId/risks", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const riskData = insertRiskSchema.parse({
        ...req.body,
        project_id: projectId,
        created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
      });
      const newRisk = await db.insert(riskRegister).values(riskData).returning();
      res.json({
        success: true,
        data: newRisk[0]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create risk"
      });
    }
  });
  app2.put("/api/workspace-service/projects/:projectId/risks/:riskId", async (req, res) => {
    try {
      const riskId = req.params.riskId;
      const updateData = {
        ...req.body,
        updated_at: /* @__PURE__ */ new Date()
      };
      const updatedRisk = await db.update(riskRegister).set(updateData).where(eq2(riskRegister.id, riskId)).returning();
      if (updatedRisk.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Risk not found"
        });
      }
      res.json({
        success: true,
        data: updatedRisk[0]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to update risk"
      });
    }
  });
  app2.delete("/api/workspace-service/projects/:projectId/risks/:riskId", async (req, res) => {
    try {
      const riskId = req.params.riskId;
      const deletedRisk = await db.delete(riskRegister).where(eq2(riskRegister.id, riskId)).returning();
      if (deletedRisk.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Risk not found"
        });
      }
      res.json({
        success: true,
        data: { message: "Risk deleted successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete risk"
      });
    }
  });
  app2.get("/api/workspace-service/projects/:projectId/action-items", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const actionItems = await db.select().from(discussionActionItems).innerJoin(projectDiscussions, eq2(discussionActionItems.discussion_id, projectDiscussions.id)).where(eq2(projectDiscussions.project_id, projectId));
      res.json({
        success: true,
        data: actionItems.map((item) => item.discussion_action_items)
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get action items"
      });
    }
  });
  app2.post("/api/workspace-service/projects/:projectId/action-items", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      let discussionId = req.body.discussion_id;
      if (!discussionId) {
        const discussionData = insertProjectDiscussionSchema.parse({
          title: `Action Items Discussion - ${(/* @__PURE__ */ new Date()).toISOString().split("T")[0]}`,
          description: "Auto-created discussion for action items",
          project_id: projectId,
          created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
        });
        const newDiscussion = await db.insert(projectDiscussions).values(discussionData).returning();
        discussionId = newDiscussion[0].id;
      }
      const actionItemData = insertDiscussionActionItemSchema.parse({
        ...req.body,
        discussion_id: discussionId,
        created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
      });
      const newActionItem = await db.insert(discussionActionItems).values(actionItemData).returning();
      res.json({
        success: true,
        data: newActionItem[0]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create action item"
      });
    }
  });
  app2.delete("/api/workspace-service/projects/:projectId/action-items/:actionItemId", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const actionItemId = req.params.actionItemId;
      const deletedActionItem = await db.delete(discussionActionItems).where(
        and(
          eq2(discussionActionItems.id, actionItemId),
          exists(
            db.select().from(projectDiscussions).where(
              and(
                eq2(projectDiscussions.id, discussionActionItems.discussion_id),
                eq2(projectDiscussions.project_id, projectId)
              )
            )
          )
        )
      ).returning();
      if (deletedActionItem.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Action item not found or not accessible"
        });
      }
      res.json({
        success: true,
        data: { message: "Action item deleted successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete action item"
      });
    }
  });
  app2.get("/api/workspace-service/projects/:projectId/discussions", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const discussions = await db.select().from(projectDiscussions).where(eq2(projectDiscussions.project_id, projectId));
      res.json({
        success: true,
        data: discussions
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get discussions"
      });
    }
  });
  app2.post("/api/workspace-service/projects/:projectId/discussions", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const discussionData = insertProjectDiscussionSchema.parse({
        ...req.body,
        project_id: projectId,
        created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
      });
      const newDiscussion = await db.insert(projectDiscussions).values(discussionData).returning();
      res.json({
        success: true,
        data: newDiscussion[0]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create discussion"
      });
    }
  });
  app2.delete("/api/workspace-service/projects/:projectId/discussions/:discussionId", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const discussionId = req.params.discussionId;
      const deletedDiscussion = await db.delete(projectDiscussions).where(and(eq2(projectDiscussions.id, discussionId), eq2(projectDiscussions.project_id, projectId))).returning();
      if (deletedDiscussion.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Discussion not found or not accessible"
        });
      }
      res.json({
        success: true,
        data: { message: "Discussion deleted successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete discussion"
      });
    }
  });
  app2.get("/api/workspace-service/projects/:projectId/change-log", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const changeLog = await db.select().from(discussionChangeLog).innerJoin(projectDiscussions, eq2(discussionChangeLog.discussion_id, projectDiscussions.id)).where(eq2(projectDiscussions.project_id, projectId));
      res.json({
        success: true,
        data: changeLog.map((item) => item.discussion_change_log)
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get change log"
      });
    }
  });
  app2.get("/api/workspace-service/projects/:projectId/members", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const members = await db.select().from(projectMembers).where(eq2(projectMembers.project_id, projectId));
      res.json({
        success: true,
        data: members
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get project members"
      });
    }
  });
  app2.get("/api/task-backlog-service/projects/:projectId/backlog", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const backlogItems = await db.select().from(taskBacklog).where(eq2(taskBacklog.project_id, projectId));
      res.json({
        success: true,
        data: backlogItems
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get backlog"
      });
    }
  });
  app2.get("/api/backlog-service/projects/:projectId/backlog", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const backlogItems = await db.select().from(taskBacklog).where(eq2(taskBacklog.project_id, projectId));
      res.json({
        success: true,
        data: backlogItems
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get backlog"
      });
    }
  });
  app2.post("/api/backlog-service/projects/:projectId/backlog", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const backlogData = insertTaskBacklogSchema.parse({
        ...req.body,
        project_id: projectId,
        status: req.body.status || "backlog",
        created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
      });
      const newBacklogItem = await db.insert(taskBacklog).values(backlogData).returning();
      res.json({
        success: true,
        data: newBacklogItem[0]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create backlog item"
      });
    }
  });
  app2.delete("/api/backlog-service/projects/:projectId/backlog/:itemId", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const itemId = req.params.itemId;
      const deletedItem = await db.delete(taskBacklog).where(and(eq2(taskBacklog.id, itemId), eq2(taskBacklog.project_id, projectId))).returning();
      if (deletedItem.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Backlog item not found or not accessible"
        });
      }
      res.json({
        success: true,
        data: { message: "Backlog item deleted successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete backlog item"
      });
    }
  });
  app2.post("/api/backlog-service/projects/:projectId/backlog/:itemId/move", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const itemId = req.params.itemId;
      const { milestoneId } = req.body;
      if (!milestoneId) {
        return res.status(400).json({
          success: false,
          error: "Milestone ID is required"
        });
      }
      const backlogItem = await db.select().from(taskBacklog).where(and(eq2(taskBacklog.id, itemId), eq2(taskBacklog.project_id, projectId)));
      if (backlogItem.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Backlog item not found or not accessible"
        });
      }
      const milestone = await db.select().from(milestones).where(and(eq2(milestones.id, milestoneId), eq2(milestones.project_id, projectId)));
      if (milestone.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Milestone not found or not accessible"
        });
      }
      const taskData = {
        project_id: projectId,
        milestone_id: milestoneId,
        title: backlogItem[0].title,
        description: backlogItem[0].description || null,
        priority: backlogItem[0].priority || "medium",
        status: "todo",
        owner_id: backlogItem[0].owner_id || null,
        due_date: backlogItem[0].target_date || null,
        created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
      };
      const newTask = await db.insert(tasks).values(taskData).returning();
      await db.update(taskBacklog).set({ status: "done" }).where(eq2(taskBacklog.id, itemId));
      res.json({
        success: true,
        data: {
          message: "Backlog item moved to milestone successfully",
          task: newTask[0]
        }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to move backlog item"
      });
    }
  });
  app2.get("/api/roadmap-service/projects/:projectId/roadmap", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const [projectTasks, projectMilestones] = await Promise.all([
        db.select().from(tasks).where(eq2(tasks.project_id, projectId)),
        db.select().from(milestones).where(eq2(milestones.project_id, projectId))
      ]);
      res.json({
        success: true,
        data: {
          tasks: projectTasks,
          milestones: projectMilestones,
          timeline: {
            viewMode: "monthly",
            currentDate: (/* @__PURE__ */ new Date()).toISOString()
          }
        }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get roadmap data"
      });
    }
  });
  app2.get("/api/milestone-service/projects/:projectId/milestones", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const projectMilestones = await db.select().from(milestones).where(eq2(milestones.project_id, projectId));
      res.json({
        success: true,
        data: projectMilestones
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get milestones"
      });
    }
  });
  app2.get("/api/workspace-service/projects/:projectId/milestones", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const projectMilestones = await db.select().from(milestones).where(eq2(milestones.project_id, projectId));
      res.json({
        success: true,
        data: projectMilestones
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get milestones"
      });
    }
  });
  app2.post("/api/milestone-service/projects/:projectId/milestones", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const milestoneData = insertMilestoneSchema.parse({
        ...req.body,
        project_id: projectId,
        created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
      });
      const newMilestone = await db.insert(milestones).values(milestoneData).returning();
      res.json({
        success: true,
        data: newMilestone[0]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create milestone"
      });
    }
  });
  app2.put("/api/milestone-service/projects/:projectId/milestones/:milestoneId", async (req, res) => {
    try {
      const milestoneId = req.params.milestoneId;
      const updateData = {
        name: req.body.name,
        description: req.body.description,
        due_date: req.body.dueDate,
        status: req.body.status,
        updated_at: (/* @__PURE__ */ new Date()).toISOString()
      };
      const updatedMilestone = await db.update(milestones).set(updateData).where(eq2(milestones.id, milestoneId)).returning();
      if (updatedMilestone.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Milestone not found"
        });
      }
      res.json({
        success: true,
        data: updatedMilestone[0]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to update milestone"
      });
    }
  });
  app2.delete("/api/milestone-service/projects/:projectId/milestones/:milestoneId", async (req, res) => {
    try {
      const milestoneId = req.params.milestoneId;
      const deletedMilestone = await db.delete(milestones).where(eq2(milestones.id, milestoneId)).returning();
      if (deletedMilestone.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Milestone not found"
        });
      }
      res.json({
        success: true,
        data: { message: "Milestone deleted successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete milestone"
      });
    }
  });
  app2.get("/api/projects/:projectId/teams", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const projectTeams = await db.select().from(teams).where(eq2(teams.project_id, projectId));
      const teamsWithCounts = await Promise.all(projectTeams.map(async (team) => {
        const memberCount = await db.select().from(teamMembers).where(eq2(teamMembers.team_id, team.id));
        return {
          ...team,
          member_count: memberCount.length
        };
      }));
      res.json({
        success: true,
        data: teamsWithCounts
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get teams"
      });
    }
  });
  app2.post("/api/projects/:projectId/teams", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const teamData = insertTeamSchema.parse({
        name: req.body.name || req.body.team_name,
        description: req.body.description,
        project_id: projectId,
        created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
      });
      const newTeam = await db.insert(teams).values(teamData).returning();
      res.json({
        success: true,
        data: newTeam[0]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create team"
      });
    }
  });
  app2.delete("/api/projects/:projectId/teams/:teamId", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const teamId = req.params.teamId;
      const deletedTeam = await db.delete(teams).where(and(eq2(teams.id, teamId), eq2(teams.project_id, projectId))).returning();
      if (deletedTeam.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Team not found or not accessible"
        });
      }
      res.json({
        success: true,
        data: { message: "Team deleted successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete team"
      });
    }
  });
  app2.delete("/api/capacity-service/teams/:teamId", async (req, res) => {
    try {
      const teamId = req.params.teamId;
      const deletedTeam = await db.delete(teams).where(eq2(teams.id, teamId)).returning();
      if (deletedTeam.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Team not found"
        });
      }
      res.json({
        success: true,
        data: { message: "Team deleted successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete team"
      });
    }
  });
  app2.delete("/api/teams/:teamId", async (req, res) => {
    try {
      const teamId = req.params.teamId;
      const deletedTeam = await db.delete(teams).where(eq2(teams.id, teamId)).returning();
      if (deletedTeam.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Team not found"
        });
      }
      res.json({
        success: true,
        data: { message: "Team deleted successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete team"
      });
    }
  });
  app2.get("/api/teams/:teamId/members", async (req, res) => {
    try {
      const teamId = req.params.teamId;
      const members = await db.select().from(teamMembers).where(eq2(teamMembers.team_id, teamId));
      res.json({
        success: true,
        data: members
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get team members"
      });
    }
  });
  app2.post("/api/teams/:teamId/members", async (req, res) => {
    try {
      const teamId = req.params.teamId;
      const memberData = insertTeamMemberSchema.parse({
        display_name: req.body.member_name || req.body.display_name,
        role: req.body.role,
        email: req.body.email,
        work_mode: req.body.work_mode || "office",
        team_id: teamId
      });
      const newMember = await db.insert(teamMembers).values(memberData).returning();
      res.json({
        success: true,
        data: newMember[0]
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create team member"
      });
    }
  });
  app2.get("/api/team-capacity-service/projects/:projectId/teams", async (req, res) => {
    try {
      res.json({
        success: true,
        data: []
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get teams"
      });
    }
  });
  app2.get("/api/capacity-service/projects/:projectId/capacity", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const iterationsResult = await db.select().from(teamCapacityIterations).where(eq2(teamCapacityIterations.project_id, projectId)).orderBy(teamCapacityIterations.start_date);
      const iterations = iterationsResult.map((iteration) => ({
        ...iteration,
        // Calculate effective capacity (placeholder calculation)
        totalEffectiveCapacity: iteration.working_days * 7
        // Rough estimate
      }));
      res.json({
        success: true,
        data: {
          projectId,
          iterations,
          summary: {
            totalIterations: iterations.length,
            totalCapacity: iterations.reduce((sum2, iter) => sum2 + (iter.totalEffectiveCapacity || 0), 0)
          }
        }
      });
    } catch (error) {
      console.error("Error fetching capacity data:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to fetch capacity data"
      });
    }
  });
  const createIterationWeeks = async (iterationId, startDate, endDate) => {
    const start = new Date(startDate);
    const end = new Date(endDate);
    const weeks = [];
    let weekIndex = 1;
    let currentStart = new Date(start);
    while (currentStart <= end) {
      const weekEnd = new Date(currentStart);
      weekEnd.setDate(weekEnd.getDate() + 6);
      if (weekEnd > end) {
        weekEnd.setTime(end.getTime());
      }
      weeks.push({
        iteration_id: iterationId,
        week_index: weekIndex,
        week_start: currentStart.toISOString().split("T")[0],
        week_end: weekEnd.toISOString().split("T")[0]
      });
      currentStart.setDate(currentStart.getDate() + 7);
      weekIndex++;
    }
    if (weeks.length > 0) {
      try {
        await db.insert(iterationWeeks).values(weeks);
        console.log(`Created ${weeks.length} weeks for iteration ${iterationId}`);
      } catch (error) {
        console.error("Failed to insert iteration weeks:", error);
        throw error;
      }
    }
  };
  app2.post("/api/capacity-service/projects/:projectId/capacity", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const { type, iterationName, startDate, endDate, workingDays, committedStoryPoints, teamId } = req.body;
      if (type === "iteration") {
        const iterationData = insertTeamCapacityIterationSchema.parse({
          project_id: projectId,
          iteration_name: iterationName,
          start_date: startDate,
          end_date: endDate,
          working_days: workingDays,
          team_id: teamId || null,
          committed_story_points: committedStoryPoints || 0,
          created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
        });
        const newIteration = await db.insert(teamCapacityIterations).values(iterationData).returning();
        if (newIteration[0] && startDate && endDate) {
          try {
            await createIterationWeeks(newIteration[0].id, startDate, endDate);
          } catch (error) {
            console.warn("Failed to create iteration weeks, continuing without weeks:", error);
          }
        }
        res.json({
          success: true,
          data: {
            message: "Capacity iteration created successfully",
            iteration: newIteration[0]
          }
        });
      } else {
        res.status(400).json({
          success: false,
          error: "Invalid type. Only 'iteration' is supported."
        });
      }
    } catch (error) {
      console.error("Error creating capacity iteration:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create capacity iteration"
      });
    }
  });
  app2.put("/api/capacity-service/projects/:projectId/capacity/:iterationId", async (req, res) => {
    try {
      const { iterationId } = req.params;
      const { iterationName, startDate, endDate, workingDays, committedStoryPoints } = req.body;
      const updateData = {
        iteration_name: iterationName,
        start_date: startDate,
        end_date: endDate,
        working_days: workingDays,
        committed_story_points: committedStoryPoints || 0,
        updated_at: /* @__PURE__ */ new Date()
      };
      const updatedIteration = await db.update(teamCapacityIterations).set(updateData).where(eq2(teamCapacityIterations.id, iterationId)).returning();
      if (updatedIteration.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Iteration not found"
        });
      }
      res.json({
        success: true,
        data: {
          message: "Iteration updated successfully",
          iteration: updatedIteration[0]
        }
      });
    } catch (error) {
      console.error("Error updating iteration:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to update iteration"
      });
    }
  });
  app2.get("/api/capacity-service/iterations/:iterationId/weeks", async (req, res) => {
    try {
      const { iterationId } = req.params;
      const weeks = await db.select().from(iterationWeeks).where(eq2(iterationWeeks.iteration_id, iterationId)).orderBy(iterationWeeks.week_index);
      if (weeks.length === 0) {
        const iteration = await db.select().from(teamCapacityIterations).where(eq2(teamCapacityIterations.id, iterationId)).limit(1);
        if (iteration.length > 0) {
          const { start_date, end_date } = iteration[0];
          try {
            await createIterationWeeks(iterationId, start_date, end_date);
            const newWeeks = await db.select().from(iterationWeeks).where(eq2(iterationWeeks.iteration_id, iterationId)).orderBy(iterationWeeks.week_index);
            return res.json({
              success: true,
              data: newWeeks
            });
          } catch (weekError) {
            console.warn("Failed to auto-create weeks:", weekError);
          }
        }
      }
      res.json({
        success: true,
        data: weeks
      });
    } catch (error) {
      console.error("Error fetching iteration weeks:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to fetch iteration weeks"
      });
    }
  });
  app2.post("/api/capacity-service/iterations/:iterationId/availability", async (req, res) => {
    try {
      const { iterationId } = req.params;
      const { availability } = req.body;
      if (!Array.isArray(availability) || availability.length === 0) {
        return res.status(400).json({
          success: false,
          error: "No availability data provided"
        });
      }
      let saved = 0;
      for (const item of availability) {
        try {
          const availabilityData = {
            iteration_id: iterationId,
            iteration_week_id: item.iteration_week_id,
            team_member_id: item.team_member_id,
            availability_percent: item.availability_percent || 100,
            leaves: item.leaves || 0,
            calculated_days_present: item.calculated_days_present || 5,
            calculated_days_total: item.calculated_days_total || 5,
            effective_capacity: item.effective_capacity?.toString() || "5.00",
            notes: item.notes || null
          };
          await db.insert(weeklyAvailability).values(availabilityData).onConflictDoUpdate({
            target: [weeklyAvailability.iteration_week_id, weeklyAvailability.team_member_id],
            set: {
              availability_percent: availabilityData.availability_percent,
              leaves: availabilityData.leaves,
              calculated_days_present: availabilityData.calculated_days_present,
              calculated_days_total: availabilityData.calculated_days_total,
              effective_capacity: availabilityData.effective_capacity,
              notes: availabilityData.notes,
              updated_at: /* @__PURE__ */ new Date()
            }
          });
          saved++;
        } catch (error) {
          console.error("Error saving individual availability item:", error, item);
        }
      }
      res.json({
        success: true,
        data: {
          message: "Availability saved successfully",
          updated: saved
        }
      });
    } catch (error) {
      console.error("Error saving weekly availability:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to save weekly availability"
      });
    }
  });
  app2.get("/api/capacity-service/iterations/:iterationId/availability", async (req, res) => {
    try {
      const { iterationId } = req.params;
      const availability = await db.select().from(weeklyAvailability).where(eq2(weeklyAvailability.iteration_id, iterationId));
      res.json({
        success: true,
        data: availability
      });
    } catch (error) {
      console.error("Error fetching weekly availability:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to fetch weekly availability"
      });
    }
  });
  app2.delete("/api/capacity-service/projects/:projectId/capacity/:iterationId", async (req, res) => {
    try {
      const { iterationId } = req.params;
      const { type } = req.query;
      if (type === "iteration") {
        const deletedIteration = await db.delete(teamCapacityIterations).where(eq2(teamCapacityIterations.id, iterationId)).returning();
        if (deletedIteration.length === 0) {
          return res.status(404).json({
            success: false,
            error: "Iteration not found"
          });
        }
        res.json({
          success: true,
          data: { message: "Iteration deleted successfully" }
        });
      } else {
        res.status(400).json({
          success: false,
          error: "Invalid type parameter"
        });
      }
    } catch (error) {
      console.error("Error deleting iteration:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete iteration"
      });
    }
  });
  app2.get("/api/retro-service/projects/:projectId/retrospectives", async (req, res) => {
    try {
      const { projectId } = req.params;
      const retrospectiveList = await db.select({
        id: retrospectives.id,
        project_id: retrospectives.project_id,
        iteration_id: retrospectives.iteration_id,
        framework: retrospectives.framework,
        status: retrospectives.status,
        created_by: retrospectives.created_by,
        created_at: retrospectives.created_at,
        updated_at: retrospectives.updated_at
      }).from(retrospectives).where(eq2(retrospectives.project_id, projectId)).orderBy(retrospectives.created_at);
      const retroData = await Promise.all(
        retrospectiveList.map(async (retro) => {
          const columns = await db.select().from(retrospectiveColumns).where(eq2(retrospectiveColumns.retrospective_id, retro.id)).orderBy(retrospectiveColumns.column_order);
          const columnsWithCards = await Promise.all(
            columns.map(async (column) => {
              const cards = await db.select().from(retrospectiveCards).where(eq2(retrospectiveCards.column_id, column.id)).orderBy(retrospectiveCards.card_order);
              return {
                ...column,
                cards
              };
            })
          );
          return {
            ...retro,
            columns: columnsWithCards
          };
        })
      );
      res.json({
        success: true,
        data: retroData
      });
    } catch (error) {
      console.error("Error fetching retrospectives:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get retrospectives"
      });
    }
  });
  app2.post("/api/retro-service/projects/:projectId/retrospectives", async (req, res) => {
    try {
      const { projectId } = req.params;
      const { framework = "classic", iterationName } = req.body;
      const [newRetrospective] = await db.insert(retrospectives).values({
        project_id: projectId,
        iteration_id: iterationName,
        framework,
        status: "active",
        created_by: req.body.userId || "00000000-0000-0000-0000-000000000000"
        // Default user ID
      }).returning();
      const frameworkColumns = {
        classic: [
          { title: "Start", subtitle: "What should we start doing?" },
          { title: "Stop", subtitle: "What should we stop doing?" },
          { title: "Continue", subtitle: "What should we continue doing?" }
        ],
        "4ls": [
          { title: "Liked", subtitle: "What did we like?" },
          { title: "Learned", subtitle: "What did we learn?" },
          { title: "Lacked", subtitle: "What was missing or lacking?" },
          { title: "Longed For", subtitle: "What did we long for?" }
        ],
        kiss: [
          { title: "Keep", subtitle: "What should we continue doing?" },
          { title: "Improve", subtitle: "What could be improved?" },
          { title: "Start", subtitle: "What should we try next?" },
          { title: "Stop", subtitle: "What should we avoid?" }
        ],
        sailboat: [
          { title: "Wind", subtitle: "Things pushing the team forward" },
          { title: "Anchor", subtitle: "Things holding the team back" },
          { title: "Rocks", subtitle: "Risks or obstacles ahead" },
          { title: "Island", subtitle: "Goals or desired state" }
        ],
        mad_sad_glad: [
          { title: "Mad", subtitle: "What frustrated us?" },
          { title: "Sad", subtitle: "What disappointed us?" },
          { title: "Glad", subtitle: "What made us happy?" }
        ]
      };
      const columns = frameworkColumns[framework] || frameworkColumns.classic;
      const columnInserts = columns.map((col, index) => ({
        retrospective_id: newRetrospective.id,
        title: col.title,
        subtitle: col.subtitle,
        column_order: index
      }));
      await db.insert(retrospectiveColumns).values(columnInserts);
      res.json({
        success: true,
        data: {
          message: "Retrospective created successfully",
          retrospective: newRetrospective
        }
      });
    } catch (error) {
      console.error("Error creating retrospective:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create retrospective"
      });
    }
  });
  app2.get("/api/retro-service/retrospectives/:retrospectiveId/columns", async (req, res) => {
    try {
      const { retrospectiveId } = req.params;
      const columns = await db.select().from(retrospectiveColumns).where(eq2(retrospectiveColumns.retrospective_id, retrospectiveId)).orderBy(retrospectiveColumns.column_order);
      res.json({
        success: true,
        data: columns
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get columns"
      });
    }
  });
  app2.get("/api/retro-service/retrospectives/:retrospectiveId/cards", async (req, res) => {
    try {
      const { retrospectiveId } = req.params;
      const cards = await db.select().from(retrospectiveCards).leftJoin(retrospectiveColumns, eq2(retrospectiveCards.column_id, retrospectiveColumns.id)).where(eq2(retrospectiveColumns.retrospective_id, retrospectiveId)).orderBy(retrospectiveCards.card_order);
      res.json({
        success: true,
        data: cards
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get cards"
      });
    }
  });
  app2.post("/api/retro-service/columns/:columnId/cards", async (req, res) => {
    try {
      const { columnId } = req.params;
      const { text: text2, card_order = 0 } = req.body;
      const [newCard] = await db.insert(retrospectiveCards).values({
        column_id: columnId,
        text: text2,
        card_order,
        votes: 0,
        created_by: req.body.userId || "00000000-0000-0000-0000-000000000000"
      }).returning();
      res.json({
        success: true,
        data: {
          message: "Card created successfully",
          card: newCard
        }
      });
    } catch (error) {
      console.error("Error creating card:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create card"
      });
    }
  });
  app2.put("/api/retro-service/cards/:cardId", async (req, res) => {
    try {
      const { cardId } = req.params;
      const { text: text2 } = req.body;
      const [updatedCard] = await db.update(retrospectiveCards).set({ text: text2, updated_at: /* @__PURE__ */ new Date() }).where(eq2(retrospectiveCards.id, cardId)).returning();
      res.json({
        success: true,
        data: {
          message: "Card updated successfully",
          card: updatedCard
        }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to update card"
      });
    }
  });
  app2.delete("/api/retro-service/cards/:cardId", async (req, res) => {
    try {
      const { cardId } = req.params;
      await db.delete(retrospectiveCardVotes).where(eq2(retrospectiveCardVotes.card_id, cardId));
      await db.delete(retrospectiveCards).where(eq2(retrospectiveCards.id, cardId));
      res.json({
        success: true,
        data: {
          message: "Card deleted successfully"
        }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete card"
      });
    }
  });
  app2.post("/api/retro-service/cards/:cardId/vote", async (req, res) => {
    try {
      const { cardId } = req.params;
      const userId = req.body.userId || "00000000-0000-0000-0000-000000000000";
      const existingVote = await db.select().from(retrospectiveCardVotes).where(and(
        eq2(retrospectiveCardVotes.card_id, cardId),
        eq2(retrospectiveCardVotes.user_id, userId)
      )).limit(1);
      if (existingVote.length > 0) {
        await db.delete(retrospectiveCardVotes).where(and(
          eq2(retrospectiveCardVotes.card_id, cardId),
          eq2(retrospectiveCardVotes.user_id, userId)
        ));
        const [card] = await db.select({ votes: retrospectiveCards.votes }).from(retrospectiveCards).where(eq2(retrospectiveCards.id, cardId));
        await db.update(retrospectiveCards).set({ votes: Math.max(0, card.votes - 1) }).where(eq2(retrospectiveCards.id, cardId));
        res.json({
          success: true,
          data: { message: "Vote removed" }
        });
      } else {
        await db.insert(retrospectiveCardVotes).values({
          card_id: cardId,
          user_id: userId
        });
        const [card] = await db.select({ votes: retrospectiveCards.votes }).from(retrospectiveCards).where(eq2(retrospectiveCards.id, cardId));
        await db.update(retrospectiveCards).set({ votes: card.votes + 1 }).where(eq2(retrospectiveCards.id, cardId));
        res.json({
          success: true,
          data: { message: "Vote added" }
        });
      }
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to vote on card"
      });
    }
  });
  app2.delete("/api/retro-service/cards/:cardId/unvote", async (req, res) => {
    try {
      const { cardId } = req.params;
      const userId = req.body.userId || "00000000-0000-0000-0000-000000000000";
      await db.delete(retrospectiveCardVotes).where(and(
        eq2(retrospectiveCardVotes.card_id, cardId),
        eq2(retrospectiveCardVotes.user_id, userId)
      ));
      const [card] = await db.select({ votes: retrospectiveCards.votes }).from(retrospectiveCards).where(eq2(retrospectiveCards.id, cardId));
      await db.update(retrospectiveCards).set({ votes: Math.max(0, card.votes - 1) }).where(eq2(retrospectiveCards.id, cardId));
      res.json({
        success: true,
        data: { message: "Vote removed" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to remove vote"
      });
    }
  });
  app2.put("/api/retro-service/cards/:cardId/move", async (req, res) => {
    try {
      const { cardId } = req.params;
      const { column_id } = req.body;
      await db.update(retrospectiveCards).set({ column_id }).where(eq2(retrospectiveCards.id, cardId));
      res.json({
        success: true,
        data: { message: "Card moved successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to move card"
      });
    }
  });
  app2.get("/api/retro-service/retrospectives/:retrospectiveId/action-items", async (req, res) => {
    try {
      const { retrospectiveId } = req.params;
      const actionItems = await db.select().from(retrospectiveActionItems).where(eq2(retrospectiveActionItems.retrospective_id, retrospectiveId));
      res.json({
        success: true,
        data: actionItems
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get action items"
      });
    }
  });
  app2.post("/api/retro-service/retrospectives/:retrospectiveId/action-items", async (req, res) => {
    try {
      const { retrospectiveId } = req.params;
      const { what_task, when_sprint, who_responsible, how_approach, from_card_id, backlog_ref_id } = req.body;
      const [newActionItem] = await db.insert(retrospectiveActionItems).values({
        retrospective_id: retrospectiveId,
        what_task,
        when_sprint,
        who_responsible,
        how_approach,
        from_card_id,
        backlog_ref_id,
        created_by: req.body.userId || "00000000-0000-0000-0000-000000000000"
      }).returning();
      res.json({
        success: true,
        data: {
          message: "Action item created successfully",
          actionItem: newActionItem
        }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create action item"
      });
    }
  });
  app2.delete("/api/retro-service/:retrospectiveId", async (req, res) => {
    try {
      const { retrospectiveId } = req.params;
      await db.delete(retrospectiveActionItems).where(eq2(retrospectiveActionItems.retrospective_id, retrospectiveId));
      const columns = await db.select({ id: retrospectiveColumns.id }).from(retrospectiveColumns).where(eq2(retrospectiveColumns.retrospective_id, retrospectiveId));
      for (const column of columns) {
        const cards = await db.select({ id: retrospectiveCards.id }).from(retrospectiveCards).where(eq2(retrospectiveCards.column_id, column.id));
        for (const card of cards) {
          await db.delete(retrospectiveCardVotes).where(eq2(retrospectiveCardVotes.card_id, card.id));
        }
        await db.delete(retrospectiveCards).where(eq2(retrospectiveCards.column_id, column.id));
      }
      await db.delete(retrospectiveColumns).where(eq2(retrospectiveColumns.retrospective_id, retrospectiveId));
      await db.delete(retrospectives).where(eq2(retrospectives.id, retrospectiveId));
      res.json({
        success: true,
        data: { message: "Retrospective deleted successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete retrospective"
      });
    }
  });
  app2.put("/api/retro-service/action-items/:actionItemId", async (req, res) => {
    try {
      const { actionItemId } = req.params;
      const updateData = req.body;
      const [updatedActionItem] = await db.update(retrospectiveActionItems).set({ ...updateData, updated_at: /* @__PURE__ */ new Date() }).where(eq2(retrospectiveActionItems.id, actionItemId)).returning();
      res.json({
        success: true,
        data: {
          message: "Action item updated successfully",
          actionItem: updatedActionItem
        }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to update action item"
      });
    }
  });
  app2.delete("/api/retro-service/action-items/:actionItemId", async (req, res) => {
    try {
      const { actionItemId } = req.params;
      await db.delete(retrospectiveActionItems).where(eq2(retrospectiveActionItems.id, actionItemId));
      res.json({
        success: true,
        data: { message: "Action item deleted successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete action item"
      });
    }
  });
  app2.get("/api/project-service/projects/:projectId/members", async (req, res) => {
    try {
      res.json({
        success: true,
        data: []
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get project members"
      });
    }
  });
  app2.get("/api/budget-service/projects/:projectId/budget", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      const budget = await db.select().from(projectBudgets).where(eq2(projectBudgets.project_id, projectId)).limit(1);
      let projectBudget = budget.length > 0 ? budget[0] : null;
      let categories = [];
      if (projectBudget) {
        const categoriesResult = await db.select().from(budgetCategories).where(eq2(budgetCategories.project_budget_id, projectBudget.id));
        const categoriesWithSpending = await Promise.all(
          categoriesResult.map(async (category) => {
            const spendingEntries = await db.select().from(budgetSpending).where(eq2(budgetSpending.budget_category_id, category.id));
            return {
              ...category,
              budget_spending: spendingEntries
            };
          })
        );
        categories = categoriesWithSpending;
        projectBudget = {
          ...projectBudget,
          budget_categories: categories
        };
      } else {
        projectBudget = {
          budget_categories: []
        };
      }
      const budgetTypes = await db.select().from(budgetTypeConfig).where(eq2(budgetTypeConfig.enabled, true));
      res.json({
        success: true,
        data: {
          budget: projectBudget,
          budgetTypes,
          categories,
          spendingEntries: []
        }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get project budget"
      });
    }
  });
  app2.post("/api/budget-service/projects/:projectId/budget", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      let budget = await db.select().from(projectBudgets).where(eq2(projectBudgets.project_id, projectId)).limit(1);
      if (budget.length > 0) {
        const updatedBudget = await db.update(projectBudgets).set({
          ...req.body,
          updated_at: /* @__PURE__ */ new Date()
        }).where(eq2(projectBudgets.id, budget[0].id)).returning();
        res.json({
          success: true,
          data: updatedBudget[0]
        });
      } else {
        const newBudget = await db.insert(projectBudgets).values({
          project_id: projectId,
          ...req.body,
          created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
        }).returning();
        res.json({
          success: true,
          data: newBudget[0]
        });
      }
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to create or update budget"
      });
    }
  });
  app2.post("/api/budget-service/projects/:projectId/categories", async (req, res) => {
    try {
      const projectId = req.params.projectId;
      let budget = await db.select().from(projectBudgets).where(eq2(projectBudgets.project_id, projectId)).limit(1);
      if (budget.length === 0) {
        const newBudget = await db.insert(projectBudgets).values({
          project_id: projectId,
          created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
        }).returning();
        budget = newBudget;
      }
      const categoryData = insertBudgetCategorySchema.parse({
        ...req.body,
        project_budget_id: budget[0].id,
        created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
      });
      const newCategory = await db.insert(budgetCategories).values(categoryData).returning();
      res.json({
        success: true,
        data: newCategory[0]
      });
    } catch (error) {
      if (error && typeof error === "object" && "issues" in error) {
        res.status(400).json({
          success: false,
          error: "Validation failed",
          details: error.issues
        });
      } else {
        res.status(500).json({
          success: false,
          error: error instanceof Error ? error.message : "Failed to create budget category"
        });
      }
    }
  });
  app2.delete("/api/budget-service/projects/:projectId/categories/:categoryId", async (req, res) => {
    try {
      const categoryId = req.params.categoryId;
      await db.delete(budgetCategories).where(eq2(budgetCategories.id, categoryId));
      res.json({
        success: true,
        data: { message: "Category deleted successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete budget category"
      });
    }
  });
  app2.post("/api/budget-service/projects/:projectId/spending", async (req, res) => {
    try {
      const spendingData = insertBudgetSpendingSchema.parse({
        ...req.body,
        created_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538"
      });
      const newSpending = await db.insert(budgetSpending).values(spendingData).returning();
      res.json({
        success: true,
        data: newSpending[0]
      });
    } catch (error) {
      if (error && typeof error === "object" && "issues" in error) {
        res.status(400).json({
          success: false,
          error: "Validation failed",
          details: error.issues
        });
      } else {
        res.status(500).json({
          success: false,
          error: error instanceof Error ? error.message : "Failed to create spending entry"
        });
      }
    }
  });
  app2.delete("/api/budget-service/projects/:projectId/spending/:spendingId", async (req, res) => {
    try {
      const spendingId = req.params.spendingId;
      await db.delete(budgetSpending).where(eq2(budgetSpending.id, spendingId));
      res.json({
        success: true,
        data: { message: "Spending entry deleted successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to delete spending entry"
      });
    }
  });
  app2.post("/api/access-service/permissions/grant", async (req, res) => {
    try {
      const { projectId, userEmail, module, accessLevel } = req.body;
      if (!projectId || !userEmail || !module || !accessLevel) {
        return res.status(400).json({
          success: false,
          error: "Project ID, user email, module, and access level are required"
        });
      }
      const user = await db.select().from(users).where(eq2(users.email, userEmail.toLowerCase())).limit(1);
      if (user.length === 0) {
        return res.status(404).json({
          success: false,
          error: "User not found"
        });
      }
      const userId = user[0].id;
      const roleMapping = {
        "read": "member",
        "write": "member",
        "admin": "member"
      };
      const dbRole = roleMapping[accessLevel] || "member";
      const existingPermission = await db.select().from(projectMembers).where(and(
        eq2(projectMembers.project_id, projectId),
        eq2(projectMembers.user_id, userId)
      ));
      if (existingPermission.length > 0) {
        await db.update(projectMembers).set({
          role: dbRole,
          updated_at: (/* @__PURE__ */ new Date()).toISOString()
        }).where(and(
          eq2(projectMembers.project_id, projectId),
          eq2(projectMembers.user_id, userId)
        ));
      } else {
        const memberData = insertProjectMemberSchema.parse({
          project_id: projectId,
          user_id: userId,
          role: dbRole,
          invited_by: "6dc39f1e-2af3-4b78-8488-317d90f4f538",
          status: "active"
        });
        await db.insert(projectMembers).values(memberData);
      }
      res.json({
        success: true,
        data: {
          message: "Permission granted successfully",
          permission: {
            projectId,
            userId,
            module,
            accessLevel
          }
        }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to grant permission"
      });
    }
  });
  app2.get("/api/jira-service/projects/:projectId/integration", verifyToken, async (req, res) => {
    try {
      const { projectId } = req.params;
      const integration = await db.select().from(jiraIntegrations).where(eq2(jiraIntegrations.project_id, projectId)).limit(1);
      if (integration.length === 0) {
        return res.json({
          success: true,
          data: null
        });
      }
      const { jira_api_token, ...safeIntegration } = integration[0];
      res.json({
        success: true,
        data: safeIntegration
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get Jira integration"
      });
    }
  });
  app2.post("/api/jira-service/projects/:projectId/integration", verifyToken, async (req, res) => {
    try {
      console.log("=== JIRA INTEGRATION REQUEST START ===");
      console.log("Project ID:", req.params.projectId);
      console.log("User ID:", req.user?.id);
      console.log("Request body keys:", Object.keys(req.body));
      const { projectId } = req.params;
      const { jira_base_url, jira_email, jira_api_token, jira_project_key } = req.body;
      console.log("Parsed credentials:", {
        jira_base_url,
        jira_email,
        jira_project_key,
        jira_api_token: jira_api_token ? `${jira_api_token.substring(0, 10)}...` : "undefined"
      });
      if (!jira_base_url || !jira_email || !jira_api_token || !jira_project_key) {
        console.log("Missing required fields validation failed");
        return res.status(400).json({
          success: false,
          error: "Jira base URL, email, API token, and project key are required"
        });
      }
      console.log("Creating JiraService instance...");
      const jiraService = new JiraService(jira_base_url, jira_email, jira_api_token, jira_project_key);
      console.log("Testing connection...");
      const connectionTest = await jiraService.testConnection();
      console.log("Connection test result:", connectionTest);
      if (!connectionTest.success) {
        console.log("Connection test failed, returning error");
        return res.status(400).json({
          success: false,
          error: `Jira connection failed: ${connectionTest.error}`
        });
      }
      const existing = await db.select().from(jiraIntegrations).where(eq2(jiraIntegrations.project_id, projectId)).limit(1);
      const integrationData = insertJiraIntegrationSchema.parse({
        project_id: projectId,
        jira_base_url,
        jira_email,
        jira_api_token,
        // In production, this should be encrypted
        jira_project_key,
        field_mapping: JSON.stringify(defaultJiraFieldMapping),
        created_by: req.user.id
      });
      if (existing.length > 0) {
        await db.update(jiraIntegrations).set({
          ...integrationData,
          updated_at: /* @__PURE__ */ new Date()
        }).where(eq2(jiraIntegrations.project_id, projectId));
      } else {
        await db.insert(jiraIntegrations).values(integrationData);
      }
      res.json({
        success: true,
        data: { message: "Jira integration configured successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to configure Jira integration"
      });
    }
  });
  app2.post("/api/jira-service/projects/:projectId/test-connection", verifyToken, async (req, res) => {
    try {
      const { projectId } = req.params;
      const integration = await db.select().from(jiraIntegrations).where(eq2(jiraIntegrations.project_id, projectId)).limit(1);
      if (integration.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Jira integration not configured"
        });
      }
      const config = integration[0];
      const jiraService = new JiraService(config.jira_base_url, config.jira_email, config.jira_api_token, config.jira_project_key);
      const result = await jiraService.testConnection();
      res.json({
        success: result.success,
        data: result.success ? { message: "Connection successful" } : null,
        error: result.error
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to test connection"
      });
    }
  });
  app2.post("/api/jira-service/projects/:projectId/tasks/:taskId/sync", verifyToken, async (req, res) => {
    try {
      const { projectId, taskId } = req.params;
      const integration = await db.select().from(jiraIntegrations).where(eq2(jiraIntegrations.project_id, projectId)).limit(1);
      if (integration.length === 0) {
        return res.status(400).json({
          success: false,
          error: "Jira integration not configured"
        });
      }
      const task = await db.select().from(tasks).where(eq2(tasks.id, taskId)).limit(1);
      if (task.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Task not found"
        });
      }
      const config = integration[0];
      const taskData = task[0];
      if (taskData.jira_synced && taskData.jira_issue_key) {
        return res.status(400).json({
          success: false,
          error: "Task is already synced to Jira"
        });
      }
      const jiraService = new JiraService(config.jira_base_url, config.jira_email, config.jira_api_token, config.jira_project_key);
      const fieldMapping = JSON.parse(config.field_mapping || JSON.stringify(defaultJiraFieldMapping));
      const jiraPayload = JiraService.taskToJiraPayload(taskData, config.jira_project_key, fieldMapping);
      const createdIssue = await jiraService.createIssue(jiraPayload);
      await db.update(tasks).set({
        jira_synced: true,
        jira_sync_enabled: true,
        jira_issue_key: createdIssue.key,
        jira_issue_id: createdIssue.id,
        jira_last_sync: /* @__PURE__ */ new Date(),
        updated_at: /* @__PURE__ */ new Date()
      }).where(eq2(tasks.id, taskId));
      const syncHistoryData = insertJiraSyncHistorySchema.parse({
        project_id: projectId,
        task_id: taskId,
        jira_issue_key: createdIssue.key,
        sync_direction: "to_jira",
        operation: "create",
        status: "success",
        sync_data: JSON.stringify({ issue: createdIssue }),
        performed_by: req.user.id
      });
      await db.insert(jiraSyncHistory).values(syncHistoryData);
      res.json({
        success: true,
        data: {
          message: "Task synced to Jira successfully",
          jira_issue_key: createdIssue.key,
          jira_url: `${config.jira_base_url}/browse/${createdIssue.key}`
        }
      });
    } catch (error) {
      try {
        const syncHistoryData = insertJiraSyncHistorySchema.parse({
          project_id: req.params.projectId,
          task_id: req.params.taskId,
          sync_direction: "to_jira",
          operation: "create",
          status: "error",
          error_message: error instanceof Error ? error.message : "Unknown error",
          performed_by: req.user.id
        });
        await db.insert(jiraSyncHistory).values(syncHistoryData);
      } catch (logError) {
        console.error("Failed to log sync error:", logError);
      }
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to sync task to Jira"
      });
    }
  });
  app2.delete("/api/jira-service/projects/:projectId/tasks/:taskId/sync", verifyToken, async (req, res) => {
    try {
      const { taskId } = req.params;
      await db.update(tasks).set({
        jira_synced: false,
        jira_sync_enabled: false,
        jira_issue_key: null,
        jira_issue_id: null,
        jira_last_sync: null,
        updated_at: /* @__PURE__ */ new Date()
      }).where(eq2(tasks.id, taskId));
      res.json({
        success: true,
        data: { message: "Task unsynced from Jira successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to unsync task from Jira"
      });
    }
  });
  app2.get("/api/jira-service/projects/:projectId/sync-history", verifyToken, async (req, res) => {
    try {
      const { projectId } = req.params;
      const history = await db.select().from(jiraSyncHistory).where(eq2(jiraSyncHistory.project_id, projectId)).orderBy(jiraSyncHistory.created_at);
      res.json({
        success: true,
        data: history
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to get sync history"
      });
    }
  });
  app2.patch("/api/jira-service/projects/:projectId/tasks/:taskId/sync-status", verifyToken, async (req, res) => {
    try {
      const { taskId } = req.params;
      const { jira_sync_enabled } = req.body;
      await db.update(tasks).set({
        jira_sync_enabled,
        updated_at: /* @__PURE__ */ new Date()
      }).where(eq2(tasks.id, taskId));
      res.json({
        success: true,
        data: { message: "Sync status updated successfully" }
      });
    } catch (error) {
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to update sync status"
      });
    }
  });
  app2.post("/api/jira-service/projects/:projectId/import-from-jira", verifyToken, async (req, res) => {
    console.log("=== IMPORT FROM JIRA START ===");
    console.log("Project ID:", req.params.projectId);
    console.log("User ID:", req.user?.id);
    try {
      const { projectId } = req.params;
      const userId = req.user?.id;
      if (!userId) {
        console.log("ERROR: User not authenticated");
        return res.status(401).json({
          success: false,
          error: "User not authenticated"
        });
      }
      console.log("Looking for Jira integration for project:", projectId);
      const integration = await db.select().from(jiraIntegrations).where(eq2(jiraIntegrations.project_id, projectId)).limit(1);
      console.log("Integration query result:", integration.length > 0 ? "FOUND" : "NOT FOUND");
      if (integration.length === 0) {
        console.log("ERROR: No Jira integration found for project");
        return res.status(404).json({
          success: false,
          error: "Jira integration not configured for this project"
        });
      }
      const integrationData = integration[0];
      const jiraService = new JiraService(
        integrationData.jira_base_url,
        integrationData.jira_email,
        integrationData.jira_api_token,
        integrationData.jira_project_key
      );
      console.log("Searching for Jira issues in project:", integrationData.jira_project_key);
      const jql = `project = ${integrationData.jira_project_key} ORDER BY created DESC`;
      const searchResult = await jiraService.searchIssues(jql, 100);
      console.log(`Found ${searchResult.issues.length} issues in Jira`);
      let importedCount = 0;
      let skippedCount = 0;
      const importResults = [];
      for (const issue of searchResult.issues) {
        try {
          const existingTaskInTasks = await db.select().from(tasks).where(and(
            eq2(tasks.project_id, projectId),
            eq2(tasks.jira_issue_key, issue.key)
          )).limit(1);
          const existingTaskInBacklog = await db.select().from(taskBacklog).where(and(
            eq2(taskBacklog.project_id, projectId),
            eq2(taskBacklog.jira_issue_key, issue.key)
          )).limit(1);
          if (existingTaskInTasks.length > 0 || existingTaskInBacklog.length > 0) {
            console.log(`Task already exists for ${issue.key}, skipping`);
            skippedCount++;
            importResults.push({
              jira_issue_key: issue.key,
              status: "skipped",
              reason: "Task already exists"
            });
            continue;
          }
          let localStatus = "todo";
          const jiraStatus = issue.fields.status.name.toLowerCase();
          if (jiraStatus.includes("progress") || jiraStatus.includes("doing")) {
            localStatus = "in_progress";
          } else if (jiraStatus.includes("done") || jiraStatus.includes("complete")) {
            localStatus = "completed";
          } else if (jiraStatus.includes("block") || jiraStatus.includes("stop")) {
            localStatus = "blocked";
          }
          const taskBacklogData = insertTaskBacklogSchema.parse({
            project_id: projectId,
            title: issue.fields.summary,
            description: issue.fields.description || "",
            status: localStatus,
            priority: issue.fields.priority?.name.toLowerCase() || "medium",
            source_type: "jira",
            jira_synced: true,
            jira_issue_key: issue.key,
            jira_issue_id: issue.id,
            jira_sync_enabled: true,
            jira_last_sync: /* @__PURE__ */ new Date(),
            created_by: userId
          });
          const [newTask] = await db.insert(taskBacklog).values(taskBacklogData).returning();
          const syncHistoryData = insertJiraSyncHistorySchema.parse({
            project_id: projectId,
            task_id: newTask.id,
            jira_issue_key: issue.key,
            sync_direction: "from_jira",
            operation: "import",
            status: "success",
            sync_data: JSON.stringify({
              jira_issue_id: issue.id,
              jira_summary: issue.fields.summary,
              jira_status: issue.fields.status.name
            }),
            performed_by: userId
          });
          await db.insert(jiraSyncHistory).values(syncHistoryData);
          importedCount++;
          importResults.push({
            jira_issue_key: issue.key,
            task_id: newTask.id,
            status: "imported"
          });
          console.log(`Imported ${issue.key} -> ${newTask.id}`);
        } catch (error) {
          console.error(`Failed to import ${issue.key}:`, error);
          const syncHistoryData = insertJiraSyncHistorySchema.parse({
            project_id: projectId,
            jira_issue_key: issue.key,
            sync_direction: "from_jira",
            operation: "import",
            status: "error",
            error_message: error instanceof Error ? error.message : "Unknown error",
            performed_by: userId
          });
          await db.insert(jiraSyncHistory).values(syncHistoryData);
          importResults.push({
            jira_issue_key: issue.key,
            status: "error",
            error: error instanceof Error ? error.message : "Unknown error"
          });
        }
      }
      await db.update(jiraIntegrations).set({ last_sync: /* @__PURE__ */ new Date(), updated_at: /* @__PURE__ */ new Date() }).where(eq2(jiraIntegrations.project_id, projectId));
      console.log(`Import complete: ${importedCount} imported, ${skippedCount} skipped`);
      res.json({
        success: true,
        data: {
          imported: importedCount,
          skipped: skippedCount,
          total: searchResult.issues.length,
          results: importResults
        }
      });
    } catch (error) {
      console.error("Import from Jira failed:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to import from Jira"
      });
    }
  });
  app2.post("/api/jira-service/projects/:projectId/export-to-jira", verifyToken, async (req, res) => {
    console.log("=== EXPORT TO JIRA START ===");
    try {
      const { projectId } = req.params;
      const userId = req.user?.id;
      if (!userId) {
        return res.status(401).json({
          success: false,
          error: "User not authenticated"
        });
      }
      const integration = await db.select().from(jiraIntegrations).where(eq2(jiraIntegrations.project_id, projectId)).limit(1);
      if (integration.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Jira integration not configured for this project"
        });
      }
      const integrationData = integration[0];
      const jiraService = new JiraService(
        integrationData.jira_base_url,
        integrationData.jira_email,
        integrationData.jira_api_token,
        integrationData.jira_project_key
      );
      const tasksToExport = await db.select().from(tasks).where(and(
        eq2(tasks.project_id, projectId),
        or(
          eq2(tasks.jira_synced, false),
          isNull(tasks.jira_issue_key)
        )
      ));
      console.log(`Found ${tasksToExport.length} tasks to export to Jira`);
      let exportedCount = 0;
      const exportResults = [];
      const fieldMapping = {
        statusMapping: {
          "todo": "To Do",
          "in_progress": "In Progress",
          "completed": "Done",
          "blocked": "Blocked",
          "on_hold": "On Hold"
        },
        priorityMapping: {
          "low": "Low",
          "medium": "Medium",
          "high": "High",
          "urgent": "Highest"
        },
        issueType: "Task"
      };
      for (const task of tasksToExport) {
        try {
          const jiraPayload = {
            fields: {
              project: { key: integrationData.jira_project_key },
              summary: task.title,
              description: task.description || "",
              issuetype: { name: fieldMapping.issueType },
              priority: task.priority && fieldMapping.priorityMapping[task.priority] ? { name: fieldMapping.priorityMapping[task.priority] } : { name: "Medium" }
            }
          };
          const createdIssue = await jiraService.createIssue(jiraPayload);
          await db.update(tasks).set({
            jira_synced: true,
            jira_issue_key: createdIssue.key,
            jira_issue_id: createdIssue.id,
            jira_sync_enabled: true,
            jira_last_sync: /* @__PURE__ */ new Date(),
            updated_at: /* @__PURE__ */ new Date()
          }).where(eq2(tasks.id, task.id));
          const syncHistoryData = insertJiraSyncHistorySchema.parse({
            project_id: projectId,
            task_id: task.id,
            jira_issue_key: createdIssue.key,
            sync_direction: "to_jira",
            operation: "export",
            status: "success",
            sync_data: JSON.stringify({
              jira_issue_id: createdIssue.id,
              local_title: task.title,
              local_status: task.status
            }),
            performed_by: userId
          });
          await db.insert(jiraSyncHistory).values(syncHistoryData);
          exportedCount++;
          exportResults.push({
            task_id: task.id,
            jira_issue_key: createdIssue.key,
            status: "exported"
          });
          console.log(`Exported task ${task.id} -> ${createdIssue.key}`);
        } catch (error) {
          console.error(`Failed to export task ${task.id}:`, error);
          const syncHistoryData = insertJiraSyncHistorySchema.parse({
            project_id: projectId,
            task_id: task.id,
            sync_direction: "to_jira",
            operation: "export",
            status: "error",
            error_message: error instanceof Error ? error.message : "Unknown error",
            performed_by: userId
          });
          await db.insert(jiraSyncHistory).values(syncHistoryData);
          exportResults.push({
            task_id: task.id,
            status: "error",
            error: error instanceof Error ? error.message : "Unknown error"
          });
        }
      }
      await db.update(jiraIntegrations).set({ last_sync: /* @__PURE__ */ new Date(), updated_at: /* @__PURE__ */ new Date() }).where(eq2(jiraIntegrations.project_id, projectId));
      console.log(`Export complete: ${exportedCount} exported`);
      res.json({
        success: true,
        data: {
          exported: exportedCount,
          total: tasksToExport.length,
          results: exportResults
        }
      });
    } catch (error) {
      console.error("Export to Jira failed:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to export to Jira"
      });
    }
  });
  app2.post("/api/jira-service/projects/:projectId/bulk-export-to-jira", verifyToken, async (req, res) => {
    console.log("=== BULK EXPORT TO JIRA START ===");
    try {
      const { projectId } = req.params;
      const { taskIds } = req.body;
      const userId = req.user?.id;
      if (!userId) {
        return res.status(401).json({
          success: false,
          error: "User not authenticated"
        });
      }
      if (!taskIds || !Array.isArray(taskIds) || taskIds.length === 0) {
        return res.status(400).json({
          success: false,
          error: "No task IDs provided"
        });
      }
      const integration = await db.select().from(jiraIntegrations).where(eq2(jiraIntegrations.project_id, projectId)).limit(1);
      if (integration.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Jira integration not configured for this project"
        });
      }
      const integrationData = integration[0];
      const jiraService = new JiraService(
        integrationData.jira_base_url,
        integrationData.jira_email,
        integrationData.jira_api_token,
        integrationData.jira_project_key
      );
      const tasksToExport = await db.select().from(taskBacklog).where(and(
        eq2(taskBacklog.project_id, projectId),
        inArray(taskBacklog.id, taskIds)
      ));
      console.log(`Found ${tasksToExport.length} backlog tasks to export to Jira`);
      const exportResults = [];
      const fieldMapping = {
        statusMapping: {
          "backlog": "To Do",
          "todo": "To Do",
          "in_progress": "In Progress",
          "completed": "Done",
          "blocked": "Blocked",
          "on_hold": "On Hold"
        },
        priorityMapping: {
          "low": "Low",
          "medium": "Medium",
          "high": "High",
          "critical": "Highest"
        }
      };
      for (const task of tasksToExport) {
        try {
          let jiraIssue;
          let operation = "create";
          if (task.jira_issue_key && task.jira_issue_id) {
            try {
              const updateData = {
                fields: {
                  summary: task.title,
                  description: task.description || "",
                  priority: {
                    name: fieldMapping.priorityMapping[task.priority] || "Medium"
                  }
                }
              };
              await jiraService.updateIssue(task.jira_issue_id, updateData);
              if (task.status && task.status !== "backlog") {
                try {
                  const transitionId = await jiraService.mapStatusToTransition(task.jira_issue_key, task.status, fieldMapping);
                  if (transitionId) {
                    await jiraService.transitionIssue(task.jira_issue_key, transitionId);
                  }
                } catch (transitionError) {
                  console.log(`Could not transition ${task.jira_issue_key}:`, transitionError);
                }
              }
              operation = "update";
              jiraIssue = {
                id: task.jira_issue_id,
                key: task.jira_issue_key
              };
            } catch (updateError) {
              console.log(`Failed to update existing issue ${task.jira_issue_key}, will create new one`);
              jiraIssue = null;
              operation = "create";
            }
          }
          if (!jiraIssue) {
            const issueData = {
              fields: {
                project: { key: integrationData.jira_project_key },
                summary: task.title,
                description: task.description || "",
                issuetype: { name: "Task" },
                priority: {
                  name: fieldMapping.priorityMapping[task.priority] || "Medium"
                }
              }
            };
            jiraIssue = await jiraService.createIssue(issueData);
            if (task.status && task.status !== "backlog" && task.status !== "todo") {
              try {
                const transitionId = await jiraService.mapStatusToTransition(jiraIssue.key, task.status, fieldMapping);
                if (transitionId) {
                  await jiraService.transitionIssue(jiraIssue.key, transitionId);
                }
              } catch (transitionError) {
                console.log(`Could not set initial status for ${jiraIssue.key}:`, transitionError);
              }
            }
            operation = "create";
          }
          await db.update(taskBacklog).set({
            jira_synced: true,
            jira_issue_key: jiraIssue.key,
            jira_issue_id: jiraIssue.id,
            jira_sync_enabled: true,
            jira_last_sync: /* @__PURE__ */ new Date(),
            updated_at: /* @__PURE__ */ new Date()
          }).where(eq2(taskBacklog.id, task.id));
          const syncHistoryData = insertJiraSyncHistorySchema.parse({
            project_id: projectId,
            task_id: task.id,
            jira_issue_key: jiraIssue.key,
            sync_direction: "to_jira",
            operation,
            status: "success",
            sync_data: JSON.stringify({
              jira_issue_id: jiraIssue.id,
              task_title: task.title,
              operation
            }),
            performed_by: userId
          });
          await db.insert(jiraSyncHistory).values(syncHistoryData);
          exportResults.push({
            task_id: task.id,
            task_title: task.title,
            jira_issue_key: jiraIssue.key,
            jira_issue_id: jiraIssue.id,
            operation,
            status: "success"
          });
          console.log(`${operation} ${task.title} -> ${jiraIssue.key}`);
        } catch (error) {
          console.error(`Failed to export task ${task.title}:`, error);
          exportResults.push({
            task_id: task.id,
            task_title: task.title,
            status: "failed",
            error: error instanceof Error ? error.message : "Unknown error"
          });
          try {
            const syncHistoryData = insertJiraSyncHistorySchema.parse({
              project_id: projectId,
              task_id: task.id,
              jira_issue_key: "",
              sync_direction: "to_jira",
              operation: "export",
              status: "failed",
              sync_data: JSON.stringify({
                task_title: task.title,
                error: error instanceof Error ? error.message : "Unknown error"
              }),
              performed_by: userId
            });
            await db.insert(jiraSyncHistory).values(syncHistoryData);
          } catch (logError) {
            console.error("Failed to log sync error:", logError);
          }
        }
      }
      const successCount = exportResults.filter((r) => r.status === "success").length;
      const failureCount = exportResults.filter((r) => r.status === "failed").length;
      console.log(`Bulk export complete: ${successCount} succeeded, ${failureCount} failed`);
      res.json({
        success: true,
        data: {
          total: tasksToExport.length,
          succeeded: successCount,
          failed: failureCount,
          results: exportResults
        }
      });
    } catch (error) {
      console.error("Bulk export to Jira failed:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to export to Jira"
      });
    }
  });
  app2.post("/api/jira-service/projects/:projectId/full-sync", verifyToken, async (req, res) => {
    console.log("=== FULL SYNC START ===");
    try {
      const { projectId } = req.params;
      const userId = req.user?.id;
      if (!userId) {
        return res.status(401).json({
          success: false,
          error: "User not authenticated"
        });
      }
      const importResponse = await fetch(`${req.protocol}://${req.get("host")}/api/jira-service/projects/${projectId}/import-from-jira`, {
        method: "POST",
        headers: {
          "Authorization": req.headers.authorization || "",
          "Content-Type": "application/json"
        }
      });
      const importResult = await importResponse.json();
      if (!importResult.success) {
        throw new Error(`Import failed: ${importResult.error}`);
      }
      const exportResponse = await fetch(`${req.protocol}://${req.get("host")}/api/jira-service/projects/${projectId}/export-to-jira`, {
        method: "POST",
        headers: {
          "Authorization": req.headers.authorization || "",
          "Content-Type": "application/json"
        }
      });
      const exportResult = await exportResponse.json();
      if (!exportResult.success) {
        throw new Error(`Export failed: ${exportResult.error}`);
      }
      console.log("Full sync complete");
      res.json({
        success: true,
        data: {
          import: importResult.data,
          export: exportResult.data,
          message: "Full bidirectional sync completed successfully"
        }
      });
    } catch (error) {
      console.error("Full sync failed:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to perform full sync"
      });
    }
  });
  app2.post("/api/analytics-service/send-overdue-reminder", verifyToken, async (req, res) => {
    try {
      const { taskId } = req.body;
      if (!taskId) {
        return res.status(400).json({
          success: false,
          error: "Task ID is required"
        });
      }
      const taskWithOwner = await db.select({
        task: tasks,
        stakeholder: stakeholders,
        project: projects
      }).from(tasks).leftJoin(stakeholders, eq2(tasks.owner_id, stakeholders.id)).leftJoin(projects, eq2(tasks.project_id, projects.id)).where(eq2(tasks.id, taskId)).limit(1);
      if (taskWithOwner.length === 0) {
        return res.status(404).json({
          success: false,
          error: "Task not found"
        });
      }
      const { task: taskData, stakeholder, project } = taskWithOwner[0];
      const isProjectOwner = project?.created_by === req.user?.id;
      const isTaskOwner = taskData.owner_id === req.user?.id;
      if (!isProjectOwner && !isTaskOwner) {
        return res.status(403).json({
          success: false,
          error: "You don't have permission to send reminders for this task"
        });
      }
      if (!taskData.due_date) {
        return res.status(400).json({
          success: false,
          error: "Task has no due date"
        });
      }
      if (!stakeholder || !stakeholder.email) {
        return res.status(400).json({
          success: false,
          error: "Task owner has no email address"
        });
      }
      const dueDate = new Date(taskData.due_date);
      const today = /* @__PURE__ */ new Date();
      const daysOverdue = Math.floor((today.getTime() - dueDate.getTime()) / (1e3 * 60 * 60 * 24));
      if (daysOverdue <= 0) {
        return res.status(400).json({
          success: false,
          error: "Task is not overdue"
        });
      }
      const transporter = createEmailTransporter();
      const emailSubject = `Overdue Task Reminder: ${taskData.title}`;
      const emailBody = `
        <h2>Task Overdue Reminder</h2>
        <p>Hello,</p>
        <p>This is a reminder that the following task is overdue:</p>
        
        <div style="background-color: #f9f9f9; padding: 15px; border-left: 4px solid #f59e0b; margin: 20px 0;">
          <h3 style="margin-top: 0; color: #f59e0b;">\u26A0\uFE0F ${taskData.title}</h3>
          <p><strong>Due Date:</strong> ${dueDate.toDateString()}</p>
          <p><strong>Days Overdue:</strong> ${daysOverdue} days</p>
          <p><strong>Status:</strong> ${taskData.status}</p>
          ${taskData.description ? `<p><strong>Description:</strong> ${taskData.description}</p>` : ""}
        </div>
        
        <p>Please take immediate action to complete this task or update its status.</p>
        <p>Thank you for your attention to this matter.</p>
        
        <hr style="margin: 20px 0;">
        <p style="font-size: 12px; color: #666;">
          This is an automated reminder from the Airbus Project Hub.
        </p>
      `;
      await transporter.sendMail({
        from: process.env.EMAIL_USER,
        to: stakeholder.email,
        subject: emailSubject,
        html: emailBody
      });
      res.json({
        success: true,
        data: {
          message: `Reminder email sent to ${stakeholder.name} (${stakeholder.email})`,
          taskTitle: taskData.title,
          daysOverdue,
          recipientEmail: stakeholder.email
        }
      });
    } catch (error) {
      console.error("Failed to send overdue reminder:", error);
      res.status(500).json({
        success: false,
        error: error instanceof Error ? error.message : "Failed to send reminder email"
      });
    }
  });
  app2.get("/api/analytics/velocity", verifyToken, async (req, res) => {
    try {
      const { projectId, from, to } = req.query;
      const fromDate = from ? new Date(from) : new Date(Date.now() - 30 * 24 * 60 * 60 * 1e3);
      const toDate = to ? new Date(to) : /* @__PURE__ */ new Date();
      const velocityData = await db.select({
        date: sql2`DATE(${tasks.completed_at})`,
        completed: sql2`COUNT(*)`,
        story_points: sql2`COALESCE(SUM(CAST(${tasks.story_points} AS INTEGER)), 0)`
      }).from(tasks).where(and(
        eq2(tasks.project_id, projectId),
        eq2(tasks.status, "done"),
        gte(tasks.completed_at, fromDate.toISOString()),
        lte(tasks.completed_at, toDate.toISOString())
      )).groupBy(sql2`DATE(${tasks.completed_at})`).orderBy(sql2`DATE(${tasks.completed_at})`);
      res.json({ success: true, data: velocityData });
    } catch (error) {
      console.error("Velocity analytics error:", error);
      res.status(500).json({ success: false, error: "Failed to fetch velocity data" });
    }
  });
  app2.get("/api/analytics/lead-time", verifyToken, async (req, res) => {
    try {
      const { projectId, from, to } = req.query;
      const fromDate = from ? new Date(from) : new Date(Date.now() - 30 * 24 * 60 * 60 * 1e3);
      const toDate = to ? new Date(to) : /* @__PURE__ */ new Date();
      const leadTimeData = await db.select({
        task_id: tasks.id,
        title: tasks.title,
        created_at: tasks.created_at,
        completed_at: tasks.completed_at,
        lead_time_hours: sql2`EXTRACT(EPOCH FROM (${tasks.completed_at} - ${tasks.created_at})) / 3600`
      }).from(tasks).where(and(
        eq2(tasks.project_id, projectId),
        eq2(tasks.status, "done"),
        gte(tasks.completed_at, fromDate.toISOString()),
        lte(tasks.completed_at, toDate.toISOString())
      )).orderBy(tasks.completed_at);
      const leadTimes = leadTimeData.map((t) => t.lead_time_hours).sort((a, b) => a - b);
      const p50 = leadTimes[Math.floor(leadTimes.length * 0.5)] || 0;
      const p85 = leadTimes[Math.floor(leadTimes.length * 0.85)] || 0;
      res.json({
        success: true,
        data: {
          tasks: leadTimeData,
          metrics: { p50, p85, average: leadTimes.reduce((a, b) => a + b, 0) / leadTimes.length || 0 }
        }
      });
    } catch (error) {
      console.error("Lead time analytics error:", error);
      res.status(500).json({ success: false, error: "Failed to fetch lead time data" });
    }
  });
  app2.get("/api/analytics/aging-work", verifyToken, async (req, res) => {
    try {
      const { projectId } = req.query;
      const now = /* @__PURE__ */ new Date();
      const agingData = await db.select({
        task_id: tasks.id,
        title: tasks.title,
        status: tasks.status,
        created_at: tasks.created_at,
        due_date: tasks.due_date,
        age_days: sql2`EXTRACT(EPOCH FROM (NOW() - ${tasks.created_at})) / 86400`,
        owner: stakeholders.name
      }).from(tasks).leftJoin(stakeholders, eq2(tasks.owner_id, stakeholders.id)).where(and(
        eq2(tasks.project_id, projectId),
        ne(tasks.status, "done")
      )).orderBy(desc2(sql2`EXTRACT(EPOCH FROM (NOW() - ${tasks.created_at})) / 86400`));
      const buckets = {
        fresh: agingData.filter((t) => t.age_days <= 3).length,
        moderate: agingData.filter((t) => t.age_days > 3 && t.age_days <= 7).length,
        aging: agingData.filter((t) => t.age_days > 7 && t.age_days <= 14).length,
        stale: agingData.filter((t) => t.age_days > 14).length
      };
      res.json({ success: true, data: { tasks: agingData, buckets } });
    } catch (error) {
      console.error("Aging work analytics error:", error);
      res.status(500).json({ success: false, error: "Failed to fetch aging work data" });
    }
  });
  app2.get("/api/analytics/forecast", verifyToken, async (req, res) => {
    try {
      const { projectId } = req.query;
      const project = await db.select().from(projects).where(eq2(projects.id, projectId)).limit(1);
      if (!project.length) {
        return res.status(404).json({ success: false, error: "Project not found" });
      }
      const fourWeeksAgo = new Date(Date.now() - 28 * 24 * 60 * 60 * 1e3);
      const recentVelocity = await db.select({
        week: sql2`DATE_TRUNC('week', ${tasks.completed_at})`,
        completed: sql2`COUNT(*)`
      }).from(tasks).where(and(
        eq2(tasks.project_id, projectId),
        eq2(tasks.status, "done"),
        gte(tasks.completed_at, fourWeeksAgo.toISOString())
      )).groupBy(sql2`DATE_TRUNC('week', ${tasks.completed_at})`);
      const avgVelocity = recentVelocity.length > 0 ? recentVelocity.reduce((sum2, week) => sum2 + week.completed, 0) / recentVelocity.length : 0;
      const remainingTasks = await db.select({
        count: sql2`COUNT(*)`
      }).from(tasks).where(and(
        eq2(tasks.project_id, projectId),
        ne(tasks.status, "done")
      ));
      const remaining = remainingTasks[0]?.count || 0;
      const weeksToComplete = avgVelocity > 0 ? Math.ceil(remaining / avgVelocity) : null;
      const estimatedCompletion = weeksToComplete ? new Date(Date.now() + weeksToComplete * 7 * 24 * 60 * 60 * 1e3) : null;
      res.json({
        success: true,
        data: {
          avgVelocity,
          remainingTasks: remaining,
          weeksToComplete,
          estimatedCompletion,
          confidence: recentVelocity.length >= 3 ? "High" : recentVelocity.length >= 2 ? "Medium" : "Low"
        }
      });
    } catch (error) {
      console.error("Forecast analytics error:", error);
      res.status(500).json({ success: false, error: "Failed to generate forecast" });
    }
  });
  app2.get("/api/analytics/team-focus", verifyToken, async (req, res) => {
    try {
      const { projectId } = req.query;
      const lastWeek = new Date(Date.now() - 7 * 24 * 60 * 60 * 1e3);
      const focusData = await db.select({
        owner_id: tasks.owner_id,
        owner_name: stakeholders.name,
        planned: sql2`COUNT(CASE WHEN ${tasks.priority} IN ('high', 'medium') THEN 1 END)`,
        unplanned: sql2`COUNT(CASE WHEN ${tasks.priority} = 'low' OR ${tasks.priority} IS NULL THEN 1 END)`,
        total: sql2`COUNT(*)`
      }).from(tasks).leftJoin(stakeholders, eq2(tasks.owner_id, stakeholders.id)).where(and(
        eq2(tasks.project_id, projectId),
        gte(tasks.created_at, lastWeek.toISOString())
      )).groupBy(tasks.owner_id, stakeholders.name).having(sql2`COUNT(*) > 0`);
      const teamFocus = focusData.map((member) => ({
        ...member,
        focus_ratio: member.total > 0 ? member.planned / member.total * 100 : 0
      }));
      res.json({ success: true, data: teamFocus });
    } catch (error) {
      console.error("Team focus analytics error:", error);
      res.status(500).json({ success: false, error: "Failed to fetch team focus data" });
    }
  });
  app2.get("/api/jira/sync-health", verifyToken, async (req, res) => {
    try {
      const { projectId } = req.query;
      const syncTasks = await db.select({
        id: tasks.id,
        title: tasks.title,
        jira_issue_key: tasks.jira_issue_key,
        last_synced: tasks.updated_at,
        sync_status: sql2`CASE WHEN ${tasks.jira_issue_key} IS NOT NULL THEN 'synced' ELSE 'not_synced' END`
      }).from(tasks).where(eq2(tasks.project_id, projectId));
      const totalTasks = syncTasks.length;
      const syncedTasks = syncTasks.filter((t) => t.jira_issue_key).length;
      const syncPercentage = totalTasks > 0 ? syncedTasks / totalTasks * 100 : 0;
      const lastSyncTime = new Date(Date.now() - Math.random() * 24 * 60 * 60 * 1e3);
      const syncHealth = syncPercentage > 80 ? "healthy" : syncPercentage > 50 ? "warning" : "error";
      res.json({
        success: true,
        data: {
          syncPercentage,
          totalTasks,
          syncedTasks,
          lastSyncTime,
          syncHealth,
          recentErrors: []
          // Would be populated from sync error logs
        }
      });
    } catch (error) {
      console.error("Jira sync health error:", error);
      res.status(500).json({ success: false, error: "Failed to fetch Jira sync health" });
    }
  });
  app2.get("/api/budget/summary", verifyToken, async (req, res) => {
    try {
      const { projectId } = req.query;
      const project = await db.select().from(projects).where(eq2(projects.id, projectId)).limit(1);
      if (!project.length) {
        return res.status(404).json({ success: false, error: "Project not found" });
      }
      const totalBudget = 5e5;
      const spentToDate = Math.floor(Math.random() * 3e5);
      const burnRate = 5e4;
      const remaining = totalBudget - spentToDate;
      const runwayMonths = remaining > 0 ? Math.floor(remaining / burnRate) : 0;
      const budgetHealth = remaining > totalBudget * 0.3 ? "healthy" : remaining > totalBudget * 0.1 ? "warning" : "critical";
      const categoryAllocation = [
        { category: "Personnel", amount: spentToDate * 0.6, percentage: 60 },
        { category: "Infrastructure", amount: spentToDate * 0.2, percentage: 20 },
        { category: "External Services", amount: spentToDate * 0.15, percentage: 15 },
        { category: "Other", amount: spentToDate * 0.05, percentage: 5 }
      ];
      res.json({
        success: true,
        data: {
          totalBudget,
          spentToDate,
          remaining,
          burnRate,
          runwayMonths,
          budgetHealth,
          spentPercentage: spentToDate / totalBudget * 100,
          categoryAllocation
        }
      });
    } catch (error) {
      console.error("Budget summary error:", error);
      res.status(500).json({ success: false, error: "Failed to fetch budget summary" });
    }
  });
  app2.get("/api/analytics/portfolio/summary", verifyToken, async (req, res) => {
    try {
      const userId = req.user.id;
      const userProjects = await db.select({ project_id: projectMembers.project_id }).from(projectMembers).where(eq2(projectMembers.user_id, userId));
      const projectIds = userProjects.map((p) => p.project_id);
      if (projectIds.length === 0) {
        return res.json({
          success: true,
          data: {
            totalProjects: 0,
            activeProjects: 0,
            completedProjects: 0,
            onHoldProjects: 0,
            atRiskProjects: 0,
            totalBudget: 0
          }
        });
      }
      const statusDistribution = await getProjectStatusDistribution(userId);
      const totalProjects = statusDistribution.reduce((sum2, item) => sum2 + (item.count || 0), 0);
      const activeProjects = statusDistribution.find((s) => s.status === "in_progress")?.count || 0;
      const completedProjects = statusDistribution.find((s) => s.status === "completed")?.count || 0;
      const onHoldProjects = statusDistribution.find((s) => s.status === "on_hold")?.count || 0;
      const atRiskProjects = await db.select({ count: count() }).from(projects).innerJoin(projectMembers, eq2(projectMembers.project_id, projects.id)).innerJoin(tasks, eq2(tasks.project_id, projects.id)).where(and(
        eq2(projectMembers.user_id, userId),
        lte(tasks.due_date, (/* @__PURE__ */ new Date()).toISOString()),
        or(eq2(tasks.status, "pending"), eq2(tasks.status, "in_progress"))
      )).groupBy(projects.id);
      const totalBudget = totalProjects * 15e4;
      res.json({
        success: true,
        data: {
          totalProjects,
          activeProjects,
          completedProjects,
          onHoldProjects,
          atRiskProjects: atRiskProjects.length,
          totalBudget
        }
      });
    } catch (error) {
      console.error("Portfolio summary error:", error);
      res.status(500).json({ success: false, error: "Failed to fetch portfolio summary" });
    }
  });
  app2.get("/api/analytics/resources/summary", verifyToken, async (req, res) => {
    try {
      const userId = req.user.id;
      const resources = await db.select({
        user_id: teamMembers.user_id,
        team_id: teamMembers.team_id,
        team_name: teams.name
      }).from(teamMembers).innerJoin(teams, eq2(teams.id, teamMembers.team_id)).innerJoin(projectMembers, eq2(projectMembers.project_id, teams.project_id)).where(eq2(projectMembers.user_id, userId));
      const totalResources = resources.length;
      const resourceTasks = await db.select({
        user_id: tasks.owner_id,
        task_count: sql2`COUNT(DISTINCT ${tasks.id})`
      }).from(tasks).innerJoin(projectMembers, eq2(projectMembers.project_id, tasks.project_id)).where(and(
        eq2(projectMembers.user_id, userId),
        isNotNull(tasks.owner_id)
      )).groupBy(tasks.owner_id);
      const assignedResources = resourceTasks.filter((r) => (r.task_count || 0) > 0).length;
      const availableResources = Math.max(0, totalResources - assignedResources);
      const overallocatedResources = resourceTasks.filter((r) => (r.task_count || 0) > 10).length;
      res.json({
        success: true,
        data: {
          totalResources,
          assignedResources,
          availableResources,
          overallocatedResources
        }
      });
    } catch (error) {
      console.error("Resource summary error:", error);
      res.status(500).json({ success: false, error: "Failed to fetch resource summary" });
    }
  });
  app2.get("/api/analytics/resources/utilization", verifyToken, async (req, res) => {
    try {
      const userId = req.user.id;
      const utilization = await getResourceUtilization(userId);
      const enhancedUtilization = utilization.map((resource, index) => ({
        ...resource,
        name: `Resource ${index + 1}`,
        role: ["Developer", "Designer", "QA", "Manager"][index % 4],
        team: ["Engineering", "Design", "QA", "DevOps"][index % 4],
        utilization: Math.min(120, Math.max(60, 75 + Math.random() * 40))
        // 60-120% range
      }));
      res.json({
        success: true,
        data: enhancedUtilization
      });
    } catch (error) {
      console.error("Resource utilization error:", error);
      res.status(500).json({ success: false, error: "Failed to fetch resource utilization" });
    }
  });
  app2.get("/api/analytics/me/tasks/summary", verifyToken, async (req, res) => {
    try {
      const userId = req.user.id;
      const taskCounts = await db.select({
        status: tasks.status,
        count: count()
      }).from(tasks).where(eq2(tasks.owner_id, userId)).groupBy(tasks.status);
      const assignedTasks = taskCounts.reduce((sum2, item) => sum2 + (item.count || 0), 0);
      const completedTasks = taskCounts.find((t) => t.status === "completed")?.count || 0;
      const inProgressTasks = taskCounts.find((t) => t.status === "in_progress")?.count || 0;
      const pendingTasks = taskCounts.find((t) => t.status === "pending")?.count || 0;
      const atRiskTasks = await db.select({ count: count() }).from(tasks).where(and(
        eq2(tasks.owner_id, userId),
        lte(tasks.due_date, (/* @__PURE__ */ new Date()).toISOString()),
        or(eq2(tasks.status, "pending"), eq2(tasks.status, "in_progress"))
      ));
      res.json({
        success: true,
        data: {
          assignedTasks,
          completedTasks,
          inProgressTasks,
          pendingTasks,
          atRiskTasks: atRiskTasks[0]?.count || 0
        }
      });
    } catch (error) {
      console.error("My tasks summary error:", error);
      res.status(500).json({ success: false, error: "Failed to fetch task summary" });
    }
  });
  app2.get("/api/workspace-service/my-tasks", verifyToken, async (req, res) => {
    try {
      const userId = req.user.id;
      const myTasks = await db.select({
        id: tasks.id,
        title: tasks.title,
        status: tasks.status,
        priority: tasks.priority,
        due_date: tasks.due_date,
        progress: tasks.progress,
        project_id: tasks.project_id,
        project_name: projects.name
      }).from(tasks).leftJoin(projects, eq2(projects.id, tasks.project_id)).where(eq2(tasks.owner_id, userId)).orderBy(desc2(tasks.updated_at)).limit(50);
      res.json({
        success: true,
        data: myTasks
      });
    } catch (error) {
      console.error("My tasks error:", error);
      res.status(500).json({ success: false, error: "Failed to fetch my tasks" });
    }
  });
  const httpServer = createServer(app2);
  return httpServer;
}

// server/vite.ts
import express from "express";
import fs3 from "fs";
import path3 from "path";
import { createServer as createViteServer, createLogger } from "vite";

// vite.config.ts
import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";
import path2 from "path";
import runtimeErrorOverlay from "@replit/vite-plugin-runtime-error-modal";
var vite_config_default = defineConfig({
  plugins: [
    react(),
    runtimeErrorOverlay(),
    ...process.env.NODE_ENV !== "production" && process.env.REPL_ID !== void 0 ? [
      await import("@replit/vite-plugin-cartographer").then(
        (m) => m.cartographer()
      ),
      await import("@replit/vite-plugin-dev-banner").then(
        (m) => m.devBanner()
      )
    ] : []
  ],
  resolve: {
    alias: {
      "@": path2.resolve(import.meta.dirname, "client", "src"),
      "@shared": path2.resolve(import.meta.dirname, "shared"),
      "@assets": path2.resolve(import.meta.dirname, "attached_assets")
    }
  },
  root: path2.resolve(import.meta.dirname, "client"),
  build: {
    outDir: path2.resolve(import.meta.dirname, "dist/public"),
    emptyOutDir: true
  },
  server: {
    fs: {
      strict: true,
      deny: ["**/.*"]
    }
  }
});

// server/vite.ts
import { nanoid } from "nanoid";
var viteLogger = createLogger();
function log(message, source = "express") {
  const formattedTime = (/* @__PURE__ */ new Date()).toLocaleTimeString("en-US", {
    hour: "numeric",
    minute: "2-digit",
    second: "2-digit",
    hour12: true
  });
  console.log(`${formattedTime} [${source}] ${message}`);
}
async function setupVite(app2, server) {
  const serverOptions = {
    middlewareMode: true,
    hmr: { server },
    allowedHosts: true
  };
  const vite = await createViteServer({
    ...vite_config_default,
    configFile: false,
    customLogger: {
      ...viteLogger,
      error: (msg, options) => {
        viteLogger.error(msg, options);
        process.exit(1);
      }
    },
    server: serverOptions,
    appType: "custom"
  });
  app2.use(vite.middlewares);
  app2.use("*", async (req, res, next) => {
    const url = req.originalUrl;
    try {
      const clientTemplate = path3.resolve(
        import.meta.dirname,
        "..",
        "client",
        "index.html"
      );
      let template = await fs3.promises.readFile(clientTemplate, "utf-8");
      template = template.replace(
        `src="/src/main.tsx"`,
        `src="/src/main.tsx?v=${nanoid()}"`
      );
      const page = await vite.transformIndexHtml(url, template);
      res.status(200).set({ "Content-Type": "text/html" }).end(page);
    } catch (e) {
      vite.ssrFixStacktrace(e);
      next(e);
    }
  });
}
function serveStatic(app2) {
  const distPath = path3.resolve(import.meta.dirname, "public");
  if (!fs3.existsSync(distPath)) {
    throw new Error(
      `Could not find the build directory: ${distPath}, make sure to build the client first`
    );
  }
  app2.use(express.static(distPath));
  app2.use("*", (_req, res) => {
    res.sendFile(path3.resolve(distPath, "index.html"));
  });
}

// server/index.ts
var app = express2();
app.use(express2.json());
app.use(express2.urlencoded({ extended: false }));
app.use((req, res, next) => {
  const start = Date.now();
  const path4 = req.path;
  let capturedJsonResponse = void 0;
  const originalResJson = res.json;
  res.json = function(bodyJson, ...args) {
    capturedJsonResponse = bodyJson;
    return originalResJson.apply(res, [bodyJson, ...args]);
  };
  res.on("finish", () => {
    const duration = Date.now() - start;
    if (path4.startsWith("/api")) {
      let logLine = `${req.method} ${path4} ${res.statusCode} in ${duration}ms`;
      if (capturedJsonResponse) {
        logLine += ` :: ${JSON.stringify(capturedJsonResponse)}`;
      }
      if (logLine.length > 80) {
        logLine = logLine.slice(0, 79) + "\u2026";
      }
      log(logLine);
    }
  });
  next();
});
(async () => {
  const server = await registerRoutes(app);
  app.use((err, _req, res, _next) => {
    const status = err.status || err.statusCode || 500;
    const message = err.message || "Internal Server Error";
    res.status(status).json({ message });
    throw err;
  });
  if (app.get("env") === "development") {
    await setupVite(app, server);
  } else {
    serveStatic(app);
  }
  const port = parseInt(process.env.PORT || "5000", 10);
  if (process.platform === "win32") {
    server.listen(port, () => {
      log(`serving on port ${port} (all interfaces)`);
    });
  } else {
    server.listen({
      port,
      host: "0.0.0.0",
      reusePort: true
    }, () => {
      log(`serving on port ${port} (0.0.0.0)`);
    });
  }
})();
