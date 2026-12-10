DO $do$
BEGIN
  -- Verifica si el TABLESPACE y las tablas de historial existen
  IF (EXISTS (SELECT 1 FROM pg_tablespace WHERE spcname = 'tbs_controltrafico_reporting_bo') AND
      EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'hist' AND tablename = 'ext_entities')) THEN
    CREATE EXTENSION IF NOT EXISTS tablefunc;
    EXECUTE $view$
-- Name: e112_ext_entities_with_values; Type: VIEW; Schema: reporting_bo; Owner: -
--

CREATE OR REPLACE VIEW reporting_bo.e112_ext_entities_with_values AS
 SELECT abs((hashtext((e.uid)::text))::bigint) AS id,
    (e.uid)::character varying(255) AS uid,
    (('ExtEntity:'::text || e.ext_entity_id))::character varying(255) AS ext_entity_id,
    e.last_update AS fecha_actualizacion,
    (
        CASE
            WHEN (e.ext_entity_subtype_id = 4001) THEN 'ACCIDENTES'::text
            WHEN (e.ext_entity_subtype_id = 4002) THEN 'METEOROLÓGICAS'::text
            WHEN (e.ext_entity_subtype_id = 4003) THEN 'TRÁFICO'::text
            ELSE 'VARIOS'::text
        END)::character varying(100) AS categoria,
    (e.alias)::character varying(255) AS tipo,
    ((((e.coordinates)::json -> 0) ->> 1))::character varying(50) AS latitud,
    ((((e.coordinates)::json -> 0) ->> 0))::character varying(50) AS longitud,
    (
        CASE
            WHEN (e.status = 'CREATED'::public.ext_entity_status) THEN 'ACTIVA'::character varying
            WHEN (e.status = 'DELETED'::public.ext_entity_status) THEN 'FINALIZADA'::character varying
            WHEN (e.status = 'UPDATED'::public.ext_entity_status) THEN 'ACTIVA'::character varying
            ELSE (e.status)::character varying
        END)::character varying(100) AS estado,
    (pv.param_5)::timestamp with time zone AS fecha,
    (pv.param_1)::character varying(500) AS localizacion,
    (pv.param_2)::character varying(255) AS estado112,
    (split_part((pv.param_3)::text, '-'::text, 1))::bigint AS num_recursos,
    (split_part((pv.param_4)::text, '-'::text, 1))::bigint AS num_vehiculos,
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
          WHERE (ext_entities.ext_entity_type_id = 4)
          ORDER BY ext_entities.ext_entity_id, ext_entities.created_at DESC) e
     LEFT JOIN public.crosstab('
    SELECT
        v.ext_entity_id,
        v.ext_entity_type_param_id,
        v.value
    FROM hist.ext_entity_values v
    WHERE v.ext_entity_type_param_id IN (1, 2, 3, 4, 5)
      AND EXISTS (
          SELECT 1
          FROM hist.ext_entities ent
          WHERE ent.ext_entity_id = v.ext_entity_id
            AND ent.ext_entity_type_id = 4
      )
    ORDER BY
        v.ext_entity_id,
        v.created_at DESC,
        v.ext_entity_type_param_id
    '::text) pv(ext_entity_id bigint, param_1 character varying, param_2 character varying, param_3 character varying, param_4 character varying, param_5 character varying) ON ((e.ext_entity_id = pv.ext_entity_id)));


--
    $view$;
  END IF;
END $do$;
