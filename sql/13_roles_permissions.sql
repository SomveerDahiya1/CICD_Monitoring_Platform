CREATE ROLE admin_role;

CREATE ROLE developer_role;

CREATE ROLE devops_role;

CREATE ROLE qa_role;

CREATE ROLE readonly_role;

GRANT CONNECT
ON DATABASE devflow_cicd_db
TO admin_role,
developer_role,
devops_role,
qa_role,
readonly_role;

GRANT USAGE
ON SCHEMA app
TO admin_role,
developer_role,
devops_role,
qa_role,
readonly_role;

GRANT USAGE
ON SCHEMA logs
TO admin_role,
devops_role,
readonly_role;

GRANT USAGE
ON SCHEMA audit
TO admin_role,
readonly_role;

GRANT USAGE
ON SCHEMA reports
TO admin_role,
developer_role,
devops_role,
qa_role,
readonly_role;

GRANT ALL PRIVILEGES
ON ALL TABLES IN SCHEMA app
TO admin_role;

GRANT ALL PRIVILEGES
ON ALL TABLES IN SCHEMA logs
TO admin_role;

GRANT ALL PRIVILEGES
ON ALL TABLES IN SCHEMA audit
TO admin_role;

GRANT ALL PRIVILEGES
ON ALL TABLES IN SCHEMA reports
TO admin_role;

GRANT
SELECT,
INSERT,
UPDATE
ON ALL TABLES IN SCHEMA app
TO developer_role;

GRANT
SELECT
ON ALL TABLES IN SCHEMA reports
TO developer_role;

GRANT
SELECT,
INSERT,
UPDATE
ON app.builds,
app.deployments,
app.pipeline_variables,
app.secrets_metadata
TO devops_role;

GRANT
SELECT,
INSERT
ON logs.execution_logs,
logs.system_logs
TO devops_role;

GRANT
SELECT
ON ALL TABLES IN SCHEMA reports
TO devops_role;

GRANT
SELECT
ON app.projects,
app.repositories,
app.pipelines,
app.builds,
app.deployments
TO qa_role;

GRANT
SELECT
ON ALL TABLES IN SCHEMA reports
TO qa_role;

GRANT
SELECT
ON ALL TABLES IN SCHEMA app
TO readonly_role;

GRANT
SELECT
ON ALL TABLES IN SCHEMA logs
TO readonly_role;

GRANT
SELECT
ON ALL TABLES IN SCHEMA audit
TO readonly_role;

GRANT
SELECT
ON ALL TABLES IN SCHEMA reports
TO readonly_role;

GRANT EXECUTE
ON ALL FUNCTIONS IN SCHEMA app
TO developer_role,
devops_role;

GRANT EXECUTE
ON ALL FUNCTIONS IN SCHEMA reports
TO readonly_role;

GRANT EXECUTE
ON ALL PROCEDURES IN SCHEMA app
TO admin_role,
devops_role;

ALTER DEFAULT PRIVILEGES
IN SCHEMA app
GRANT SELECT,INSERT,UPDATE
ON TABLES
TO developer_role;

ALTER DEFAULT PRIVILEGES
IN SCHEMA reports
GRANT SELECT
ON TABLES
TO readonly_role;

REVOKE DELETE
ON ALL TABLES IN SCHEMA app
FROM developer_role;

REVOKE ALL
ON SCHEMA audit
FROM PUBLIC;

REVOKE ALL
ON SCHEMA logs
FROM PUBLIC;

REVOKE ALL
ON SCHEMA reports
FROM PUBLIC;

REVOKE ALL
ON SCHEMA app
FROM PUBLIC;