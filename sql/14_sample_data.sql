INSERT INTO app.organizations
VALUES
(
gen_random_uuid(),
'DevFlow Technologies',
'DFT001',
'https://www.devflow.com',
'contact@devflow.com',
'+91-9876543210',
'India',
'Haryana',
'Gurugram',
'Cyber City',
TRUE,
CURRENT_TIMESTAMP,
CURRENT_TIMESTAMP
),
(
gen_random_uuid(),
'CloudOps Solutions',
'COS001',
'https://www.cloudops.com',
'info@cloudops.com',
'+91-9811111111',
'India',
'Karnataka',
'Bengaluru',
'Electronic City',
TRUE,
CURRENT_TIMESTAMP,
CURRENT_TIMESTAMP
);

INSERT INTO app.users
(
user_id,
organization_id,
first_name,
last_name,
username,
email,
password_hash,
role,
phone,
designation,
is_active,
created_at,
updated_at
)
SELECT
gen_random_uuid(),
organization_id,
'Somveer',
'Dahiya',
'somveer',
'somveer@devflow.com',
'encrypted_password',
'ADMIN',
'+91-9999999999',
'Backend Engineer',
TRUE,
CURRENT_TIMESTAMP,
CURRENT_TIMESTAMP
FROM app.organizations
LIMIT 1;

INSERT INTO app.projects
(
project_id,
organization_id,
owner_id,
project_name,
project_key,
description,
version,
visibility,
default_branch,
is_active,
created_at,
updated_at
)
SELECT
gen_random_uuid(),
o.organization_id,
u.user_id,
'CI/CD Monitoring Platform',
'CICD001',
'Enterprise CI/CD Monitoring System',
'1.0.0',
'PRIVATE',
'main',
TRUE,
CURRENT_TIMESTAMP,
CURRENT_TIMESTAMP
FROM app.organizations o
JOIN app.users u
ON o.organization_id=u.organization_id
LIMIT 1;

INSERT INTO app.repositories
(
repository_id,
project_id,
repository_name,
repository_url,
provider,
default_branch,
is_private,
created_at,
updated_at
)
SELECT
gen_random_uuid(),
project_id,
'devflow-backend',
'https://github.com/devflow/backend',
'GitHub',
'main',
TRUE,
CURRENT_TIMESTAMP,
CURRENT_TIMESTAMP
FROM app.projects;

INSERT INTO app.branches
(
branch_id,
repository_id,
branch_name,
created_by,
is_default,
is_protected,
created_at
)
SELECT
gen_random_uuid(),
r.repository_id,
'main',
u.user_id,
TRUE,
TRUE,
CURRENT_TIMESTAMP
FROM app.repositories r
CROSS JOIN app.users u
LIMIT 1;

INSERT INTO app.commits
(
commit_id,
repository_id,
branch_id,
author_id,
commit_hash,
commit_message,
commit_timestamp
)
SELECT
gen_random_uuid(),
r.repository_id,
b.branch_id,
u.user_id,
md5(random()::text),
'Initial Commit',
CURRENT_TIMESTAMP
FROM app.repositories r
JOIN app.branches b
ON r.repository_id=b.repository_id
CROSS JOIN app.users u
LIMIT 1;

INSERT INTO app.pipelines
(
pipeline_id,
project_id,
pipeline_name,
pipeline_status,
trigger_type,
created_by,
created_at,
updated_at
)
SELECT
gen_random_uuid(),
p.project_id,
'Production Pipeline',
'SUCCESS',
'PUSH',
u.user_id,
CURRENT_TIMESTAMP,
CURRENT_TIMESTAMP
FROM app.projects p
CROSS JOIN app.users u
LIMIT 1;

INSERT INTO app.pipeline_stages
VALUES
(
gen_random_uuid(),
(SELECT pipeline_id FROM app.pipelines LIMIT 1),
'Checkout',
1,
'SUCCESS',
CURRENT_TIMESTAMP
),
(
gen_random_uuid(),
(SELECT pipeline_id FROM app.pipelines LIMIT 1),
'Build',
2,
'SUCCESS',
CURRENT_TIMESTAMP
),
(
gen_random_uuid(),
(SELECT pipeline_id FROM app.pipelines LIMIT 1),
'Test',
3,
'SUCCESS',
CURRENT_TIMESTAMP
),
(
gen_random_uuid(),
(SELECT pipeline_id FROM app.pipelines LIMIT 1),
'Deploy',
4,
'SUCCESS',
CURRENT_TIMESTAMP
);

