DO $do$
BEGIN
  -- Verifica si el TABLESPACE y las tablas de historial existen
  IF (EXISTS (SELECT 1 FROM pg_tablespace WHERE spcname = 'tbs_controltrafico_reporting_bo') AND
      EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'hist' AND tablename = 'ext_entities')) THEN
    CREATE EXTENSION IF NOT EXISTS tablefunc;
    EXECUTE $view$
-- Name: waze_traffic_jam_ext_entities_with_values; Type: VIEW; Schema: reporting_bo; Owner: -
--

CREATE OR REPLACE VIEW reporting_bo.waze_traffic_jam_ext_entities_with_values AS
 SELECT e.uid AS id,
    ('ExtEntity:'::text || e.ext_entity_id) AS ext_entity_id,
    e.last_update AS fecha_actualizacion,
        CASE
            WHEN (e.ext_entity_subtype_id = 8001) THEN '(0) Libre'::character varying
            WHEN (e.ext_entity_subtype_id = 8002) THEN '(1) Velocidad moderada'::character varying
            WHEN (e.ext_entity_subtype_id = 8003) THEN '(2) Muy lenta'::character varying
            WHEN (e.ext_entity_subtype_id = 8004) THEN '(3) Paradas intermitentes'::character varying
            WHEN (e.ext_entity_subtype_id = 8005) THEN '(4) Paradas prolongadas'::character varying
            WHEN (e.ext_entity_subtype_id = 8006) THEN '(5) Detenida'::character varying
            ELSE (e.status)::character varying
        END AS circulacion,
    COALESCE(e.alias, '-'::character varying) AS calle,
    (((e.coordinates)::json -> 0) ->> 1) AS latitud,
    (((e.coordinates)::json -> 0) ->> 0) AS longitud,
    pv.valores[5] AS ciudad,
    pv.valores[6] AS pais,
    to_timestamp((((pv.valores[1])::bigint / 1000))::double precision) AS fecha_publicacion,
    pv.valores[2] AS velocidad_km_h,
    pv.valores[3] AS distancia_m,
    pv.valores[4] AS retraso_s,
    COALESCE(pv.valores[7], '-'::character varying) AS comienzo,
    COALESCE(pv.valores[8], '-'::character varying) AS fin,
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
   FROM ((( SELECT ent.ext_entity_id,
            max(ent.created_at) AS created_at
           FROM hist.ext_entities ent
          WHERE (ent.ext_entity_type_id = 8)
          GROUP BY ent.ext_entity_id) ultima
     JOIN hist.ext_entities e ON (((e.ext_entity_id = ultima.ext_entity_id) AND (e.created_at = ultima.created_at))))
     LEFT JOIN LATERAL ( SELECT array_agg(p.value ORDER BY p.created_at DESC, p.ext_entity_type_param_id) AS valores
           FROM ( SELECT v.value,
                    v.created_at,
                    v.ext_entity_type_param_id
                   FROM hist.ext_entity_values v
                  WHERE (v.ext_entity_id = e.ext_entity_id)
                  ORDER BY v.created_at DESC, v.ext_entity_type_param_id
                 LIMIT 8) p) pv ON (true));


--
    $view$;
  END IF;
END $do$;
