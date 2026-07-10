/*
===============================================================================
 Project        : DevFlow CI/CD Pipeline Monitoring Platform
 Company        : DevFlow Technologies Pvt. Ltd.
 Database       : devflow_cicd_db
 File           : 01_database_setup.sql
 Author         : Somveer Dahiya
 Version        : 1.0
 PostgreSQL     : 17+
 Description    : Creates the primary database for the DevFlow CI/CD platform.
===============================================================================
*/

-- ============================================================================
-- DROP DATABASE (Development Environment Only)
-- ============================================================================

DROP DATABASE IF EXISTS devflow_cicd_db;

-- ============================================================================
-- CREATE DATABASE
-- ============================================================================

CREATE DATABASE devflow_cicd_db
WITH
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'C.UTF-8'
    LC_CTYPE = 'C.UTF-8'
    LOCALE_PROVIDER = libc
    TEMPLATE = template0;

-- ============================================================================
-- CONNECT TO DATABASE
-- ============================================================================

\c devflow_cicd_db;

-- ============================================================================
-- DATABASE COMMENT
-- ============================================================================

COMMENT ON DATABASE devflow_cicd_db IS
'Enterprise PostgreSQL database for DevFlow CI/CD Pipeline Monitoring Platform.';

-- ============================================================================
-- VERIFY DATABASE
-- ============================================================================

SELECT current_database();

SELECT current_user;

SELECT version();