CREATE OR REPLACE FUNCTION app.get_build_duration(
    p_build_id UUID
)
RETURNS INTERVAL
LANGUAGE SQL
AS $$
SELECT build_duration
FROM app.builds
WHERE build_id = p_build_id;
$$;

CREATE OR REPLACE FUNCTION app.get_project_success_rate(
    p_project_id UUID
)
RETURNS NUMERIC
LANGUAGE SQL
AS $$
SELECT ROUND(
(
COUNT(*) FILTER (WHERE b.build_status='SUCCESS')::NUMERIC
/
NULLIF(COUNT(*),0)
)*100,2)
FROM app.builds b
JOIN app.pipelines p
ON b.pipeline_id=p.pipeline_id
WHERE p.project_id=p_project_id;
$$;

CREATE OR REPLACE FUNCTION app.get_failed_build_count(
    p_project_id UUID
)
RETURNS INTEGER
LANGUAGE SQL
AS $$
SELECT COUNT(*)
FROM app.builds b
JOIN app.pipelines p
ON b.pipeline_id=p.pipeline_id
WHERE p.project_id=p_project_id
AND b.build_status='FAILED';
$$;

CREATE OR REPLACE FUNCTION app.get_latest_deployment(
    p_project_id UUID
)
RETURNS TIMESTAMPTZ
LANGUAGE SQL
AS $$
SELECT MAX(d.completed_at)
FROM app.deployments d
JOIN app.builds b
ON d.build_id=b.build_id
JOIN app.pipelines p
ON b.pipeline_id=p.pipeline_id
WHERE p.project_id=p_project_id;
$$;

CREATE OR REPLACE FUNCTION app.get_total_deployments(
    p_project_id UUID
)
RETURNS INTEGER
LANGUAGE SQL
AS $$
SELECT COUNT(*)
FROM app.deployments d
JOIN app.builds b
ON d.build_id=b.build_id
JOIN app.pipelines p
ON b.pipeline_id=p.pipeline_id
WHERE p.project_id=p_project_id;
$$;

CREATE OR REPLACE FUNCTION app.get_active_pipeline_count()
RETURNS INTEGER
LANGUAGE SQL
AS $$
SELECT COUNT(*)
FROM app.pipelines
WHERE pipeline_status='RUNNING';
$$;

CREATE OR REPLACE FUNCTION app.get_notification_count(
    p_user_id UUID
)
RETURNS INTEGER
LANGUAGE SQL
AS $$
SELECT COUNT(*)
FROM app.notifications
WHERE user_id=p_user_id;
$$;

CREATE OR REPLACE FUNCTION app.get_unread_notification_count(
    p_user_id UUID
)
RETURNS INTEGER
LANGUAGE SQL
AS $$
SELECT COUNT(*)
FROM app.notifications
WHERE user_id=p_user_id
AND is_read=FALSE;
$$;

CREATE OR REPLACE FUNCTION app.get_environment_deployments(
    p_environment_id UUID
)
RETURNS INTEGER
LANGUAGE SQL
AS $$
SELECT COUNT(*)
FROM app.deployments d
JOIN app.deployment_targets t
ON d.target_id=t.target_id
WHERE t.environment_id=p_environment_id;
$$;

CREATE OR REPLACE FUNCTION reports.refresh_all_materialized_views()
RETURNS VOID
LANGUAGE plpgsql
AS $$
BEGIN
    REFRESH MATERIALIZED VIEW reports.mv_build_statistics;
    REFRESH MATERIALIZED VIEW reports.mv_deployment_statistics;
    REFRESH MATERIALIZED VIEW reports.mv_project_metrics;
    REFRESH MATERIALIZED VIEW reports.mv_pipeline_statistics;
    REFRESH MATERIALIZED VIEW reports.mv_environment_deployments;
    REFRESH MATERIALIZED VIEW reports.mv_notification_summary;
    REFRESH MATERIALIZED VIEW reports.mv_build_success_rate;
    REFRESH MATERIALIZED VIEW reports.mv_deployment_success_rate;
    REFRESH MATERIALIZED VIEW reports.mv_devops_dashboard;
END;
$$;