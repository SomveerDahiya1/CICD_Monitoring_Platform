CREATE MATERIALIZED VIEW reports.mv_build_statistics AS
SELECT
    build_status,
    COUNT(*) AS total_builds,
    AVG(EXTRACT(EPOCH FROM build_duration)) AS avg_build_time_seconds
FROM app.builds
GROUP BY build_status;

CREATE MATERIALIZED VIEW reports.mv_deployment_statistics AS
SELECT
    deployment_status,
    COUNT(*) AS total_deployments
FROM app.deployments
GROUP BY deployment_status;

CREATE MATERIALIZED VIEW reports.mv_project_metrics AS
SELECT
    p.project_id,
    p.project_name,
    COUNT(DISTINCT r.repository_id) AS total_repositories,
    COUNT(DISTINCT pl.pipeline_id) AS total_pipelines
FROM app.projects p
LEFT JOIN app.repositories r
ON p.project_id = r.project_id
LEFT JOIN app.pipelines pl
ON p.project_id = pl.project_id
GROUP BY p.project_id, p.project_name;

CREATE MATERIALIZED VIEW reports.mv_pipeline_statistics AS
SELECT
    pipeline_status,
    COUNT(*) AS total_pipelines
FROM app.pipelines
GROUP BY pipeline_status;

CREATE MATERIALIZED VIEW reports.mv_environment_deployments AS
SELECT
    e.environment_name,
    COUNT(d.deployment_id) AS total_deployments
FROM app.environments e
LEFT JOIN app.deployment_targets t
ON e.environment_id = t.environment_id
LEFT JOIN app.deployments d
ON t.target_id = d.target_id
GROUP BY e.environment_name;

CREATE MATERIALIZED VIEW reports.mv_notification_summary AS
SELECT
    notification_type,
    COUNT(*) AS total_notifications,
    COUNT(*) FILTER (WHERE is_read = FALSE) AS unread_notifications
FROM app.notifications
GROUP BY notification_type;

CREATE MATERIALIZED VIEW reports.mv_build_success_rate AS
SELECT
    ROUND(
        (
            COUNT(*) FILTER (WHERE build_status = 'SUCCESS')::NUMERIC
            / NULLIF(COUNT(*),0)
        ) * 100,
        2
    ) AS build_success_rate
FROM app.builds;

CREATE MATERIALIZED VIEW reports.mv_deployment_success_rate AS
SELECT
    ROUND(
        (
            COUNT(*) FILTER (WHERE deployment_status = 'SUCCESS')::NUMERIC
            / NULLIF(COUNT(*),0)
        ) * 100,
        2
    ) AS deployment_success_rate
FROM app.deployments;

CREATE MATERIALIZED VIEW reports.mv_devops_dashboard AS
SELECT
    (SELECT COUNT(*) FROM app.projects) AS total_projects,
    (SELECT COUNT(*) FROM app.repositories) AS total_repositories,
    (SELECT COUNT(*) FROM app.pipelines) AS total_pipelines,
    (SELECT COUNT(*) FROM app.builds) AS total_builds,
    (SELECT COUNT(*) FROM app.deployments) AS total_deployments,
    (SELECT COUNT(*) FROM app.users) AS total_users;

REFRESH MATERIALIZED VIEW reports.mv_build_statistics;
REFRESH MATERIALIZED VIEW reports.mv_deployment_statistics;
REFRESH MATERIALIZED VIEW reports.mv_project_metrics;
REFRESH MATERIALIZED VIEW reports.mv_pipeline_statistics;
REFRESH MATERIALIZED VIEW reports.mv_environment_deployments;
REFRESH MATERIALIZED VIEW reports.mv_notification_summary;
REFRESH MATERIALIZED VIEW reports.mv_build_success_rate;
REFRESH MATERIALIZED VIEW reports.mv_deployment_success_rate;
REFRESH MATERIALIZED VIEW reports.mv_devops_dashboard;