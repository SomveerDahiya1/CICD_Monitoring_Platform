/*
===============================================================================
 Project        : DevFlow CI/CD Pipeline Monitoring Platform
 Company        : DevFlow Technologies Pvt. Ltd.
 Database       : devflow_cicd_db
 File           : 03_schemas.sql
 Author         : Somveer Dahiya
 Version        : 1.0
 PostgreSQL     : 17+
 Description    : Creates application schemas for modular database design.
===============================================================================
*/

-- ============================================================================
-- CONNECT TO DATABASE
-- ============================================================================

\c devflow_cicd_db;

-- ============================================================================
-- CREATE SCHEMAS
-- ============================================================================

-- Core Application Objects
CREATE SCHEMA IF NOT EXISTS app;

-- Logging Tables
CREATE SCHEMA IF NOT EXISTS logs;

-- Audit & History Tables
CREATE SCHEMA IF NOT EXISTS audit;

-- Reporting Objects
CREATE SCHEMA IF NOT EXISTS reports;

-- ============================================================================
-- SCHEMA COMMENTS
-- ============================================================================

COMMENT ON SCHEMA app IS
'Contains core application tables such as users, projects, repositories, pipelines and deployments.';

COMMENT ON SCHEMA logs IS
'Contains execution logs, build logs, deployment logs and system logs.';

COMMENT ON SCHEMA audit IS
'Contains audit history and change tracking tables.';

COMMENT ON SCHEMA reports IS
'Contains reporting views and materialized views for analytics dashboards.';

-- ============================================================================
-- VERIFY SCHEMAS
-- ============================================================================

SELECT schema_name
FROM information_schema.schemata
WHERE schema_name IN ('app','logs','audit','reports')
ORDER BY schema_name;