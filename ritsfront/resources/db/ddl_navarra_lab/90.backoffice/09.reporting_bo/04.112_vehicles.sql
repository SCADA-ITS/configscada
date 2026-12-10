DO $do$
BEGIN
  -- Verifica si el TABLESPACE y las tablas de historial existen
  IF (EXISTS (SELECT 1 FROM pg_tablespace WHERE spcname = 'tbs_controltrafico_reporting_bo') AND
      EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'hist' AND tablename = 'ext_entities')) THEN
    CREATE EXTENSION IF NOT EXISTS tablefunc;
    EXECUTE $view$
-- Name: e112_vehicles_ext_entities; Type: VIEW; Schema: reporting_bo; Owner: -
--

CREATE OR REPLACE VIEW reporting_bo.e112_vehicles_ext_entities AS
 SELECT abs((hashtext((e.uid)::text))::bigint) AS id,
    e.uid,
    e.last_update AS fecha_actualizacion,
    abs((hashtext(split_part((e.uid)::text, '##'::text, 1)))::bigint) AS id_incidente,
    (split_part((e.uid)::text, '##'::text, 2))::character varying(20) AS matricula,
    e.alias AS marca,
    e.description AS modelo,
    pv.param_1 AS color,
        CASE
            WHEN (e.status = 'CREATED'::public.ext_entity_status) THEN 'ACTIVA'::character varying
            WHEN (e.status = 'DELETED'::public.ext_entity_status) THEN 'FINALIZADA'::character varying
            WHEN (e.status = 'UPDATED'::public.ext_entity_status) THEN 'ACTIVA'::character varying
            ELSE (e.status)::character varying
        END AS estado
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
          WHERE (ext_entities.ext_entity_type_id = 6)
          ORDER BY ext_entities.ext_entity_id, ext_entities.created_at DESC) e
     LEFT JOIN public.crosstab('
    SELECT v.ext_entity_id, v.ext_entity_type_param_id, v.value
    FROM hist.ext_entity_values v
    WHERE v.ext_entity_type_param_id IN (1)
      AND EXISTS (
          SELECT 1
          FROM hist.ext_entities ent
          WHERE ent.ext_entity_id = v.ext_entity_id
            AND ent.ext_entity_type_id = 6
      )
    ORDER BY v.ext_entity_id, v.created_at DESC, v.ext_entity_type_param_id
    '::text) pv(ext_entity_id bigint, param_1 character varying) ON ((e.ext_entity_id = pv.ext_entity_id)));


--
    $view$;
  END IF;
END $do$;
