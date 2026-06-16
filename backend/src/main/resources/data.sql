-- =============================================================
-- Seed Data — Timesheet Sandbox
-- Loaded automatically by Spring Boot on startup (H2 in-memory)
-- =============================================================

-- Seed users
INSERT INTO users (id, email, name) VALUES (1, 'alice@example.com', 'Alice Trainer');
INSERT INTO users (id, email, name) VALUES (2, 'bob@example.com',   'Bob Developer');
INSERT INTO users (id, email, name) VALUES (3, 'carol@example.com', 'Carol Designer');

-- Seed a few timesheet entries so the DB isn't empty on first run
INSERT INTO timesheet_entries (id, user_id, work_date, hours_worked, project_code, status)
  VALUES (1, 1, CURRENT_DATE - 2, 7.5, 'PROJ-001', 'SUBMITTED');

INSERT INTO timesheet_entries (id, user_id, work_date, hours_worked, project_code, status)
  VALUES (2, 2, CURRENT_DATE - 1, 4.0, 'PROJ-002', 'DRAFT');

INSERT INTO timesheet_entries (id, user_id, work_date, hours_worked, project_code, status)
  VALUES (3, 3, CURRENT_DATE,     8.0, 'PROJ-001', 'DRAFT');
