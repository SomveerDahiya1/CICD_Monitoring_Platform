CREATE OR REPLACE FUNCTION audit.audit_trigger_function()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        INSERT INTO audit.audit_logs
        (
            audit_id,
            table_name,
            record_id,
            operation,
            new_data,
            performed_at
        )
        VALUES
        (
            gen_random_uuid(),
            TG_TABLE_NAME,
            NEW.project_id,
            'INSERT',
            to_jsonb(NEW),
            CURRENT_TIMESTAMP
        );

        RETURN NEW;

    ELSIF TG_OP = 'UPDATE' THEN

        INSERT INTO audit.audit_logs
        (
            audit_id,
            table_name,
            record_id,
            operation,
            old_data,
            new_data,
            performed_at
        )
        VALUES
        (
            gen_random_uuid(),
            TG_TABLE_NAME,
            NEW.project_id,
            'UPDATE',
            to_jsonb(OLD),
            to_jsonb(NEW),
            CURRENT_TIMESTAMP
        );

        RETURN NEW;

    ELSIF TG_OP = 'DELETE' THEN

        INSERT INTO audit.audit_logs
        (
            audit_id,
            table_name,
            record_id,
            operation,
            old_data,
            performed_at
        )
        VALUES
        (
            gen_random_uuid(),
            TG_TABLE_NAME,
            OLD.project_id,
            'DELETE',
            to_jsonb(OLD),
            CURRENT_TIMESTAMP
        );

        RETURN OLD;

    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION app.update_timestamp()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_projects_updated_at
BEFORE UPDATE
ON app.projects
FOR EACH ROW
EXECUTE FUNCTION app.update_timestamp();

CREATE TRIGGER trg_users_updated_at
BEFORE UPDATE
ON app.users
FOR EACH ROW
EXECUTE FUNCTION app.update_timestamp();

CREATE TRIGGER trg_repositories_updated_at
BEFORE UPDATE
ON app.repositories
FOR EACH ROW
EXECUTE FUNCTION app.update_timestamp();

CREATE TRIGGER trg_pipelines_updated_at
BEFORE UPDATE
ON app.pipelines
FOR EACH ROW
EXECUTE FUNCTION app.update_timestamp();

CREATE TRIGGER trg_projects_audit
AFTER INSERT OR UPDATE OR DELETE
ON app.projects
FOR EACH ROW
EXECUTE FUNCTION audit.audit_trigger_function();

CREATE OR REPLACE FUNCTION app.notify_failed_build()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF NEW.build_status='FAILED' THEN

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
            NEW.triggered_by,
            'IN_APP',
            'Build Failed',
            'Build #'||NEW.build_number||' has failed.',
            FALSE,
            CURRENT_TIMESTAMP
        );

    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_failed_build_notification
AFTER UPDATE
ON app.builds
FOR EACH ROW
EXECUTE FUNCTION app.notify_failed_build();

CREATE OR REPLACE FUNCTION app.sync_pipeline_status()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    UPDATE app.pipelines
    SET
        pipeline_status =
        CASE
            WHEN NEW.build_status='SUCCESS' THEN 'SUCCESS'
            WHEN NEW.build_status='FAILED' THEN 'FAILED'
            ELSE 'RUNNING'
        END
    WHERE pipeline_id=NEW.pipeline_id;

    RETURN NEW;
END;
$$;

CREATE TRIGGER trg_pipeline_status
AFTER UPDATE
ON app.builds
FOR EACH ROW
EXECUTE FUNCTION app.sync_pipeline_status();

CREATE OR REPLACE FUNCTION app.auto_execution_log()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    INSERT INTO logs.execution_logs
    (
        execution_log_id,
        build_id,
        log_level,
        log_message,
        logged_at
    )
    VALUES
    (
        gen_random_uuid(),
        NEW.build_id,
        'INFO',
        'Build status changed to '||NEW.build_status,
        CURRENT_TIMESTAMP
    );

    RETURN NEW;

END;
$$;

CREATE TRIGGER trg_build_log
AFTER UPDATE
ON app.builds
FOR EACH ROW
EXECUTE FUNCTION app.auto_execution_log();

CREATE OR REPLACE FUNCTION reports.refresh_dashboard_trigger()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    REFRESH MATERIALIZED VIEW reports.mv_build_statistics;
    REFRESH MATERIALIZED VIEW reports.mv_deployment_statistics;
    REFRESH MATERIALIZED VIEW reports.mv_project_metrics;
    REFRESH MATERIALIZED VIEW reports.mv_pipeline_statistics;

    RETURN NEW;

END;
$$;

CREATE TRIGGER trg_refresh_dashboard
AFTER INSERT OR UPDATE OR DELETE
ON app.builds
FOR EACH STATEMENT
EXECUTE FUNCTION reports.refresh_dashboard_trigger();
