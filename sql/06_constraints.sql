ALTER TABLE app.users
ADD CONSTRAINT fk_users_organization
FOREIGN KEY (organization_id)
REFERENCES app.organizations(organization_id);

ALTER TABLE app.projects
ADD CONSTRAINT fk_projects_organization
FOREIGN KEY (organization_id)
REFERENCES app.organizations(organization_id);

ALTER TABLE app.projects
ADD CONSTRAINT fk_projects_owner
FOREIGN KEY (owner_id)
REFERENCES app.users(user_id);

ALTER TABLE app.repositories
ADD CONSTRAINT fk_repositories_project
FOREIGN KEY (project_id)
REFERENCES app.projects(project_id);

ALTER TABLE app.branches
ADD CONSTRAINT fk_branches_repository
FOREIGN KEY (repository_id)
REFERENCES app.repositories(repository_id);

ALTER TABLE app.branches
ADD CONSTRAINT fk_branches_created_by
FOREIGN KEY (created_by)
REFERENCES app.users(user_id);

ALTER TABLE app.commits
ADD CONSTRAINT fk_commits_repository
FOREIGN KEY (repository_id)
REFERENCES app.repositories(repository_id);

ALTER TABLE app.commits
ADD CONSTRAINT fk_commits_branch
FOREIGN KEY (branch_id)
REFERENCES app.branches(branch_id);

ALTER TABLE app.commits
ADD CONSTRAINT fk_commits_author
FOREIGN KEY (author_id)
REFERENCES app.users(user_id);

ALTER TABLE app.pull_requests
ADD CONSTRAINT fk_pr_repository
FOREIGN KEY (repository_id)
REFERENCES app.repositories(repository_id);

ALTER TABLE app.pull_requests
ADD CONSTRAINT fk_pr_source_branch
FOREIGN KEY (source_branch_id)
REFERENCES app.branches(branch_id);

ALTER TABLE app.pull_requests
ADD CONSTRAINT fk_pr_target_branch
FOREIGN KEY (target_branch_id)
REFERENCES app.branches(branch_id);

ALTER TABLE app.pull_requests
ADD CONSTRAINT fk_pr_created_by
FOREIGN KEY (created_by)
REFERENCES app.users(user_id);

ALTER TABLE app.pipelines
ADD CONSTRAINT fk_pipelines_project
FOREIGN KEY (project_id)
REFERENCES app.projects(project_id);

ALTER TABLE app.pipelines
ADD CONSTRAINT fk_pipelines_created_by
FOREIGN KEY (created_by)
REFERENCES app.users(user_id);

ALTER TABLE app.pipeline_stages
ADD CONSTRAINT fk_stage_pipeline
FOREIGN KEY (pipeline_id)
REFERENCES app.pipelines(pipeline_id);

ALTER TABLE app.jobs
ADD CONSTRAINT fk_jobs_stage
FOREIGN KEY (stage_id)
REFERENCES app.pipeline_stages(stage_id);

ALTER TABLE app.jobs
ADD CONSTRAINT fk_jobs_assigned_to
FOREIGN KEY (assigned_to)
REFERENCES app.users(user_id);

ALTER TABLE app.job_steps
ADD CONSTRAINT fk_job_steps_job
FOREIGN KEY (job_id)
REFERENCES app.jobs(job_id);

ALTER TABLE app.builds
ADD CONSTRAINT fk_build_pipeline
FOREIGN KEY (pipeline_id)
REFERENCES app.pipelines(pipeline_id);

ALTER TABLE app.builds
ADD CONSTRAINT fk_build_commit
FOREIGN KEY (commit_id)
REFERENCES app.commits(commit_id);

ALTER TABLE app.builds
ADD CONSTRAINT fk_build_triggered_by
FOREIGN KEY (triggered_by)
REFERENCES app.users(user_id);

