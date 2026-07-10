/*
===============================================================================
 Project        : DevFlow CI/CD Pipeline Monitoring Platform
 Company        : DevFlow Technologies Pvt. Ltd.
 Database       : devflow_cicd_db
 File           : 02_extensions.sql
 Author         : Somveer Dahiya
 Version        : 1.0
 PostgreSQL     : 17+
 Description    : Installs all required PostgreSQL extensions.
===============================================================================
*/

-- ============================================================================
-- CONNECT TO DATABASE
-- ============================================================================

\c devflow_cicd_db;

-- ============================================================================
-- REQUIRED EXTENSIONS
-- ============================================================================

-- UUID Generation
CREATE EXTENSION IF NOT EXISTS "pgcrypto";

-- Case-Insensitive Text
CREATE EXTENSION IF NOT EXISTS "citext";

-- Trigram Search (Fast Text Search)
CREATE EXTENSION IF NOT EXISTS "pg_trgm";

-- GIN/B-Tree Operator Support
CREATE EXTENSION IF NOT EXISTS "btree_gin";

-- GiST/B-Tree Operator Support
CREATE EXTENSION IF NOT EXISTS "btree_gist";

-- ============================================================================
-- VERIFY INSTALLED EXTENSIONS
-- ============================================================================

SELECT
    extname AS extension_name,
    extversion AS version
FROM pg_extension
ORDER BY extname;