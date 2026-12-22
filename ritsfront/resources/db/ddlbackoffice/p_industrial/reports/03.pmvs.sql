DO $do$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM pg_tablespace
        WHERE spcname = 'tbl_reports'
    ) THEN

        CREATE EXTENSION IF NOT EXISTS tablefunc;

        EXECUTE $view$
            CREATE OR REPLACE VIEW reports.pmv_commands AS
            WITH comando_normalizado AS (
                SELECT
                    ac.audit_log_id,
                    ac.time_stamp,
                    ac.user_name,
                    ac.comment,
                    ac.element,
                    ac.command_type,
                    CASE
                        WHEN jsonb_typeof(ac.command_values::jsonb) = 'string'
                            THEN ((ac.command_values::jsonb)::text)::jsonb

                        WHEN jsonb_typeof(ac.command_values::jsonb) = 'array'
                             AND jsonb_typeof(
                                 (ac.command_values::jsonb -> 0) -> 'value'
                             ) = 'string'
                            THEN (
                                (ac.command_values::jsonb -> 0) ->> 'value'
                            )::jsonb

                        WHEN jsonb_typeof(ac.command_values::jsonb) = 'array'
                            THEN ac.command_values::jsonb

                        ELSE NULL::jsonb
                    END AS comando_json
                FROM hist.audit_commands ac
                WHERE ac.log_subtype_id = 1
                  AND ac.time_stamp >= now() - interval '1 mon'
                  AND ac.time_stamp <= now()
                  AND ac.element::text LIKE '%PMV%'
                  AND ac.command_type IS DISTINCT FROM
                      'LBL_COMMAND_ELEMENT_TYPE_BRIGHTNESS'
                  AND ac.command_type IS DISTINCT FROM
                      'LBL_COMMAND_ELEMENT_TYPE_AUTOMATIC_BRIGHTNESS'
            ),
            zonas AS (
                SELECT
                    cn_1.audit_log_id,
                    jsonb_array_elements(cn_1.comando_json) AS zone
                FROM comando_normalizado cn_1
            )
            SELECT
                cn.audit_log_id AS id,
                cn.time_stamp,

                COALESCE(
                    CASE
                        WHEN cn.comment::text ~* '^Plan:\d+$'::text
                            THEN (
                                SELECT ap.user_name
                                FROM hist.audit_plans ap
                                JOIN conf.plans p
                                  ON p.alias::text = ap.plan::text
                                WHERE p.plan_id = (
                                    regexp_replace(
                                        cn.comment::text,
                                        '^Plan:'::text,
                                        ''::text,
                                        'i'::text
                                    )
                                )::integer
                                  AND ap.log_subtype_id = 3
                                LIMIT 1
                            )
                        ELSE cn.user_name
                    END,
                    'Usuario'::character varying
                ) AS user_name,

                il.translation,

                cn.element,

                COALESCE(
                    CASE
                        WHEN cn.comment::text ~* '^Plan:\d+$'::text
                            THEN (
                                'plan: '::text || pl.alias::text
                            )::character varying

                        WHEN cn.comment::text ~* '^ImsIncidentReport:\d+$'::text
                            THEN (
                                'incidencia: '::text || it.description::text
                            )::character varying

                        ELSE cn.comment
                    END,
                    'Usuario'::character varying
                ) AS comment,

                COALESCE(
                    (
                        SELECT string_agg(
                            NULLIF(g.value ->> 'value', '0'::text),
                            ' '::text
                        )
                        FROM zonas z,
                             LATERAL jsonb_array_elements(
                                 z.zone -> 'graphics'
                             ) g(value)
                        WHERE z.audit_log_id = cn.audit_log_id
                          AND z.zone ->> 'zone' = '1'
                    ),
                    ' '::text
                )::varchar AS zona_grafico_1,

                COALESCE(
                    (
                        SELECT string_agg(
                            t.value ->> 'value',
                            ' / '::text
                            ORDER BY (t.value ->> 'id')::integer
                        )
                        FROM zonas z,
                             LATERAL jsonb_array_elements(
                                 z.zone -> 'texts'
                             ) t(value)
                        WHERE z.audit_log_id = cn.audit_log_id
                          AND z.zone ->> 'zone' = '2'
                    ),
                    ' '::text
                )::varchar AS mensaje,

                COALESCE(
                    (
                        SELECT string_agg(
                            NULLIF(g.value ->> 'alternance', '0'::text),
                            ' '::text
                        )
                        FROM zonas z,
                             LATERAL jsonb_array_elements(
                                 z.zone -> 'graphics'
                             ) g(value)
                        WHERE z.audit_log_id = cn.audit_log_id
                          AND z.zone ->> 'zone' = '1'
                    ),
                    ' '::text
                )::varchar AS alternancia_zona_grafico_1,

                COALESCE(
                    (
                        SELECT string_agg(
                            NULLIF(t.value ->> 'alternance', ''::text),
                            ' / '::text
                            ORDER BY (t.value ->> 'id')::integer
                        )
                        FROM zonas z,
                             LATERAL jsonb_array_elements(
                                 z.zone -> 'texts'
                             ) t(value)
                        WHERE z.audit_log_id = cn.audit_log_id
                          AND z.zone ->> 'zone' = '2'
                          AND NULLIF(
                              t.value ->> 'alternance',
                              ''::text
                          ) IS NOT NULL
                    ),
                    ' '::text
                )::varchar AS mensaje_alternancia

            FROM comando_normalizado cn

            LEFT JOIN LATERAL (
                SELECT plans.alias
                FROM conf.plans
                WHERE plans.plan_id =
                    CASE
                        WHEN cn.comment::text ~* '^Plan:[0-9]+$'
                            THEN regexp_replace(
                                cn.comment::text,
                                '^Plan:'::text,
                                ''::text,
                                'i'::text
                            )::integer
                        ELSE NULL
                    END
                LIMIT 1
            ) pl ON true

            LEFT JOIN LATERAL (
                SELECT cit.description
                FROM hist.ims_incident_reports hir
                JOIN conf.ims_incident_types cit
                  USING (incident_type_id)
                WHERE hir.incident_report_id =
                    CASE
                        WHEN cn.comment::text ~* '^ImsIncidentReport:[0-9]+$'
                            THEN regexp_replace(
                                cn.comment::text,
                                '^ImsIncidentReport:'::text,
                                ''::text,
                                'i'::text
                            )::integer
                        ELSE NULL
                    END
                LIMIT 1
            ) it ON true

            JOIN master.i18n_labels il
              ON il.label::text = cn.command_type::text
             AND il.locale_code::text = 'es_ES'

            JOIN conf.elements el
              ON el.alias::text = cn.element::text
             AND el.element_type_id = 71

            ORDER BY cn.time_stamp DESC
        $view$;

    END IF;
END $do$;