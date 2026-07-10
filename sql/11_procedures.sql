CREATE OR REPLACE PROCEDURE app.create_pipeline
(
    IN p_project_id UUID,
    IN p_pipeline_name VARCHAR,
    IN p_created_by UUID
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO app.pipelines
    (
        pipeline_id,
        project_id,
        pipeline_name,
        pipeline_status,
        created_by,
        created_at,
        updated_at
    )
    VALUES
    (
        gen_random_uuid(),
        p_project_id,
        p_pipeline_name,
        'CREATED',
        p_created_by,
        CURRENT_TIMESTAMP,
        CURRENT_TIMESTAMP
    );
END;
$$;

CREATE OR REPLACE PROCEDURE app.start_build
(
    IN p_pipeline_id UUID,
    IN p_commit_id UUID,
    IN p_triggered_by UUID,
    IN p_build_number INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO app.builds
    (
        build_id,
        pipeline_id,
        commit_id,
        build_number,
        build_status,
        triggered_by,
        started_at
    )
    VALUES
    (
        gen_random_uuid(),
        p_pipeline_id,
        p_commit_id,
        p_build_number,
        'RUNNING',
        p_triggered_by,
        CURRENT_TIMESTAMP
    );
END;
$$;

CREATE OR REPLACE PROCEDURE app.finish_build
(
    IN p_build_id UUID,
    IN p_status app.build_status
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE app.builds
    SET
        build_status = p_status,
        completed_at = CURRENT_TIMESTAMP,
        build_duration = CURRENT_TIMESTAMP - started_at
    WHERE build_id = p_build_id;
END;
$$;

CREATE OR REPLACE PROCEDURE app.create_deployment
(
    IN p_build_id UUID,
    IN p_target_id UUID,
    IN p_user_id UUID
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO app.deployments
    (
        deployment_id,
        build_id,
        target_id,
        deployed_by,
        deployment_status,
        started_at
    )
    VALUES
    (
        gen_random_uuid(),
        p_build_id,
        p_target_id,
        p_user_id,
        'DEPLOYING',
        CURRENT_TIMESTAMP
    );
END;
$$;

CREATE OR REPLACE PROCEDURE app.finish_deployment
(
    IN p_deployment_id UUID,
    IN p_status app.deployment_status
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE app.deployments
    SET
        deployment_status = p_status,
        completed_at = CURRENT_TIMESTAMP
    WHERE deployment_id = p_deployment_id;
END;
$$;

CREATE OR REPLACE PROCEDURE logs.add_execution_log
(
    IN p_build_id UUID,
    IN p_job_id UUID,
    IN p_level logs.log_level,
    IN p_message TEXT
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO logs.execution_logs
    (
        execution_log_id,
        build_id,
        job_id,
        log_level,
        log_message,
        logged_at
    )
    VALUES
    (
        gen_random_uuid(),
        p_build_id,
        p_job_id,
        p_level,
        p_message,
        CURRENT_TIMESTAMP
    );
END;
$$;

CREATE OR REPLACE PROCEDURE app.send_notification
(
    IN p_user_id UUID,
    IN p_type app.notification_type,
    IN p_title VARCHAR,
    IN p_message TEXT
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO app.notifications
    (
        notification_id,
        user_id,
        notification_type,
        title,
        message,
        is_read,
        created_at
    )
    VALUES
    (
        gen_random_uuid(),
        p_user_id,
        p_type,
        p_title,
        p_message,
        FALSE,
        CURRENT_TIMESTAMP
    );
END;
$$;

CREATE OR REPLACE PROCEDURE app.mark_notification_read
(
    IN p_notification_id UUID
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE app.notifications
    SET is_read = TRUE
    WHERE notification_id = p_notification_id;
END;
$$;

CREATE OR REPLACE PROCEDURE reports.refresh_dashboard
()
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

CREATE OR REPLACE PROCEDURE app.disable_project
(
    IN p_project_id UUID
)
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE app.projects
    SET
        is_active = FALSE,
        updated_at = CURRENT_TIMESTAMP
    WHERE project_id = p_project_id;
END;
$$;