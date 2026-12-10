DO $do$
BEGIN
  -- Verifica si el TABLESPACE y las tablas de historial existen
  IF (EXISTS (SELECT 1 FROM pg_tablespace WHERE spcname = 'tbs_controltrafico_reporting_bo') AND
      EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'hist' AND tablename = 'ext_entities')) THEN
    CREATE EXTENSION IF NOT EXISTS tablefunc;
    EXECUTE $view$
-- Name: c4_ext_entities_with_values; Type: VIEW; Schema: reporting_bo; Owner: -
--

CREATE OR REPLACE VIEW reporting_bo.c4_ext_entities_with_values AS
 SELECT e.uid AS id,
    ('ExtEntity:'::text || e.ext_entity_id) AS ext_entity_id,
    e.last_update AS fecha_actualizacion,
    pv.param_11 AS categoria,
    e.alias AS tipo,
    e.description AS titulo,
    (((e.coordinates)::json -> 0) ->> 1) AS latitud,
    (((e.coordinates)::json -> 0) ->> 0) AS longitud,
    pv.param_6 AS afeccion,
    pv.param_2 AS carretera,
    pv.param_10 AS localizacion,
    (timezone('Europe/Madrid'::text, to_timestamp((pv.param_9)::text, 'YYYY-MM-DD HH24:MI:SS.MS'::text)))::timestamp with time zone AS fecha,
        CASE
            WHEN (e.status = 'CREATED'::public.ext_entity_status) THEN 'ACTIVA'::character varying
            WHEN (e.status = 'DELETED'::public.ext_entity_status) THEN 'FINALIZADA'::character varying
            WHEN (e.status = 'UPDATED'::public.ext_entity_status) THEN 'ACTIVA'::character varying
            ELSE (e.status)::character varying
        END AS estado,
        CASE
            WHEN (e.status = 'DELETED'::public.ext_entity_status) THEN e.last_update
            ELSE NULL::timestamp with time zone
        END AS fecha_finalizacion
   FROM (( SELECT DISTINCT ON (ext_entities.ext_entity_id) ext_entities.ext_entity_id,
            ext_entities.ext_entity_type_id,
            ext_entities.ext_entity_subtype_id,
            ext_entities.uid,
            ext_entities.alias,
            ext_entities.description,
            ext_entities.coordinates,
            ext_entities.auto_route,
            ext_entities.last_update,
            ext_entities.generated_at,
            ext_entities.created_at,
            ext_entities.status
           FROM hist.ext_entities
          WHERE (ext_entities.ext_entity_type_id = ANY (ARRAY[(1)::bigint, (2)::bigint, (3)::bigint]))
          ORDER BY ext_entities.ext_entity_id, ext_entities.created_at DESC) e
     LEFT JOIN public.crosstab('
    SELECT v.ext_entity_id, v.ext_entity_type_param_id, v.value
    FROM hist.ext_entity_values v
    WHERE v.ext_entity_type_param_id IN (2, 6, 8, 9, 10, 11)
      AND EXISTS (
          SELECT 1
          FROM hist.ext_entities ent
          WHERE ent.ext_entity_id = v.ext_entity_id
            AND ent.ext_entity_type_id = ANY (ARRAY[1::bigint, 2::bigint, 3::bigint])
      )
    ORDER BY v.ext_entity_id, v.created_at DESC, v.ext_entity_type_param_id
    '::text) pv(ext_entity_id bigint, param_2 character varying, param_6 character varying, param_8 character varying, param_9 character varying, param_10 character varying, param_11 character varying) ON ((e.ext_entity_id = pv.ext_entity_id)));


--
    $view$;
  END IF;
END $do$;
