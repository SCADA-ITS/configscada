DO $do$
BEGIN
    IF (
        EXISTS (
            SELECT 1
            FROM pg_tablespace
            WHERE spcname = 'tbs_controltrafico_reporting_bo'
        )
        AND EXISTS (
            SELECT 1
            FROM pg_tables
            WHERE schemaname = 'rt'
              AND tablename = 'ext_entities'
        )
        AND EXISTS (
            SELECT 1
            FROM pg_tables
            WHERE schemaname = 'rt'
              AND tablename = 'ext_entity_values'
        )
    ) THEN

        EXECUTE $view$
            CREATE OR REPLACE VIEW reporting_bo.audenasa_ext_entities_with_values AS
            WITH pv AS (
                SELECT
                    ext_entity_values.ext_entity_id,
                    max(ext_entity_values.value::text) FILTER (WHERE ext_entity_values.ext_entity_type_param_id = 1) AS tipo_evento,
                    max(ext_entity_values.value::text) FILTER (WHERE ext_entity_values.ext_entity_type_param_id = 2) AS fecha_inicio_text,
                    max(ext_entity_values.value::text) FILTER (WHERE ext_entity_values.ext_entity_type_param_id = 3) AS carretera,
                    max(ext_entity_values.value::text) FILTER (WHERE ext_entity_values.ext_entity_type_param_id = 4) AS afecciones,
                    max(ext_entity_values.value::text) FILTER (WHERE ext_entity_values.ext_entity_type_param_id = 5) AS pk_inicio,
                    max(ext_entity_values.value::text) FILTER (WHERE ext_entity_values.ext_entity_type_param_id = 6) AS metros_inicio,
                    max(ext_entity_values.value::text) FILTER (WHERE ext_entity_values.ext_entity_type_param_id = 7) AS latitud,
                    max(ext_entity_values.value::text) FILTER (WHERE ext_entity_values.ext_entity_type_param_id = 8) AS longitud,
                    max(ext_entity_values.value::text) FILTER (WHERE ext_entity_values.ext_entity_type_param_id = 9) AS sentido_inicio,
                    max(ext_entity_values.value::text) FILTER (WHERE ext_entity_values.ext_entity_type_param_id = 10) AS pk_fin,
                    max(ext_entity_values.value::text) FILTER (WHERE ext_entity_values.ext_entity_type_param_id = 11) AS metros_fin,
                    max(ext_entity_values.value::text) FILTER (WHERE ext_entity_values.ext_entity_type_param_id = 14) AS sentido_fin
                FROM rt.ext_entity_values
                WHERE ext_entity_values.ext_entity_type_id = 10
                GROUP BY ext_entity_values.ext_entity_id
            )
            SELECT
                e.ext_entity_id AS id,
                ('ExtEntity:'::text || e.ext_entity_id::text)::character varying(255) AS ext_entity_id,
                e.last_update AS fecha_actualizacion,
                NULLIF(pv.fecha_inicio_text, ''::text)::timestamp with time zone AS fecha_inicio,
                pv.tipo_evento,
                e.alias AS titulo,
                pv.carretera,
                e.description AS localizacion,
                pv.afecciones,
                pv.pk_inicio,
                pv.metros_inicio,
                pv.sentido_inicio,
                pv.pk_fin,
                pv.metros_fin,
                pv.sentido_fin,
                CASE
                    WHEN e.enabled THEN 'ACTIVA'::text
                    ELSE 'INACTIVA'::text
                END::character varying AS estado,
                pv.latitud,
                pv.longitud
            FROM rt.ext_entities e
            LEFT JOIN pv ON pv.ext_entity_id = e.ext_entity_id
            WHERE e.ext_entity_type_id = 10;
        $view$;

    END IF;
END $do$;