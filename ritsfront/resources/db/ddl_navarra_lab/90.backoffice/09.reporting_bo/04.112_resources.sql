DO $do$
BEGIN
  -- Verifica si el TABLESPACE y las tablas de historial existen
  IF (EXISTS (SELECT 1 FROM pg_tablespace WHERE spcname = 'tbs_controltrafico_reporting_bo') AND
      EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'hist' AND tablename = 'ext_entities')) THEN
    CREATE EXTENSION IF NOT EXISTS tablefunc;
    EXECUTE $view$
-- Name: e112_resources_ext_entities; Type: VIEW; Schema: reporting_bo; Owner: -
--

CREATE OR REPLACE VIEW reporting_bo.e112_resources_ext_entities AS
 SELECT abs((hashtext((e.uid)::text))::bigint) AS id,
    e.uid,
    e.last_update AS fecha_actualizacion,
    abs((hashtext(split_part((e.uid)::text, '##'::text, 1)))::bigint) AS id_incidente,
    (split_part((e.uid)::text, '##'::text, 2))::character varying(50) AS nombre,
    (timezone('Europe/Madrid'::text, to_timestamp((pv.param_1)::text, 'YYYY-MM-DD"T"HH24:MI:SS'::text)))::timestamp with time zone AS fecha_salida,
    e.alias AS agencia,
    e.description AS estacion,
    pv.param_2 AS estado,
    (timezone('Europe/Madrid'::text, to_timestamp((pv.param_3)::text, 'YYYY-MM-DD"T"HH24:MI:SS'::text)))::timestamp with time zone AS fecha_ultimo_estado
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
          WHERE (ext_entities.ext_entity_type_id = 5)
          ORDER BY ext_entities.ext_entity_id, ext_entities.created_at DESC) e
     LEFT JOIN public.crosstab('
    SELECT v.ext_entity_id, v.ext_entity_type_param_id, v.value
    FROM hist.ext_entity_values v
    WHERE v.ext_entity_type_param_id IN (1, 2, 3)
      AND EXISTS (
          SELECT 1
          FROM hist.ext_entities ent
          WHERE ent.ext_entity_id = v.ext_entity_id
            AND ent.ext_entity_type_id = 5
      )
    ORDER BY v.ext_entity_id, v.created_at DESC, v.ext_entity_type_param_id
    '::text) pv(ext_entity_id bigint, param_1 character varying, param_2 character varying, param_3 character varying) ON ((e.ext_entity_id = pv.ext_entity_id)));


--
    $view$;
  END IF;
END $do$;