ALTER TABLE app.build_artifacts
ADD CONSTRAINT fk_artifact_build
FOREIGN KEY (build_id)
REFERENCES app.builds(build_id);

ALTER TABLE app.deployment_targets
ADD CONSTRAINT fk_target_environment
FOREIGN KEY (environment_id)
REFERENCES app.environments(environment_id);

ALTER TABLE app.deployments
ADD CONSTRAINT fk_deployment_build
FOREIGN KEY (build_id)
REFERENCES app.builds(build_id);

ALTER TABLE app.deployments
ADD CONSTRAINT fk_deployment_target
FOREIGN KEY (target_id)
REFERENCES app.deployment_targets(target_id);

ALTER TABLE app.deployments
ADD CONSTRAINT fk_deployment_user
FOREIGN KEY (deployed_by)
REFERENCES app.users(user_id);

ALTER TABLE app.notifications
ADD CONSTRAINT fk_notification_user
FOREIGN KEY (user_id)
REFERENCES app.users(user_id);

ALTER TABLE app.pipeline_variables
ADD CONSTRAINT fk_variable_pipeline
FOREIGN KEY (pipeline_id)
REFERENCES app.pipelines(pipeline_id);

ALTER TABLE app.secrets_metadata
ADD CONSTRAINT fk_secret_pipeline
FOREIGN KEY (pipeline_id)
REFERENCES app.pipelines(pipeline_id);

ALTER TABLE logs.execution_logs
ADD CONSTRAINT fk_execution_build
FOREIGN KEY (build_id)
REFERENCES app.builds(build_id);

ALTER TABLE logs.execution_logs
ADD CONSTRAINT fk_execution_job
FOREIGN KEY (job_id)
REFERENCES app.jobs(job_id);

ALTER TABLE reports.metrics
ADD CONSTRAINT fk_metrics_project
FOREIGN KEY (project_id)
REFERENCES app.projects(project_id);

ALTER TABLE reports.metrics
ADD CONSTRAINT fk_metrics_pipeline
FOREIGN KEY (pipeline_id)
REFERENCES app.pipelines(pipeline_id);

ALTER TABLE app.organizations
ADD CONSTRAINT uq_organization_code UNIQUE (organization_code);

ALTER TABLE app.organizations
ADD CONSTRAINT uq_organization_email UNIQUE (email);

ALTER TABLE app.users
ADD CONSTRAINT uq_username UNIQUE (username);

ALTER TABLE app.users
ADD CONSTRAINT uq_user_email UNIQUE (email);

ALTER TABLE app.projects
ADD CONSTRAINT uq_project_key UNIQUE (project_key);

ALTER TABLE app.repositories
ADD CONSTRAINT uq_repository_url UNIQUE (repository_url);

ALTER TABLE app.commits
ADD CONSTRAINT uq_commit_hash UNIQUE (commit_hash);

ALTER TABLE app.builds
ADD CONSTRAINT uq_build_number UNIQUE (build_number);

ALTER TABLE app.organizations
ADD CONSTRAINT chk_org_name
CHECK (length(organization_name) >= 3);

ALTER TABLE app.users
ADD CONSTRAINT chk_user_name
CHECK (length(first_name) >= 2);

ALTER TABLE app.projects
ADD CONSTRAINT chk_project_name
CHECK (length(project_name) >= 3);

ALTER TABLE app.repositories
ADD CONSTRAINT chk_repo_name
CHECK (length(repository_name) >= 3);

ALTER TABLE app.pipeline_stages
ADD CONSTRAINT chk_stage_order
CHECK (stage_order > 0);

ALTER TABLE app.job_steps
ADD CONSTRAINT chk_step_order
CHECK (step_order > 0);

ALTER TABLE app.build_artifacts
ADD CONSTRAINT chk_artifact_size
CHECK (artifact_size >= 0);

ALTER TABLE reports.metrics
ADD CONSTRAINT chk_metric_value
CHECK (metric_value >= 0);