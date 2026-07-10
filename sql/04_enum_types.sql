/*
===============================================================================
 Project        : DevFlow CI/CD Pipeline Monitoring Platform
 Company        : DevFlow Technologies Pvt. Ltd.
 Database       : devflow_cicd_db
 File           : 04_custom_types.sql
 Author         : Somveer Dahiya
 Version        : 1.0
 PostgreSQL     : 17+
 Description    : Creates custom ENUM types used throughout the database.
===============================================================================
*/

-- ============================================================================
-- CONNECT TO DATABASE
-- ============================================================================

\c devflow_cicd_db;

-- ============================================================================
-- USER ROLE
-- ============================================================================

CREATE TYPE app.user_role AS ENUM (
    'ADMIN',
    'DEVOPS_ENGINEER',
    'DEVELOPER',
    'QA_ENGINEER',
    'PROJECT_MANAGER',
    'VIEWER'
);

-- ============================================================================
-- PIPELINE STATUS
-- ============================================================================

CREATE TYPE app.pipeline_status AS ENUM (
    'CREATED',
    'RUNNING',
    'SUCCESS',
    'FAILED',
    'CANCELLED'
);

-- ============================================================================
-- BUILD STATUS
-- ============================================================================

CREATE TYPE app.build_status AS ENUM (
    'QUEUED',
    'RUNNING',
    'SUCCESS',
    'FAILED',
    'CANCELLED'
);

-- ============================================================================
-- JOB STATUS
-- ============================================================================

CREATE TYPE app.job_status AS ENUM (
    'PENDING',
    'RUNNING',
    'SUCCESS',
    'FAILED',
    'SKIPPED'
);

-- ============================================================================
-- DEPLOYMENT STATUS
-- ============================================================================

CREATE TYPE app.deployment_status AS ENUM (
    'PENDING',
    'DEPLOYING',
    'SUCCESS',
    'FAILED',
    'ROLLED_BACK'
);

-- ============================================================================
-- ENVIRONMENT TYPE
-- ============================================================================

CREATE TYPE app.environment_type AS ENUM (
    'DEVELOPMENT',
    'TESTING',
    'STAGING',
    'PRODUCTION'
);

-- ============================================================================
-- SERVER STATUS
-- ============================================================================

CREATE TYPE app.server_status AS ENUM (
    'ONLINE',
    'OFFLINE',
    'MAINTENANCE'
);

-- ============================================================================
-- ARTIFACT TYPE
-- ============================================================================

CREATE TYPE app.artifact_type AS ENUM (
    'JAR',
    'WAR',
    'DOCKER_IMAGE',
    'ZIP',
    'OTHER'
);

-- ============================================================================
-- NOTIFICATION TYPE
-- ============================================================================

CREATE TYPE app.notification_type AS ENUM (
    'EMAIL',
    'SMS',
    'WEBHOOK',
    'IN_APP'
);

-- ============================================================================
-- LOG LEVEL
-- ============================================================================

CREATE TYPE logs.log_level AS ENUM (
    'INFO',
    'WARNING',
    'ERROR',
    'DEBUG'
);

-- ============================================================================
-- VERIFY ENUM TYPES
-- ============================================================================

SELECT
    n.nspname AS schema_name,
    t.typname AS enum_name
FROM pg_type t
JOIN pg_namespace n
ON t.typnamespace = n.oid
WHERE t.typtype = 'e'
ORDER BY n.nspname, t.typname;