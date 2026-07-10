CREATE INDEX idx_users_organization
ON app.users(organization_id);

CREATE INDEX idx_projects_organization
ON app.projects(organization_id);

CREATE INDEX idx_projects_owner
ON app.projects(owner_id);

CREATE INDEX idx_repositories_project
ON app.repositories(project_id);

CREATE INDEX idx_branches_repository
ON app.branches(repository_id);

CREATE INDEX idx_commits_repository
ON app.commits(repository_id);

CREATE INDEX idx_commits_branch
ON app.commits(branch_id);

CREATE INDEX idx_commits_author
ON app.commits(author_id);

CREATE INDEX idx_pull_requests_repository
ON app.pull_requests(repository_id);

CREATE INDEX idx_pull_requests_status
ON app.pull_requests(status);

CREATE INDEX idx_pipelines_project
ON app.pipelines(project_id);

CREATE INDEX idx_pipeline_stages_pipeline
ON app.pipeline_stages(pipeline_id);

CREATE INDEX idx_jobs_stage
ON app.jobs(stage_id);

CREATE INDEX idx_jobs_status
ON app.jobs(job_status);

CREATE INDEX idx_job_steps_job
ON app.job_steps(job_id);

CREATE INDEX idx_builds_pipeline
ON app.builds(pipeline_id);

CREATE INDEX idx_builds_commit
ON app.builds(commit_id);

CREATE INDEX idx_builds_status
ON app.builds(build_status);

CREATE INDEX idx_artifacts_build
ON app.build_artifacts(build_id);

CREATE INDEX idx_deployment_targets_environment
ON app.deployment_targets(environment_id);

CREATE INDEX idx_deployments_build
ON app.deployments(build_id);

CREATE INDEX idx_deployments_target
ON app.deployments(target_id);

CREATE INDEX idx_notifications_user
ON app.notifications(user_id);

CREATE INDEX idx_pipeline_variables_pipeline
ON app.pipeline_variables(pipeline_id);

CREATE INDEX idx_secrets_pipeline
ON app.secrets_metadata(pipeline_id);

CREATE INDEX idx_execution_logs_build
ON logs.execution_logs(build_id);

CREATE INDEX idx_execution_logs_job
ON logs.execution_logs(job_id);

CREATE INDEX idx_system_logs_service
ON logs.system_logs(service_name);

CREATE INDEX idx_audit_logs_record
ON audit.audit_logs(record_id);

CREATE INDEX idx_metrics_project
ON reports.metrics(project_id);

CREATE INDEX idx_metrics_pipeline
ON reports.metrics(pipeline_id);

CREATE INDEX idx_projects_name
ON app.projects(project_name);

CREATE INDEX idx_repositories_name
ON app.repositories(repository_name);

CREATE INDEX idx_users_email
ON app.users(email);

CREATE INDEX idx_users_username
ON app.users(username);

CREATE INDEX idx_builds_started_at
ON app.builds(started_at);

CREATE INDEX idx_deployments_started_at
ON app.deployments(started_at);

CREATE INDEX idx_execution_logs_logged_at
ON logs.execution_logs(logged_at);

CREATE INDEX idx_projects_owner_visibility
ON app.projects(owner_id, visibility);

CREATE INDEX idx_build_pipeline_status
ON app.builds(pipeline_id, build_status);

CREATE INDEX idx_deployment_target_status
ON app.deployments(target_id, deployment_status);

CREATE INDEX idx_failed_builds
ON app.builds(build_status)
WHERE build_status = 'FAILED';

CREATE INDEX idx_unread_notifications
ON app.notifications(user_id)
WHERE is_read = FALSE;

CREATE INDEX idx_repository_name_trgm
ON app.repositories
USING GIN(repository_name gin_trgm_ops);

CREATE INDEX idx_project_name_trgm
ON app.projects
USING GIN(project_name gin_trgm_ops);

CREATE INDEX idx_execution_logs_message_trgm
ON logs.execution_logs
USING GIN(log_message gin_trgm_ops);

CREATE INDEX idx_audit_new_data
ON audit.audit_logs
USING GIN(new_data);

CREATE INDEX idx_audit_old_data
ON audit.audit_logs
USING GIN(old_data);

CREATE INDEX idx_lower_email
ON app.users(LOWER(email));

CREATE INDEX idx_lower_username
ON app.users(LOWER(username));