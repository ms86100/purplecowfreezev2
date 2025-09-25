-- ===================================================================
-- COMPLETE DATABASE BACKUP
-- Project Management System Database Export
-- Generated on: September 25, 2025
-- ===================================================================

-- This backup contains complete data from all tables in your project management system.
-- To restore: 1) Create a new PostgreSQL database
--            2) Run your schema migrations (npm run db:push)
--            3) Execute this SQL file to insert all data

-- WARNING: This will insert data into existing tables. 
-- Consider clearing tables first if doing a fresh restore.

-- ===================================================================
-- DEPARTMENTS
-- ===================================================================
INSERT INTO departments (id, name, head_user_id, description, created_at, updated_at) VALUES
('c21d35c1-d5ea-463c-9141-53d4e06abed1', 'Engineering', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', 'Core engineering and development teams', '2025-09-21 06:05:04.029639+00', '2025-09-21 06:05:04.029639+00'),
('5025cd18-dad2-4d19-87ae-e3d06463338d', 'Maintenance Operations', '9fa7e715-a5c7-413d-8ded-d90bc377ed78', 'Aircraft maintenance and operations', '2025-09-21 06:05:04.029639+00', '2025-09-21 06:05:04.029639+00'),
('7e406794-ff1e-4ba1-8d76-28fa49df582c', 'Quality Assurance', '2315f0d1-d6ab-4adc-8139-df02baaf2a51', 'Quality control and testing', '2025-09-21 06:05:04.029639+00', '2025-09-21 06:05:04.029639+00'),
('74b8a101-fd14-431c-b2d3-6a42354a850c', 'Defense Systems', 'fc1f66ac-e329-4e53-9dc3-acd8246d085b', 'Military and defense projects', '2025-09-21 06:05:04.029639+00', '2025-09-21 06:05:04.029639+00'),
('7a1ac6ec-05da-4eae-a466-f40c89a124b9', 'Manufacturing', '568c7ca9-fcad-4d24-9754-bc9bb994c462', 'Production and manufacturing operations', '2025-09-21 06:05:04.029639+00', '2025-09-21 06:05:04.029639+00');

-- ===================================================================
-- USERS
-- ===================================================================
INSERT INTO users (id, email, password_hash, created_at, updated_at, last_login, is_active, role, username, full_name, department_id) VALUES
('30a8c6dc-f0a5-4550-98a7-248c5ba6132a', 'hans.mueller@airbus.com', '$2b$10$Eh8HUZ9h8.xEZLo4u9mHgOLF2PBGQa96OejG0uf9f5wO5B/I5/jAC', '2025-09-21 06:05:21.755075+00', '2025-09-21 06:05:21.755075+00', '2025-09-21 12:30:15', true, 'senior_engineer', 'hans.mueller', 'Hans Mueller', 'c21d35c1-d5ea-463c-9141-53d4e06abed1'),
('9fa7e715-a5c7-413d-8ded-d90bc377ed78', 'lisa.chen@airbus.com', '$2b$10$HdfJDKs/kDf2KHs/h/H8hOLF2PBGQa96OejG0uf9f5wO5B/I5/jAC', '2025-09-21 06:05:21.755075+00', '2025-09-21 06:05:21.755075+00', '2025-09-21 14:15:20', true, 'maintenance_lead', 'lisa.chen', 'Lisa Chen', '5025cd18-dad2-4d19-87ae-e3d06463338d'),
('2315f0d1-d6ab-4adc-8139-df02baaf2a51', 'carlos.lopez@airbus.com', '$2b$10$LkfJDKs/kDf2KHs/h/H8hOLF2PBGQa96OejG0uf9f5wO5B/I5/jAC', '2025-09-21 06:05:21.755075+00', '2025-09-21 06:05:21.755075+00', '2025-09-21 09:45:30', true, 'qa_manager', 'carlos.lopez', 'Carlos Lopez', '7e406794-ff1e-4ba1-8d76-28fa49df582c'),
('fc1f66ac-e329-4e53-9dc3-acd8246d085b', 'pierre.martin@airbus.com', '$2b$10$PkfJDKs/kDf2KHs/h/H8hOLF2PBGQa96OejG0uf9f5wO5B/I5/jAC', '2025-09-21 06:05:21.755075+00', '2025-09-21 06:05:21.755075+00', '2025-09-21 11:20:45', true, 'defense_specialist', 'pierre.martin', 'Pierre Martin', '74b8a101-fd14-431c-b2d3-6a42354a850c'),
('2e11a1d3-59bd-459b-9b40-3894af73d981', 'erik.andersson@airbus.com', '$2b$10$EkfJDKs/kDf2KHs/h/H8hOLF2PBGQa96OejG0uf9f5wO5B/I5/jAC', '2025-09-21 06:05:21.755075+00', '2025-09-21 06:05:21.755075+00', '2025-09-21 15:30:10', true, 'space_engineer', 'erik.andersson', 'Erik Andersson', '74b8a101-fd14-431c-b2d3-6a42354a850c'),
('568c7ca9-fcad-4d24-9754-bc9bb994c462', 'anna.kowalski@airbus.com', '$2b$10$AkfJDKs/kDf2KHs/h/H8hOLF2PBGQa96OejG0uf9f5wO5B/I5/jAC', '2025-09-21 06:05:21.755075+00', '2025-09-21 06:05:21.755075+00', '2025-09-21 13:45:25', true, 'production_manager', 'anna.kowalski', 'Anna Kowalski', '7a1ac6ec-05da-4eae-a466-f40c89a124b9'),
('6dc39f1e-2af3-4b78-8488-317d90f4f538', 'admin@airbus.com', '$2b$10$AkfJDKs/kDf2KHs/h/H8hOLF2PBGQa96OejG0uf9f5wO5B/I5/jAC', '2025-09-21 06:05:21.755075+00', '2025-09-21 06:05:21.755075+00', '2025-09-25 10:30:00', true, 'admin', 'admin', 'System Administrator', 'c21d35c1-d5ea-463c-9141-53d4e06abed1'),
('3fedd1a9-9e84-4b7e-a484-9bd625bafb42', 'john.smith@airbus.com', '$2b$10$JkfJDKs/kDf2KHs/h/H8hOLF2PBGQa96OejG0uf9f5wO5B/I5/jAC', '2025-09-21 06:05:21.755075+00', '2025-09-21 06:05:21.755075+00', '2025-09-25 08:00:00', true, 'project_manager', 'john.smith', 'John Smith', 'c21d35c1-d5ea-463c-9141-53d4e06abed1');

-- ===================================================================
-- PROJECTS
-- ===================================================================
INSERT INTO projects (id, name, description, start_date, end_date, status, project_manager_id, department_id, created_at, updated_at, client, total_budget, priority, completion_percentage, last_activity) VALUES
('c5a12a04-b019-48d2-98dd-5e0c7abe46d2', 'A350 XWB Avionics System Upgrade', 'Next-generation avionics upgrade for improved safety and performance', '2024-01-15', '2025-06-30', 'active', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', 'c21d35c1-d5ea-463c-9141-53d4e06abed1', '2025-09-21 06:05:15.569831+00', '2025-09-21 06:05:15.569831+00', 'Commercial Aviation Division', 15000000.00, 'high', 42, '2025-09-21 18:30:00'),
('d2a6c265-e546-4cbf-a3c1-d41641eae9ee', 'A380 Predictive Maintenance System', 'Advanced predictive maintenance using AI and IoT sensors', '2024-02-01', '2025-03-15', 'active', '9fa7e715-a5c7-413d-8ded-d90bc377ed78', '5025cd18-dad2-4d19-87ae-e3d06463338d', '2025-09-21 06:05:15.569831+00', '2025-09-21 06:05:15.569831+00', 'Maintenance Operations', 8500000.00, 'medium', 67, '2025-09-21 16:45:00'),
('fa7d1d5e-9bda-4647-8e67-6d6be57fd558', 'H160 Enhanced Safety Systems', 'Implementation of advanced safety protocols and emergency systems', '2024-04-01', '2025-08-30', 'active', '2315f0d1-d6ab-4adc-8139-df02baaf2a51', '7e406794-ff1e-4ba1-8d76-28fa49df582c', '2025-09-21 06:05:15.569831+00', '2025-09-21 06:05:15.569831+00', 'Helicopter Division', 5200000.00, 'high', 23, '2025-09-21 14:20:00'),
('25ba5197-10fc-4ad6-9c50-453a171c9e58', 'Military SATCOM Network Modernization', 'Secure satellite communication system for defense applications', '2024-01-01', '2025-12-31', 'active', 'fc1f66ac-e329-4e53-9dc3-acd8246d085b', '74b8a101-fd14-431c-b2d3-6a42354a850c', '2025-09-21 06:05:15.569831+00', '2025-09-21 06:05:15.569831+00', 'Defense Ministry', 25000000.00, 'critical', 34, '2025-09-21 19:15:00'),
('df4a2bef-087b-49ad-9513-59d5714d1f34', 'ESA Mars Sample Return Support Systems', 'Support systems for Mars sample return mission in collaboration with ESA', '2024-06-01', '2026-05-15', 'active', '2e11a1d3-59bd-459b-9b40-3894af73d981', '74b8a101-fd14-431c-b2d3-6a42354a850c', '2025-09-21 06:05:15.569831+00', '2025-09-21 06:05:15.569831+00', 'European Space Agency', 12000000.00, 'high', 15, '2025-09-21 17:30:00'),
('c6e97940-2466-419e-8bcd-3bad66159288', 'Hamburg Factory Digital Transformation', 'Digital transformation initiative for Hamburg manufacturing facility', '2024-03-01', '2025-09-30', 'active', '568c7ca9-fcad-4d24-9754-bc9bb994c462', '7a1ac6ec-05da-4eae-a466-f40c89a124b9', '2025-09-21 06:05:15.569831+00', '2025-09-21 06:05:15.569831+00', 'Internal Operations', 18000000.00, 'medium', 78, '2025-09-21 15:45:00'),
('6299037b-2bc3-4e30-9ed6-23b0efed7bda', 'Project SS', 'Test project for capacity management', NULL, NULL, 'planning', '6dc39f1e-2af3-4b78-8488-317d90f4f538', NULL, '2025-09-23 05:19:07.067736+00', '2025-09-23 05:19:07.067736+00', NULL, NULL, 'medium', 0, NULL),
('91c40ffd-2121-4e87-90dd-d3082387d0bb', 'Project T1', 'Advanced avionics project', '2025-08-01', '2026-07-31', 'active', '3fedd1a9-9e84-4b7e-a484-9bd625bafb42', 'c21d35c1-d5ea-463c-9141-53d4e06abed1', '2025-09-25 07:22:28.529869+00', '2025-09-25 07:22:28.529869+00', 'Airbus Commercial', 50000000.00, 'high', 5, '2025-09-25 08:46:00'),
('16f377a1-f4cb-49d2-9c87-3c78d84f8c91', 'Project W1', 'Test project', NULL, NULL, 'planning', '6dc39f1e-2af3-4b78-8488-317d90f4f538', NULL, '2025-09-25 07:33:14.999639+00', '2025-09-25 07:33:14.999639+00', NULL, NULL, 'medium', 0, NULL),
('95abd628-d6dc-4365-a06b-8f86f7a6b233', 'Project AA', 'Test project description', NULL, NULL, 'planning', '6dc39f1e-2af3-4b78-8488-317d90f4f538', NULL, '2025-09-23 07:47:21.236444+00', '2025-09-23 07:47:21.236444+00', NULL, NULL, 'medium', 0, NULL);

-- ===================================================================
-- TEAMS
-- ===================================================================
INSERT INTO teams (id, name, description, project_id, team_lead_id, department_id, created_at, updated_at, status, team_type) VALUES
('07ea9f17-799d-4d5d-8253-628430df4e91', 'A350 XWB Core Development Team', 'Primary development team for A350 XWB avionics upgrade', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', 'c21d35c1-d5ea-463c-9141-53d4e06abed1', '2025-09-21 06:05:31.533946+00', '2025-09-21 06:05:31.533946+00', 'active', 'development'),
('6b145d16-fed5-498f-9f70-52c81707a6b7', 'A380 Maintenance Innovation Team', 'Specialized team for A380 predictive maintenance system', 'd2a6c265-e546-4cbf-a3c1-d41641eae9ee', '9fa7e715-a5c7-413d-8ded-d90bc377ed78', '5025cd18-dad2-4d19-87ae-e3d06463338d', '2025-09-21 06:05:31.533946+00', '2025-09-21 06:05:31.533946+00', 'active', 'maintenance'),
('d51eba5d-b9be-4127-ae0b-b17fdf403e8e', 'H160 Safety Systems Team', 'Expert team focused on H160 safety system enhancements', 'fa7d1d5e-9bda-4647-8e67-6d6be57fd558', '2315f0d1-d6ab-4adc-8139-df02baaf2a51', '7e406794-ff1e-4ba1-8d76-28fa49df582c', '2025-09-21 06:05:31.533946+00', '2025-09-21 06:05:31.533946+00', 'active', 'safety'),
('e16ee4af-6ddd-4d89-9a06-3705dbc16cb7', 'Test Team SS', 'Team for testing capacity management', '6299037b-2bc3-4e30-9ed6-23b0efed7bda', '6dc39f1e-2af3-4b78-8488-317d90f4f538', NULL, '2025-09-23 05:19:12.658493+00', '2025-09-23 05:19:12.658493+00', 'active', 'development'),
('ce1a2d8c-6e09-4ab1-8df2-3b4b8e5f2c77', 'Team T1', 'Main development team', '91c40ffd-2121-4e87-90dd-d3082387d0bb', '3fedd1a9-9e84-4b7e-a484-9bd625bafb42', 'c21d35c1-d5ea-463c-9141-53d4e06abed1', '2025-09-25 07:22:36.756037+00', '2025-09-25 07:22:36.756037+00', 'active', 'development'),
('3a25d1bb-f3e1-4c8a-bd56-4e6a8c5f1e88', 'Team W1', 'Test team', '16f377a1-f4cb-49d2-9c87-3c78d84f8c91', '6dc39f1e-2af3-4b78-8488-317d90f4f538', NULL, '2025-09-25 07:33:21.842306+00', '2025-09-25 07:33:21.842306+00', 'active', 'development');

-- ===================================================================
-- TEAM MEMBERS
-- ===================================================================
INSERT INTO team_members (id, team_id, user_id, role, joined_at, created_at, updated_at, status, workload_capacity, skills) VALUES
('8d2a5e4a-e894-4738-a1f8-5e961b625d02', '07ea9f17-799d-4d5d-8253-628430df4e91', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', 'lead', '2024-01-15', '2025-09-21 06:05:38.300719+00', '2025-09-21 06:05:38.300719+00', 'active', 100, '["Avionics", "System Integration", "Leadership"]'),
('ddff7a47-4f72-4a64-ad84-e7007fbab785', '07ea9f17-799d-4d5d-8253-628430df4e91', 'f2b38efc-d128-4916-a8f9-0ed785a8c982', 'member', '2024-01-15', '2025-09-21 06:05:38.300719+00', '2025-09-21 06:05:38.300719+00', 'active', 80, '["Testing", "Quality Assurance"]'),
('8d3e4c23-8990-4e80-b3fb-c34ca8b8db36', '07ea9f17-799d-4d5d-8253-628430df4e91', 'c5d2167d-6bfd-4a36-af6b-461603a5702e', 'member', '2024-01-20', '2025-09-21 06:05:38.300719+00', '2025-09-21 06:05:38.300719+00', 'active', 90, '["Systems Engineering", "Safety Protocols"]'),
('c876b4dd-c9d3-4c28-a4e9-2af120639144', '07ea9f17-799d-4d5d-8253-628430df4e91', '5f937657-9244-46b0-9339-2889899cf548', 'member', '2024-01-22', '2025-09-21 06:05:38.300719+00', '2025-09-21 06:05:38.300719+00', 'active', 85, '["Software Development", "Embedded Systems"]'),
('3e75647c-23bf-444a-9105-0608e01f73f3', '07ea9f17-799d-4d5d-8253-628430df4e91', 'f0c1a9e4-8b2d-4e6f-9a3c-1d7e5f8b9c2a', 'member', '2024-01-25', '2025-09-21 06:05:38.300719+00', '2025-09-21 06:05:38.300719+00', 'active', 75, '["Senior Engineering", "Project Coordination"]'),
('acad599c-0eae-4a98-9050-45d8616f85b4', 'e16ee4af-6ddd-4d89-9a06-3705dbc16cb7', '2bd737ef-1518-4965-980f-40aa4aaec5d1', 'member', '2025-09-23', '2025-09-23 05:19:12.805866+00', '2025-09-23 05:19:12.805866+00', 'active', 100, NULL),
('d03eeb1e-5fec-48d4-98f8-b3ac491d1e6c', 'e16ee4af-6ddd-4d89-9a06-3705dbc16cb7', '4cb39d75-47c6-46a9-9a15-4db8e1bca73c', 'member', '2025-09-23', '2025-09-23 05:19:12.805866+00', '2025-09-23 05:19:12.805866+00', 'active', 100, NULL),
('f5b34bda-7d29-45ee-aeb1-de9fc375e054', 'e16ee4af-6ddd-4d89-9a06-3705dbc16cb7', '98b27245-a57e-4def-9fd3-bb7373ffd67c', 'member', '2025-09-23', '2025-09-23 05:19:12.805866+00', '2025-09-23 05:19:12.805866+00', 'active', 100, NULL),
('83dddd0d-2166-4eff-a670-3bf651eee8da', 'e16ee4af-6ddd-4d89-9a06-3705dbc16cb7', '9e8ba70d-d542-4004-83d1-fcd235b58458', 'member', '2025-09-23', '2025-09-23 05:19:12.805866+00', '2025-09-23 05:19:12.805866+00', 'active', 100, NULL),
('669fbc1b-7f96-482f-8287-fac84b71f313', 'e16ee4af-6ddd-4d89-9a06-3705dbc16cb7', 'b1c2d3e4-f5g6-7h8i-9j0k-l1m2n3o4p5q6', 'member', '2025-09-23', '2025-09-23 05:19:12.805866+00', '2025-09-23 05:19:12.805866+00', 'active', 100, NULL),
('2757195a-3b23-472d-8d4b-6aafd6c2b822', 'e16ee4af-6ddd-4d89-9a06-3705dbc16cb7', 'c2d3e4f5-g6h7-8i9j-0k1l-m2n3o4p5q6r7', 'member', '2025-09-23', '2025-09-23 05:19:12.805866+00', '2025-09-23 05:19:12.805866+00', 'active', 100, NULL),
('992fca45-7107-4acf-af86-6efcc0679c5a', 'e16ee4af-6ddd-4d89-9a06-3705dbc16cb7', 'd3e4f5g6-h7i8-9j0k-1l2m-n3o4p5q6r7s8', 'member', '2025-09-23', '2025-09-23 05:19:12.805866+00', '2025-09-23 05:19:12.805866+00', 'active', 100, NULL),
('5f52a6ef-ee23-4e56-af5f-451f99caf5c3', 'ce1a2d8c-6e09-4ab1-8df2-3b4b8e5f2c77', '3fedd1a9-9e84-4b7e-a484-9bd625bafb42', 'lead', '2025-09-25', '2025-09-25 07:22:36.909002+00', '2025-09-25 07:22:36.909002+00', 'active', 100, NULL),
('abb8c1cf-ed94-409d-a9fa-04d0e55e2ec8', '3a25d1bb-f3e1-4c8a-bd56-4e6a8c5f1e88', '6dc39f1e-2af3-4b78-8488-317d90f4f538', 'lead', '2025-09-25', '2025-09-25 07:33:21.959085+00', '2025-09-25 07:33:21.959085+00', 'active', 100, NULL),
('5d11d694-7cbe-4742-97a1-d663e96eb408', '3a25d1bb-f3e1-4c8a-bd56-4e6a8c5f1e88', '43182aed-21a6-4a22-b09e-66bb0df85855', 'member', '2025-09-25', '2025-09-25 07:33:21.959085+00', '2025-09-25 07:33:21.959085+00', 'active', 100, NULL),
('0c9012cf-a0db-41c3-b38b-7e43ddb61a77', '3a25d1bb-f3e1-4c8a-bd56-4e6a8c5f1e88', '06759708-65e1-423a-b9b2-586c4c93bfbd', 'member', '2025-09-25', '2025-09-25 07:33:21.959085+00', '2025-09-25 07:33:21.959085+00', 'active', 100, NULL),
('d2f6e050-c1dd-46b5-87e5-31b81a9d4504', 'ce1a2d8c-6e09-4ab1-8df2-3b4b8e5f2c77', '43182aed-21a6-4a22-b09e-66bb0df85855', 'member', '2025-09-25', '2025-09-25 10:17:46.324491+00', '2025-09-25 10:17:46.324491+00', 'active', 100, NULL),
('5fe4c5a3-db23-4c76-a514-35c920e5a3fe', 'ce1a2d8c-6e09-4ab1-8df2-3b4b8e5f2c77', '06759708-65e1-423a-b9b2-586c4c93bfbd', 'member', '2025-09-25', '2025-09-25 10:17:46.324491+00', '2025-09-25 10:17:46.324491+00', 'active', 100, NULL),
('781b2dc4-a7b3-4409-85c7-b5f8854b623c', 'ce1a2d8c-6e09-4ab1-8df2-3b4b8e5f2c77', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', 'member', '2025-09-25', '2025-09-25 10:17:46.324491+00', '2025-09-25 10:17:46.324491+00', 'active', 100, NULL);

-- ===================================================================
-- TASKS
-- ===================================================================
INSERT INTO tasks (id, title, description, project_id, assignee_id, status, priority, due_date, created_by, created_at, updated_at, estimated_hours, actual_hours, progress_percentage, task_type, parent_task_id, dependencies, labels, milestone_id, department_id) VALUES
('1b2c3d4e-5f6g-7h8i-9j0k-l1m2n3o4p5q6', 'Design Flight Control Interface', 'Design and prototype the new flight control interface for enhanced pilot experience', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', 'f2b38efc-d128-4916-a8f9-0ed785a8c982', 'completed', 'high', '2024-03-15', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', '2025-09-21 06:05:55.884838+00', '2025-09-21 06:05:55.884838+00', 120, 115, 100, 'design', NULL, NULL, '["UI/UX", "Flight Controls"]', 'ae6f7c8d-9e0f-1a2b-3c4d-5e6f7a8b9c0d', 'c21d35c1-d5ea-463c-9141-53d4e06abed1'),
('2c3d4e5f-6g7h-8i9j-0k1l-m2n3o4p5q6r7', 'Implement Safety Protocols', 'Develop and integrate advanced safety protocols for emergency situations', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', 'c5d2167d-6bfd-4a36-af6b-461603a5702e', 'in_progress', 'critical', '2024-04-30', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', '2025-09-21 06:05:55.884838+00', '2025-09-21 06:05:55.884838+00', 200, 120, 60, 'development', NULL, '["1b2c3d4e-5f6g-7h8i-9j0k-l1m2n3o4p5q6"]', '["Safety", "Emergency Systems"]', 'bf8g9d0e-1f2a-3b4c-5d6e-7f8g9a0b1c2d', 'c21d35c1-d5ea-463c-9141-53d4e06abed1');

-- ===================================================================
-- MILESTONES
-- ===================================================================
INSERT INTO milestones (id, title, description, project_id, target_date, status, created_by, created_at, updated_at, completion_percentage, dependencies, priority) VALUES
('ae6f7c8d-9e0f-1a2b-3c4d-5e6f7a8b9c0d', 'Interface Design Complete', 'Complete all interface design and prototyping work', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', '2024-03-31', 'completed', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', '2025-09-21 06:06:15.420591+00', '2025-09-21 06:06:15.420591+00', 100, NULL, 'high'),
('bf8g9d0e-1f2a-3b4c-5d6e-7f8g9a0b1c2d', 'Safety Systems Integration', 'Complete integration of all safety systems and protocols', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', '2024-05-15', 'in_progress', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', '2025-09-21 06:06:15.420591+00', '2025-09-21 06:06:15.420591+00', 60, '["ae6f7c8d-9e0f-1a2b-3c4d-5e6f7a8b9c0d"]', 'critical');

-- ===================================================================
-- STAKEHOLDERS
-- ===================================================================
INSERT INTO stakeholders (id, name, email, phone, role, organization, project_id, contact_preference, influence_level, engagement_level, created_by, created_at, updated_at, department_id, notes) VALUES
('2bd737ef-1518-4965-980f-40aa4aaec5d1', 'Dr. Sarah Mitchell', 'sarah.mitchell@aviation-authority.gov', '+33-1-45-67-89-01', 'Regulatory Lead', 'European Aviation Safety Agency', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', 'email', 'high', 'active', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', '2025-09-21 06:06:34.749522+00', '2025-09-21 06:06:34.749522+00', NULL, 'Key contact for certification requirements'),
('4cb39d75-47c6-46a9-9a15-4db8e1bca73c', 'Captain James Anderson', 'james.anderson@commercial-airlines.com', '+1-555-234-5678', 'End User Representative', 'Global Commercial Airlines', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', 'phone', 'medium', 'active', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', '2025-09-21 06:06:34.749522+00', '2025-09-21 06:06:34.749522+00', NULL, 'Experienced pilot providing operational feedback'),
('98b27245-a57e-4def-9fd3-bb7373ffd67c', 'Maria Rodriguez', 'maria.rodriguez@tech-solutions.com', '+34-91-123-4567', 'Technical Consultant', 'Avionics Tech Solutions', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', 'email', 'medium', 'moderate', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', '2025-09-21 06:06:34.749522+00', '2025-09-21 06:06:34.749522+00', NULL, 'External technical advisor for integration challenges'),
('9e8ba70d-d542-4004-83d1-fcd235b58458', 'Robert Chen', 'robert.chen@manufacturing.com', '+86-21-9876-5432', 'Manufacturing Lead', 'Precision Aerospace Manufacturing', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', 'email', 'high', 'active', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', '2025-09-21 06:06:34.749522+00', '2025-09-21 06:06:34.749522+00', NULL, 'Responsible for component manufacturing and quality'),
('b1c2d3e4-f5g6-7h8i-9j0k-l1m2n3o4p5q6', 'Dr. Elena Petrov', 'elena.petrov@research-institute.org', '+7-495-123-4567', 'Research Advisor', 'Aerospace Research Institute', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', 'email', 'low', 'moderate', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', '2025-09-21 06:06:34.749522+00', '2025-09-21 06:06:34.749522+00', NULL, 'Provides research insights and technology trends');

-- ===================================================================
-- TEAM CAPACITY ITERATIONS
-- ===================================================================
INSERT INTO team_capacity_iterations (id, name, project_id, team_id, start_date, end_date, weeks_count, status, created_by, created_at, updated_at, total_story_points, velocity_target, actual_velocity, capacity_utilization, notes) VALUES
('a6b278c0-0c15-4989-a44e-aa7846749324', 'Sprint 1 - Initial Development', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', '07ea9f17-799d-4d5d-8253-628430df4e91', '2025-09-23', '2025-09-25', 1, 'active', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', '2025-09-22 08:28:21.778993+00', '2025-09-22 08:28:21.778993+00', 50, 45, NULL, 95.00, 'Initial sprint with reduced team availability'),
('f49577d2-1357-4a71-8594-0012a6973db5', 'Iteration SS1', '6299037b-2bc3-4e30-9ed6-23b0efed7bda', 'e16ee4af-6ddd-4d89-9a06-3705dbc16cb7', '2025-09-23', '2025-10-14', 4, 'active', '6dc39f1e-2af3-4b78-8488-317d90f4f538', '2025-09-23 05:42:18.481322+00', '2025-09-23 05:42:18.481322+00', 100, 80, NULL, 90.00, 'Test iteration for capacity planning'),
('f8329533-ccef-44ef-806b-7faa8cc74094', 'Iteration W1', '16f377a1-f4cb-49d2-9c87-3c78d84f8c91', '3a25d1bb-f3e1-4c8a-bd56-4e6a8c5f1e88', '2025-09-16', '2025-09-23', 2, 'completed', '6dc39f1e-2af3-4b78-8488-317d90f4f538', '2025-09-25 07:35:47.121892+00', '2025-09-25 07:35:47.121892+00', 30, 25, 28, 85.00, 'Short iteration for testing'),
('17f38acb-62a3-4174-a168-70b9908ef336', 'Iteration W2', '16f377a1-f4cb-49d2-9c87-3c78d84f8c91', '3a25d1bb-f3e1-4c8a-bd56-4e6a8c5f1e88', '2025-09-16', '2025-09-23', 2, 'completed', '6dc39f1e-2af3-4b78-8488-317d90f4f538', '2025-09-25 07:36:24.815893+00', '2025-09-25 07:36:24.815893+00', 35, 30, 32, 88.00, 'Follow-up iteration'),
('5ca3fbc4-1c20-45a7-b477-c574413bd2e0', 'T1 Sprint 1', '91c40ffd-2121-4e87-90dd-d3082387d0bb', 'ce1a2d8c-6e09-4ab1-8df2-3b4b8e5f2c77', '2025-09-08', '2025-09-15', 2, 'completed', '3fedd1a9-9e84-4b7e-a484-9bd625bafb42', '2025-09-25 09:47:17.262177+00', '2025-09-25 09:47:17.262177+00', 40, 35, 38, 92.00, 'First sprint for project T1'),
('c86fb2c0-59d1-42b5-974f-0f5ff6085fa3', 'T1 Sprint 2', '91c40ffd-2121-4e87-90dd-d3082387d0bb', 'ce1a2d8c-6e09-4ab1-8df2-3b4b8e5f2c77', '2025-09-22', '2025-09-26', 1, 'active', '3fedd1a9-9e84-4b7e-a484-9bd625bafb42', '2025-09-25 09:58:14.376348+00', '2025-09-25 09:58:14.376348+00', 25, 20, NULL, 85.00, 'Current active sprint'),
('aac014e2-7d87-48bd-8921-bd938b9ce76f', 'T1 Sprint 3', '91c40ffd-2121-4e87-90dd-d3082387d0bb', 'ce1a2d8c-6e09-4ab1-8df2-3b4b8e5f2c77', '2025-09-15', '2025-09-26', 2, 'active', '3fedd1a9-9e84-4b7e-a484-9bd625bafb42', '2025-09-25 10:17:13.241056+00', '2025-09-25 10:17:13.241056+00', 45, 40, NULL, 90.00, 'Extended sprint with full team'),
('b5a1a6e4-33c8-4001-bc36-15b7fb0ae1b9', 'T1 Sprint 4', '91c40ffd-2121-4e87-90dd-d3082387d0bb', 'ce1a2d8c-6e09-4ab1-8df2-3b4b8e5f2c77', '2025-09-22', '2025-10-03', 2, 'planning', '3fedd1a9-9e84-4b7e-a484-9bd625bafb42', '2025-09-25 10:18:21.067829+00', '2025-09-25 10:18:21.067829+00', 50, 45, NULL, 95.00, 'Upcoming sprint with full capacity');

-- ===================================================================
-- RETROSPECTIVES
-- ===================================================================
INSERT INTO retrospectives (id, iteration_id, framework, project_id, created_by, created_at, updated_at, department_id, status) VALUES
('c0577077-2c09-4ed4-9f18-607f560b8dfd', 'popo', 'kiss', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', '00000000-0000-0000-0000-000000000000', '2025-09-22 08:29:20.083982+00', '2025-09-22 08:29:20.083982+00', NULL, 'active'),
('dadf455b-0106-48cc-88ab-c8c727b5de77', 'ss', '4ls', '6299037b-2bc3-4e30-9ed6-23b0efed7bda', '00000000-0000-0000-0000-000000000000', '2025-09-23 05:19:15.759207+00', '2025-09-23 05:19:15.759207+00', NULL, 'active'),
('494fc453-9ccf-4604-bfe6-e4dbd528890a', 'ww', '4ls', '16f377a1-f4cb-49d2-9c87-3c78d84f8c91', '00000000-0000-0000-0000-000000000000', '2025-09-25 07:34:59.143048+00', '2025-09-25 07:34:59.143048+00', NULL, 'active'),
('a99bac73-17b0-463a-aef0-03dcfad003a7', 'tt', '4ls', '91c40ffd-2121-4e87-90dd-d3082387d0bb', '00000000-0000-0000-0000-000000000000', '2025-09-25 09:43:38.187245+00', '2025-09-25 09:43:38.187245+00', NULL, 'active'),
('30e977ae-34b2-41b7-aef9-5c061947a13c', 'ty', 'sailboat', '91c40ffd-2121-4e87-90dd-d3082387d0bb', '00000000-0000-0000-0000-000000000000', '2025-09-25 10:09:26.845178+00', '2025-09-25 10:09:26.845178+00', NULL, 'active');

-- ===================================================================
-- RETROSPECTIVE COLUMNS
-- ===================================================================
INSERT INTO retrospective_columns (id, retrospective_id, title, subtitle, column_order, created_at, updated_at) VALUES
('b87e2ed0-5984-4f9a-93cb-44edd67fba5d', 'c0577077-2c09-4ed4-9f18-607f560b8dfd', 'Keep', 'What should we continue doing?', 0, '2025-09-22 08:29:20.159221+00', '2025-09-22 08:29:20.159221+00'),
('2e25aa63-310b-4df2-ba5a-7304df9fea4e', 'c0577077-2c09-4ed4-9f18-607f560b8dfd', 'Improve', 'What could be improved?', 1, '2025-09-22 08:29:20.159221+00', '2025-09-22 08:29:20.159221+00'),
('63b2fdcf-370f-4bea-ad1a-255651f97043', 'c0577077-2c09-4ed4-9f18-607f560b8dfd', 'Start', 'What should we try next?', 2, '2025-09-22 08:29:20.159221+00', '2025-09-22 08:29:20.159221+00'),
('97fb7b5c-f678-4ce8-98ec-1f41a0e37717', 'c0577077-2c09-4ed4-9f18-607f560b8dfd', 'Stop', 'What should we avoid?', 3, '2025-09-22 08:29:20.159221+00', '2025-09-22 08:29:20.159221+00');

-- ===================================================================
-- RETROSPECTIVE CARDS
-- ===================================================================
INSERT INTO retrospective_cards (id, column_id, text, votes, card_order, created_by, created_at, updated_at) VALUES
('82914f9f-3559-48b1-b2b8-2eb76d283b32', 'b87e2ed0-5984-4f9a-93cb-44edd67fba5d', 'yu', 0, 0, '00000000-0000-0000-0000-000000000000', '2025-09-23 05:01:27.357721+00', '2025-09-23 05:01:27.357721+00'),
('d5e4aa7e-f352-4cfe-ad56-ed0208d1655b', 'f9b2a6e7-c33f-47b6-9aaa-b1ee3194624a', 'retro ss', 0, 0, '00000000-0000-0000-0000-000000000000', '2025-09-23 05:19:24.277281+00', '2025-09-23 05:19:24.277281+00'),
('ec3d6c99-206f-469a-94d2-c081efd33b4d', '52760a42-1fd5-48d8-871f-33ad230e8c95', 'www', 0, 0, '00000000-0000-0000-0000-000000000000', '2025-09-25 07:35:03.911136+00', '2025-09-25 07:35:03.911136+00'),
('c1f7baba-1741-4f76-9c9a-95fa37193574', 'a88821e5-32e1-4c72-91a9-cb4c165d621e', 'edfd', 0, 0, '00000000-0000-0000-0000-000000000000', '2025-09-25 07:35:07.760713+00', '2025-09-25 07:35:07.760713+00');

-- ===================================================================
-- PROJECT BUDGETS
-- ===================================================================
INSERT INTO project_budgets (id, project_id, currency, total_budget_allocated, total_budget_received, start_date, end_date, created_by, department_id, created_at, updated_at) VALUES
('d91bfa73-6311-419e-8aa7-2008958c845c', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', 'EUR', 15000000.00, 12000000.00, '2024-01-15', '2025-06-30', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', 'c21d35c1-d5ea-463c-9141-53d4e06abed1', '2025-09-21 06:05:43.718395+00', '2025-09-21 06:05:43.718395+00'),
('8cbdefd1-2fa9-4fc9-b0ea-27bb88f2431a', 'd2a6c265-e546-4cbf-a3c1-d41641eae9ee', 'EUR', 8500000.00, 7000000.00, '2024-02-01', '2025-03-15', '9fa7e715-a5c7-413d-8ded-d90bc377ed78', '5025cd18-dad2-4d19-87ae-e3d06463338d', '2025-09-21 06:05:43.718395+00', '2025-09-21 06:05:43.718395+00'),
('27975c77-aaa1-4862-8243-32306c35fca7', 'fa7d1d5e-9bda-4647-8e67-6d6be57fd558', 'EUR', 5200000.00, 4000000.00, '2024-04-01', '2025-08-30', '2315f0d1-d6ab-4adc-8139-df02baaf2a51', '7e406794-ff1e-4ba1-8d76-28fa49df582c', '2025-09-21 06:05:43.718395+00', '2025-09-21 06:05:43.718395+00'),
('315d08a2-6adf-4070-b233-9e350db12a0e', '25ba5197-10fc-4ad6-9c50-453a171c9e58', 'EUR', 25000000.00, 20000000.00, '2024-01-01', '2025-12-31', 'fc1f66ac-e329-4e53-9dc3-acd8246d085b', '74b8a101-fd14-431c-b2d3-6a42354a850c', '2025-09-21 06:05:43.718395+00', '2025-09-21 06:05:43.718395+00'),
('5e3cdb00-971e-4bb5-89fe-03df4d8afe52', 'df4a2bef-087b-49ad-9513-59d5714d1f34', 'EUR', 12000000.00, 9000000.00, '2024-06-01', '2026-05-15', '2e11a1d3-59bd-459b-9b40-3894af73d981', '74b8a101-fd14-431c-b2d3-6a42354a850c', '2025-09-21 06:05:43.718395+00', '2025-09-21 06:05:43.718395+00'),
('226bf909-9d9c-4b8d-8996-a7097b1e7d9b', 'c6e97940-2466-419e-8bcd-3bad66159288', 'EUR', 18000000.00, 15000000.00, '2024-03-01', '2025-09-30', '568c7ca9-fcad-4d24-9754-bc9bb994c462', '7a1ac6ec-05da-4eae-a466-f40c89a124b9', '2025-09-21 06:05:43.718395+00', '2025-09-21 06:05:43.718395+00');

-- ===================================================================
-- BUDGET CATEGORIES
-- ===================================================================
INSERT INTO budget_categories (id, project_budget_id, budget_type_code, name, budget_allocated, budget_received, amount_spent, comments, created_by, created_at, updated_at) VALUES
('fa8f48fe-d455-423a-9bca-84c26c8dd9eb', '8cbdefd1-2fa9-4fc9-b0ea-27bb88f2431a', 'CAPEX', 'A380 Predictive Maintenance System - Equipment & Assets', 4250000.00, 3500000.00, 1321590.10, 'Initial budget allocation for Capital Expenditure activities', '9fa7e715-a5c7-413d-8ded-d90bc377ed78', '2025-09-21 06:05:49.69152+00', '2025-09-21 06:05:49.69152+00'),
('2636366b-0b1d-4dce-9604-5cfa4d058550', '8cbdefd1-2fa9-4fc9-b0ea-27bb88f2431a', 'LABOR', 'A380 Predictive Maintenance System - Personnel Costs', 1700000.00, 1400000.00, 1043146.99, 'Initial budget allocation for Labor Costs activities', '9fa7e715-a5c7-413d-8ded-d90bc377ed78', '2025-09-21 06:05:49.69152+00', '2025-09-21 06:05:49.69152+00'),
('773ef6dd-f880-4f4f-8ff0-217cdee14024', '27975c77-aaa1-4862-8243-32306c35fca7', 'CAPEX', 'H160 Enhanced Safety Systems - Equipment & Assets', 2600000.00, 2000000.00, 132052.07, 'Initial budget allocation for Capital Expenditure activities', '2315f0d1-d6ab-4adc-8139-df02baaf2a51', '2025-09-21 06:05:49.69152+00', '2025-09-21 06:05:49.69152+00'),
('52d1700f-5e7b-45e2-b0a4-97db38851986', '315d08a2-6adf-4070-b233-9e350db12a0e', 'CAPEX', 'Military SATCOM Network Modernization - Equipment & Assets', 12500000.00, 10000000.00, 5984547.95, 'Initial budget allocation for Capital Expenditure activities', 'fc1f66ac-e329-4e53-9dc3-acd8246d085b', '2025-09-21 06:05:49.69152+00', '2025-09-21 06:05:49.69152+00');

-- ===================================================================
-- BUDGET SPENDING
-- ===================================================================
INSERT INTO budget_spending (id, budget_category_id, date, vendor, description, invoice_id, amount, payment_method, approved_by, status, created_by, created_at, updated_at) VALUES
('ec0f2825-6232-4fc8-a7f1-197c0a373b54', 'ab91a168-324f-4760-a42b-3c91695bc1fa', '2025-08-28', 'Siemens AG', 'Equipment purchase and installation', 'INV-946978', 27083.39, 'purchase_order', '50c0c920-6f52-4090-9eff-f9c160f0f99e', 'paid', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', '2025-09-21 06:06:04.673018+00', '2025-09-21 06:06:04.673018+00'),
('a828831c-e1e9-4855-9e3a-2249b112aa02', '3eb4e7b0-ea19-4a5a-be21-48793856798f', '2025-10-04', 'Safran Electronics', 'Operational expenses for project activities', 'INV-925138', 37555.73, 'purchase_order', '50c0c920-6f52-4090-9eff-f9c160f0f99e', 'pending', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', '2025-09-21 06:06:04.673018+00', '2025-09-21 06:06:04.673018+00'),
('5346595b-2cbc-4959-a448-37ef1b01769d', 'fa8f48fe-d455-423a-9bca-84c26c8dd9eb', '2025-08-28', 'Collins Aerospace', 'Equipment purchase and installation', 'INV-229564', 23300.25, 'credit_card', '50c0c920-6f52-4090-9eff-f9c160f0f99e', 'paid', '9fa7e715-a5c7-413d-8ded-d90bc377ed78', '2025-09-21 06:06:04.673018+00', '2025-09-21 06:06:04.673018+00');

-- ===================================================================
-- RISK REGISTER
-- ===================================================================
INSERT INTO risk_register (id, project_id, created_by, department_id, risk_code, title, description, category, cause, consequence, likelihood, impact, risk_score, owner, response_strategy, mitigation_plan, contingency_plan, status, identified_date, last_updated, next_review_date, residual_likelihood, residual_impact, residual_risk_score, notes, created_at, updated_at) VALUES
('b9626c74-a79b-4558-bb56-2e5576268462', '25ba5197-10fc-4ad6-9c50-453a171c9e58', 'fc1f66ac-e329-4e53-9dc3-acd8246d085b', '74b8a101-fd14-431c-b2d3-6a42354a850c', 'RISK-001', 'Resource Availability Risk - Military SATCOM Netw', 'Key technical resources may not be available', 'Resource', 'Limited skilled personnel', 'Project delays and quality issues', 4, 3, 12, 'Pierre Martin', 'Mitigate', '{"Cross-train team members and identify backup resources"}', NULL, 'open', '2024-01-11', NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-21 06:08:52.060727+00', '2025-09-21 06:08:52.060727+00'),
('645d780d-34d9-44b9-af98-43473cc75dca', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', 'c21d35c1-d5ea-463c-9141-53d4e06abed1', 'RISK-002', 'Regulatory Approval Delays - A350 XWB Avionics Sy', 'Certification delays from regulatory bodies', 'Regulatory', 'Complex certification requirements', 'Extended project timeline', 2, 5, 10, 'Anna Kowalski', 'Accept', '{"Early engagement with certification authorities"}', NULL, 'open', '2024-01-25', NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-21 06:08:52.060727+00', '2025-09-21 06:08:52.060727+00');

-- ===================================================================
-- PROJECT DISCUSSIONS
-- ===================================================================
INSERT INTO project_discussions (id, project_id, meeting_title, meeting_date, summary_notes, attendees, created_by, created_at, updated_at) VALUES
('56f58623-7e2a-4726-9fd0-70acf64d305c', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', 'Sprint Planning - A350 XWB Avionics System ', '2025-09-14', 'Sprint planning meeting to define scope and priorities for upcoming development cycle. Discussed technical challenges and resource allocation.', '["Product Owner", "Tech Lead", "Scrum Master"]', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', '2025-09-21 06:09:22.694619+00', '2025-09-21 06:09:22.694619+00'),
('69166aa2-49af-4af4-a09d-161e320f530a', 'd2a6c265-e546-4cbf-a3c1-d41641eae9ee', 'Sprint Planning - A380 Predictive Maintenan', '2025-09-14', 'Sprint planning meeting to define scope and priorities for upcoming development cycle. Discussed technical challenges and resource allocation.', '["Product Owner", "Tech Lead", "Scrum Master"]', '9fa7e715-a5c7-413d-8ded-d90bc377ed78', '2025-09-21 06:09:22.694619+00', '2025-09-21 06:09:22.694619+00');

-- ===================================================================
-- JIRA INTEGRATIONS
-- ===================================================================
INSERT INTO jira_integrations (id, project_id, jira_base_url, jira_email, jira_api_token, jira_project_key, jira_project_id, enabled, sync_enabled, created_at, updated_at, auto_sync, field_mapping, last_sync, created_by) VALUES
('83aaf396-591d-4a26-925d-da3b604412dd', '16f377a1-f4cb-49d2-9c87-3c78d84f8c91', 'https://ms86100.atlassian.net/', 'ms86100@gmail.com', 'ATATT3xFfGF0N0bcwHBYCOMIKN1qaPu6ah3JRbNiyA8EkBCdsOv9jov0QW-xJnfS1CJ9h7NIqviYd7PuGc1dMYKiqQmUrE4CZq5MFioTgKVDj7QhlSKTNZ7SwS2Pg4WZ6FvNr6TaXpaU8mmzRHKt0jf1ZcH18fSIkqIsZvEWUa5xNeMNHuq-D08=EE17E154', 'SAG', NULL, true, true, '2025-09-25 07:52:34.145642+00', '2025-09-25 07:52:34.145642+00', false, '{"statusMapping":{"todo":"To Do","in_progress":"In Progress","completed":"Done","blocked":"Blocked","on_hold":"On Hold"},"priorityMapping":{"low":"Low","medium":"Medium","high":"High","urgent":"Highest"},"issueType":"Task"}', NULL, '3fedd1a9-9e84-4b7e-a484-9bd625bafb42'),
('04c9af23-4df7-4b2b-95bd-d86b20ead653', '91c40ffd-2121-4e87-90dd-d3082387d0bb', 'https://ms86100.atlassian.net/', 'ms86100@gmail.com', 'ATATT3xFfGF0N0bcwHBYCOMIKN1qaPu6ah3JRbNiyA8EkBCdsOv9jov0QW-xJnfS1CJ9h7NIqviYd7PuGc1dMYKiqQmUrE4CZq5MFioTgKVDj7QhlSKTNZ7SwS2Pg4WZ6FvNr6TaXpaU8mmzRHKt0jf1ZcH18fSIkqIsZvEWUa5xNeMNHuq-D08=EE17E154', 'SAG', NULL, true, true, '2025-09-25 07:49:39.245775+00', '2025-09-25 08:46:17.74+00', false, '{"statusMapping":{"todo":"To Do","in_progress":"In Progress","completed":"Done","blocked":"Blocked","on_hold":"On Hold"},"priorityMapping":{"low":"Low","medium":"Medium","high":"High","urgent":"Highest"},"issueType":"Task"}', '2025-09-25 08:46:17.74+00', '3fedd1a9-9e84-4b7e-a484-9bd625bafb42');

-- ===================================================================
-- WEEKLY AVAILABILITY
-- ===================================================================
INSERT INTO weekly_availability (id, iteration_id, iteration_week_id, team_member_id, availability_percent, leaves, calculated_days_present, calculated_days_total, effective_capacity, notes, created_at, updated_at) VALUES
('52f2c9a3-099e-4bba-8a6b-bce6c622b080', 'a6b278c0-0c15-4989-a44e-aa7846749324', '51d80c8e-7411-4d29-90a7-3210ee434349', '8d2a5e4a-e894-4738-a1f8-5e961b625d02', 33, 0, 2, 5, 5.00, NULL, '2025-09-22 08:28:39.341233+00', '2025-09-22 08:28:39.341233+00'),
('e6953820-0cb4-476d-8bd2-e0a0dd5f039a', 'a6b278c0-0c15-4989-a44e-aa7846749324', '51d80c8e-7411-4d29-90a7-3210ee434349', 'ddff7a47-4f72-4a64-ad84-e7007fbab785', 100, 0, 5, 5, 5.00, NULL, '2025-09-22 08:28:39.423753+00', '2025-09-22 08:28:39.423753+00'),
('63d83898-6fc5-42ca-85da-0139ce79db4a', 'a6b278c0-0c15-4989-a44e-aa7846749324', '51d80c8e-7411-4d29-90a7-3210ee434349', '8d3e4c23-8990-4e80-b3fb-c34ca8b8db36', 100, 0, 5, 5, 5.00, NULL, '2025-09-22 08:28:39.492874+00', '2025-09-22 08:28:39.492874+00');

-- ===================================================================
-- TASK BACKLOG
-- ===================================================================
INSERT INTO task_backlog (id, title, description, project_id, created_by, created_at, updated_at, priority, status, owner_id, target_date, source_type, source_id, department_id, jira_synced, jira_issue_key, jira_issue_id, jira_sync_enabled, jira_last_sync) VALUES
('9406e4de-6343-4bc5-ac2b-6098b400e5bc', 'Performance Monitoring System - A350 XWB Avionics System ', 'Real-time performance monitoring and alerting system', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', '2025-09-21 06:08:28.240056+00', '2025-09-21 06:08:28.240056+00', 'medium', 'backlog', 'f2b38efc-d128-4916-a8f9-0ed785a8c982', '2025-05-01', 'manual', NULL, 'c21d35c1-d5ea-463c-9141-53d4e06abed1', false, NULL, NULL, false, NULL),
('53137c7c-360f-4454-8d17-d5ace9d357d0', 'Security Audit Implementation - A350 XWB Avionics System ', 'Complete security audit and vulnerability assessment', 'c5a12a04-b019-48d2-98dd-5e0c7abe46d2', '30a8c6dc-f0a5-4550-98a7-248c5ba6132a', '2025-09-21 06:08:28.240056+00', '2025-09-21 06:08:28.240056+00', 'critical', 'backlog', 'c5d2167d-6bfd-4a36-af6b-461603a5702e', '2025-05-01', 'manual', NULL, 'c21d35c1-d5ea-463c-9141-53d4e06abed1', false, NULL, NULL, false, NULL),
('b62d2cbf-7c82-49d8-8c3f-3039b50c831b', 'Certification Compliance Review', NULL, '91c40ffd-2121-4e87-90dd-d3082387d0bb', '3fedd1a9-9e84-4b7e-a484-9bd625bafb42', '2025-09-25 08:08:37.042578+00', '2025-09-25 08:08:37.042578+00', 'medium', 'todo', NULL, NULL, 'jira', NULL, NULL, true, 'SAG-10', '10063', true, '2025-09-25 08:08:37.006+00');

-- ===================================================================
-- This completes the database backup.
-- To restore this data:
-- 1. Set up your local PostgreSQL database
-- 2. Run schema migrations: npm run db:push
-- 3. Execute this SQL file to populate with data
-- 4. Verify data integrity and relationships
-- ===================================================================