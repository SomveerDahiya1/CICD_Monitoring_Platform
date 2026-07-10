/*
===============================================================================
 Project        : DevFlow CI/CD Pipeline Monitoring Platform
 Company        : DevFlow Technologies Pvt. Ltd.
 Database       : devflow_cicd_db
 File           : 05_tables.sql (Part-1)
 Author         : Somveer Dahiya
 Version        : 1.0
 PostgreSQL     : 17+
 Description    : Core application tables.
===============================================================================
*/

\c devflow_cicd_db;

SET search_path TO app;

-- ============================================================================
-- ORGANIZATIONS
-- ============================================================================

CREATE TABLE app.organizations
(
    organization_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    organization_name VARCHAR(150) NOT NULL,

    organization_code VARCHAR(20) NOT NULL,

    website VARCHAR(255),

    email CITEXT,

    phone VARCHAR(20),

    country VARCHAR(100),

    state VARCHAR(100),

    city VARCHAR(100),

    address TEXT,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE app.organizations IS
'Stores organization/company information.';

-- ============================================================================
-- USERS
-- ============================================================================

CREATE TABLE app.users
(
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    organization_id UUID NOT NULL,

    first_name VARCHAR(100) NOT NULL,

    last_name VARCHAR(100),

    username CITEXT NOT NULL,

    email CITEXT NOT NULL,

    password_hash TEXT NOT NULL,

    role app.user_role NOT NULL,

    phone VARCHAR(20),

    designation VARCHAR(100),

    last_login TIMESTAMPTZ,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE app.users IS
'Stores all platform users.';

-- ============================================================================
-- PROJECTS
-- ============================================================================

CREATE TABLE app.projects
(
    project_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    organization_id UUID NOT NULL,

    owner_id UUID NOT NULL,

    project_name VARCHAR(150) NOT NULL,

    project_key VARCHAR(30) NOT NULL,

    description TEXT,

    version VARCHAR(30),

    visibility VARCHAR(20),

    default_branch VARCHAR(50),

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE app.projects IS
'Stores software project information.';

-- ============================================================================
-- REPOSITORIES
-- ============================================================================

CREATE TABLE app.repositories
(
    repository_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    project_id UUID NOT NULL,

    repository_name VARCHAR(150) NOT NULL,

    repository_url TEXT NOT NULL,

    provider VARCHAR(50),

    default_branch VARCHAR(50),

    is_private BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE app.repositories IS
'Stores Git repositories.';

-- ============================================================================
-- BRANCHES
-- ============================================================================

CREATE TABLE app.branches
(
    branch_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    repository_id UUID NOT NULL,

    branch_name VARCHAR(100) NOT NULL,

    created_by UUID NOT NULL,

    is_default BOOLEAN NOT NULL DEFAULT FALSE,

    is_protected BOOLEAN NOT NULL DEFAULT FALSE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE app.branches IS
'Stores repository branches.';

CREATE TABLE app.commits
(
    commit_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    repository_id UUID NOT NULL,

    branch_id UUID NOT NULL,

    author_id UUID NOT NULL,

    commit_hash VARCHAR(64) NOT NULL,

    commit_message TEXT NOT NULL,

    commit_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app.pull_requests
(
    pull_request_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    repository_id UUID NOT NULL,

    source_branch_id UUID NOT NULL,

    target_branch_id UUID NOT NULL,

    created_by UUID NOT NULL,

    title VARCHAR(200) NOT NULL,

    description TEXT,

    status VARCHAR(30) NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    merged_at TIMESTAMPTZ
);

CREATE TABLE app.pipelines
(
    pipeline_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    project_id UUID NOT NULL,

    pipeline_name VARCHAR(150) NOT NULL,

    pipeline_status app.pipeline_status NOT NULL,

    trigger_type VARCHAR(50),

    created_by UUID NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app.pipeline_stages
(
    stage_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    pipeline_id UUID NOT NULL,

    stage_name VARCHAR(100) NOT NULL,

    stage_order INT NOT NULL,

    stage_status app.pipeline_status NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app.jobs
(
    job_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    stage_id UUID NOT NULL,

    assigned_to UUID,

    job_name VARCHAR(150) NOT NULL,

    job_status app.job_status NOT NULL,

    started_at TIMESTAMPTZ,

    completed_at TIMESTAMPTZ,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app.job_steps
(
    job_step_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    job_id UUID NOT NULL,

    step_name VARCHAR(150) NOT NULL,

    step_order INT NOT NULL,

    command TEXT NOT NULL,

    step_status app.job_status NOT NULL,

    started_at TIMESTAMPTZ,

    completed_at TIMESTAMPTZ
);

CREATE TABLE app.builds
(
    build_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    pipeline_id UUID NOT NULL,

    commit_id UUID NOT NULL,

    build_number INT NOT NULL,

    build_status app.build_status NOT NULL,

    build_version VARCHAR(50),

    triggered_by UUID NOT NULL,

    started_at TIMESTAMPTZ,

    completed_at TIMESTAMPTZ,

    build_duration INTERVAL
);

CREATE TABLE app.build_artifacts
(
    artifact_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    build_id UUID NOT NULL,

    artifact_name VARCHAR(150) NOT NULL,

    artifact_type app.artifact_type NOT NULL,

    artifact_version VARCHAR(50),

    artifact_path TEXT,

    artifact_size BIGINT,

    checksum VARCHAR(255),

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app.environments
(
    environment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    environment_name VARCHAR(100) NOT NULL,

    environment_type app.environment_type NOT NULL,

    description TEXT,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app.deployment_targets
(
    target_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    environment_id UUID NOT NULL,

    target_name VARCHAR(150) NOT NULL,

    host_name VARCHAR(255),

    ip_address INET,

    operating_system VARCHAR(100),

    server_status app.server_status NOT NULL,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app.deployments
(
    deployment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    build_id UUID NOT NULL,

    target_id UUID NOT NULL,

    deployed_by UUID NOT NULL,

    deployment_status app.deployment_status NOT NULL,

    deployment_version VARCHAR(50),

    rollback_required BOOLEAN DEFAULT FALSE,

    started_at TIMESTAMPTZ,

    completed_at TIMESTAMPTZ
);

CREATE TABLE app.notifications
(
    notification_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID NOT NULL,

    notification_type app.notification_type NOT NULL,

    title VARCHAR(200) NOT NULL,

    message TEXT NOT NULL,

    is_read BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app.pipeline_variables
(
    variable_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    pipeline_id UUID NOT NULL,

    variable_name VARCHAR(100) NOT NULL,

    variable_value TEXT,

    is_secret BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app.secrets_metadata
(
    secret_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    pipeline_id UUID NOT NULL,

    secret_name VARCHAR(100) NOT NULL,

    provider VARCHAR(100),

    vault_reference TEXT,

    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE logs.execution_logs
(
    execution_log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    build_id UUID NOT NULL,

    job_id UUID,

    log_level logs.log_level NOT NULL,

    log_message TEXT NOT NULL,

    logged_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE logs.system_logs
(
    system_log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    service_name VARCHAR(150) NOT NULL,

    log_level logs.log_level NOT NULL,

    event_name VARCHAR(150) NOT NULL,

    log_message TEXT NOT NULL,

    logged_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit.audit_logs
(
    audit_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    table_name VARCHAR(100) NOT NULL,

    record_id UUID NOT NULL,

    operation VARCHAR(20) NOT NULL,

    performed_by UUID,

    old_data JSONB,

    new_data JSONB,

    performed_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reports.metrics
(
    metric_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    project_id UUID,

    pipeline_id UUID,

    metric_name VARCHAR(100) NOT NULL,

    metric_value NUMERIC(12,2) NOT NULL,

    recorded_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

