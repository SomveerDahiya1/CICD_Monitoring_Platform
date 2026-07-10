CREATE VIEW reports.vw_project_summary AS
SELECT
    p.project_id,
    p.project_name,
    p.version,
    p.visibility,
    o.organization_name,
    u.first_name || ' ' || u.last_name AS project_owner
FROM app.projects p
JOIN app.organizations o
ON p.organization_id = o.organization_id
JOIN app.users u
ON p.owner_id = u.user_id;

CREATE VIEW reports.vw_repository_details AS
SELECT
    r.repository_id,
    r.repository_name,
    r.provider,
    r.default_branch,
    p.project_name
FROM app.repositories r
JOIN app.projects p
ON r.project_id = p.project_id;

CREATE VIEW reports.vw_pipeline_summary AS
SELECT
    pipeline_id,
    pipeline_name,
    pipeline_status,
    created_at
FROM app.pipelines;

CREATE VIEW reports.vw_build_summary AS
SELECT
    b.build_id,
    b.build_number,
    b.build_status,
    b.build_version,
    p.pipeline_name,
    b.started_at,
    b.completed_at
FROM app.builds b
JOIN app.pipelines p
ON b.pipeline_id = p.pipeline_id;

CREATE VIEW reports.vw_deployment_summary AS
SELECT
    d.deployment_id,
    d.deployment_status,
    d.deployment_version,
    e.environment_name,
    t.target_name,
    d.started_at,
    d.completed_at
FROM app.deployments d
JOIN app.deployment_targets t
ON d.target_id = t.target_id
JOIN app.environments e
ON t.environment_id = e.environment_id;

CREATE VIEW reports.vw_notification_summary AS
SELECT
    n.notification_id,
    n.title,
    n.notification_type,
    n.is_read,
    u.username
FROM app.notifications n
JOIN app.users u
ON n.user_id = u.user_id;

CREATE VIEW reports.vw_failed_builds AS
SELECT
    build_id,
    build_number,
    build_status,
    started_at,
    completed_at
FROM app.builds
WHERE build_status = 'FAILED';

CREATE VIEW reports.vw_active_projects AS
SELECT
    project_id,
    project_name,
    version
FROM app.projects
WHERE is_active = TRUE;

CREATE VIEW reports.vw_execution_logs AS
SELECT
    execution_log_id,
    build_id,
    job_id,
    log_level,
    logged_at
FROM logs.execution_logs;

CREATE VIEW reports.vw_audit_history AS
SELECT
    audit_id,
    table_name,
    operation,
    performed_by,
    performed_at
FROM audit.audit_logs;