INSERT INTO app.jobs
(
job_id,
stage_id,
assigned_to,
job_name,
job_status,
started_at,
completed_at,
created_at
)
SELECT
gen_random_uuid(),
stage_id,
(SELECT user_id FROM app.users LIMIT 1),
stage_name,
'SUCCESS',
CURRENT_TIMESTAMP,
CURRENT_TIMESTAMP,
CURRENT_TIMESTAMP
FROM app.pipeline_stages;

INSERT INTO app.builds
(
build_id,
pipeline_id,
commit_id,
build_number,
build_status,
build_version,
triggered_by,
started_at,
completed_at,
build_duration
)
SELECT
gen_random_uuid(),
(SELECT pipeline_id FROM app.pipelines LIMIT 1),
(SELECT commit_id FROM app.commits LIMIT 1),
1001,
'SUCCESS',
'v1.0.0',
(SELECT user_id FROM app.users LIMIT 1),
CURRENT_TIMESTAMP,
CURRENT_TIMESTAMP + INTERVAL '3 minutes',
INTERVAL '3 minutes';

INSERT INTO app.build_artifacts
VALUES
(
gen_random_uuid(),
(SELECT build_id FROM app.builds LIMIT 1),
'backend.jar',
'JAR',
'1.0.0',
'/artifacts/backend.jar',
52428800,
md5(random()::text),
CURRENT_TIMESTAMP
);

INSERT INTO app.environments
VALUES
(gen_random_uuid(),'Development','DEVELOPMENT','Development Environment',TRUE,CURRENT_TIMESTAMP),
(gen_random_uuid(),'Testing','TESTING','Testing Environment',TRUE,CURRENT_TIMESTAMP),
(gen_random_uuid(),'Staging','STAGING','Staging Environment',TRUE,CURRENT_TIMESTAMP),
(gen_random_uuid(),'Production','PRODUCTION','Production Environment',TRUE,CURRENT_TIMESTAMP);

INSERT INTO app.deployment_targets
VALUES
(
gen_random_uuid(),
(SELECT environment_id FROM app.environments WHERE environment_name='Production'),
'Production Server',
'prod.devflow.com',
'192.168.1.100',
'Ubuntu 24.04',
'ONLINE',
CURRENT_TIMESTAMP
);

INSERT INTO app.deployments
VALUES
(
gen_random_uuid(),
(SELECT build_id FROM app.builds LIMIT 1),
(SELECT target_id FROM app.deployment_targets LIMIT 1),
(SELECT user_id FROM app.users LIMIT 1),
'SUCCESS',
'v1.0.0',
FALSE,
CURRENT_TIMESTAMP,
CURRENT_TIMESTAMP + INTERVAL '2 minutes'
);

INSERT INTO app.notifications
VALUES
(
gen_random_uuid(),
(SELECT user_id FROM app.users LIMIT 1),
'IN_APP',
'Deployment Successful',
'Application deployed successfully.',
FALSE,
CURRENT_TIMESTAMP
);

INSERT INTO app.pipeline_variables
VALUES
(
gen_random_uuid(),
(SELECT pipeline_id FROM app.pipelines LIMIT 1),
'SPRING_PROFILES_ACTIVE',
'production',
FALSE,
CURRENT_TIMESTAMP
);

INSERT INTO app.secrets_metadata
VALUES
(
gen_random_uuid(),
(SELECT pipeline_id FROM app.pipelines LIMIT 1),
'DB_PASSWORD',
'HashiCorp Vault',
'vault://prod/database/password',
CURRENT_TIMESTAMP
);

INSERT INTO logs.execution_logs
VALUES
(
gen_random_uuid(),
(SELECT build_id FROM app.builds LIMIT 1),
(SELECT job_id FROM app.jobs LIMIT 1),
'INFO',
'Build completed successfully.',
CURRENT_TIMESTAMP
);

INSERT INTO logs.system_logs
VALUES
(
gen_random_uuid(),
'Pipeline Engine',
'INFO',
'Pipeline Started',
'Production pipeline executed successfully.',
CURRENT_TIMESTAMP
);

INSERT INTO audit.audit_logs
VALUES
(
gen_random_uuid(),
'projects',
(SELECT project_id FROM app.projects LIMIT 1),
'INSERT',
(SELECT user_id FROM app.users LIMIT 1),
NULL,
jsonb_build_object('project','CI/CD Monitoring Platform'),
CURRENT_TIMESTAMP
);

INSERT INTO reports.metrics
VALUES
(
gen_random_uuid(),
(SELECT project_id FROM app.projects LIMIT 1),
(SELECT pipeline_id FROM app.pipelines LIMIT 1),
'Build Success Rate',
99.80,
CURRENT_TIMESTAMP
);