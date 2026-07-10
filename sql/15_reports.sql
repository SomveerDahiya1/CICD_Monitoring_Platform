-- 1. Display all organizations
SELECT * FROM app.organizations;

-- 2. Display all users with organization name
SELECT
    u.user_id,
    u.first_name,
    u.last_name,
    u.username,
    o.organization_name
FROM app.users u
JOIN app.organizations o
ON u.organization_id = o.organization_id;

-- 3. Display all projects with owner
SELECT
    p.project_name,
    p.project_key,
    u.first_name || ' ' || u.last_name AS owner
FROM app.projects p
JOIN app.users u
ON p.owner_id = u.user_id;

-- 4. Display repositories with project names
SELECT
    r.repository_name,
    p.project_name,
    r.provider
FROM app.repositories r
JOIN app.projects p
ON r.project_id = p.project_id;

-- 5. Display branches of each repository
SELECT
    r.repository_name,
    b.branch_name
FROM app.repositories r
JOIN app.branches b
ON r.repository_id = b.repository_id;

-- 6. Display all commits with author
SELECT
    c.commit_hash,
    c.commit_message,
    u.username
FROM app.commits c
JOIN app.users u
ON c.author_id = u.user_id;

-- 7. Display pipeline details
SELECT
    pipeline_name,
    pipeline_status,
    trigger_type
FROM app.pipelines;

-- 8. Display all pipeline stages
SELECT
    stage_name,
    stage_order,
    stage_status
FROM app.pipeline_stages
ORDER BY stage_order;

-- 9. Display all jobs
SELECT
    job_name,
    job_status,
    started_at,
    completed_at
FROM app.jobs;

-- 10. Display build history
SELECT
    build_number,
    build_version,
    build_status
FROM app.builds;

-- 11. Display deployment history
SELECT
    deployment_version,
    deployment_status,
    started_at,
    completed_at
FROM app.deployments;

-- 12. Display build artifacts
SELECT
    artifact_name,
    artifact_type,
    artifact_version
FROM app.build_artifacts;

-- 13. Display environment details
SELECT
    environment_name,
    environment_type
FROM app.environments;

-- 14. Display deployment targets
SELECT
    target_name,
    host_name,
    ip_address
FROM app.deployment_targets;

-- 15. Display notifications
SELECT
    title,
    notification_type,
    is_read
FROM app.notifications;

-- 16. Display execution logs
SELECT
    log_level,
    log_message,
    logged_at
FROM logs.execution_logs;

-- 17. Display system logs
SELECT
    service_name,
    event_name,
    log_level
FROM logs.system_logs;

-- 18. Display audit logs
SELECT
    table_name,
    operation,
    performed_at
FROM audit.audit_logs;

-- 19. Display project-wise pipeline count
SELECT
    p.project_name,
    COUNT(pl.pipeline_id) AS total_pipelines
FROM app.projects p
LEFT JOIN app.pipelines pl
ON p.project_id = pl.project_id
GROUP BY p.project_name;

-- 20. Display project-wise repository count
SELECT
    p.project_name,
    COUNT(r.repository_id) AS total_repositories
FROM app.projects p
LEFT JOIN app.repositories r
ON p.project_id = r.project_id
GROUP BY p.project_name;

-- 21. Display successful builds
SELECT *
FROM app.builds
WHERE build_status = 'SUCCESS';

-- 22. Display failed builds
SELECT *
FROM app.builds
WHERE build_status = 'FAILED';

-- 23. Display deployment count by environment
SELECT
    e.environment_name,
    COUNT(d.deployment_id) AS total_deployments
FROM app.environments e
LEFT JOIN app.deployment_targets t
ON e.environment_id = t.environment_id
LEFT JOIN app.deployments d
ON t.target_id = d.target_id
GROUP BY e.environment_name;

-- 24. Display unread notifications
SELECT *
FROM app.notifications
WHERE is_read = FALSE;

-- 25. Display latest build
SELECT *
FROM app.builds
ORDER BY started_at DESC
LIMIT 1;

-- 26. Display latest deployment
SELECT *
FROM app.deployments
ORDER BY started_at DESC
LIMIT 1;

-- 27. Rank projects by number of pipelines
SELECT
    project_name,
    COUNT(pl.pipeline_id) AS total_pipelines,
    RANK() OVER(ORDER BY COUNT(pl.pipeline_id) DESC) AS ranking
FROM app.projects p
LEFT JOIN app.pipelines pl
ON p.project_id = pl.project_id
GROUP BY project_name;

-- 28. Build success percentage
SELECT
ROUND(
(
COUNT(*) FILTER(WHERE build_status='SUCCESS')::NUMERIC
/
COUNT(*)
)*100,2
) AS build_success_rate
FROM app.builds;

-- 29. Deployment success percentage
SELECT
ROUND(
(
COUNT(*) FILTER(WHERE deployment_status='SUCCESS')::NUMERIC
/
COUNT(*)
)*100,2
) AS deployment_success_rate
FROM app.deployments;

-- 30. DevOps Dashboard Summary
SELECT
(SELECT COUNT(*) FROM app.organizations) AS organizations,
(SELECT COUNT(*) FROM app.users) AS users,
(SELECT COUNT(*) FROM app.projects) AS projects,
(SELECT COUNT(*) FROM app.repositories) AS repositories,
(SELECT COUNT(*) FROM app.pipelines) AS pipelines,
(SELECT COUNT(*) FROM app.builds) AS builds,
(SELECT COUNT(*) FROM app.deployments) AS deployments,
(SELECT COUNT(*) FROM app.notifications) AS notifications;