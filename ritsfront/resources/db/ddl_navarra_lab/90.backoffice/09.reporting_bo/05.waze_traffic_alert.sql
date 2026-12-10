DO $do$
BEGIN
  -- Verifica si el TABLESPACE y las tablas de historial existen
  IF (EXISTS (SELECT 1 FROM pg_tablespace WHERE spcname = 'tbs_controltrafico_reporting_bo') AND
      EXISTS (SELECT 1 FROM pg_tables WHERE schemaname = 'hist' AND tablename = 'ext_entities')) THEN
    CREATE EXTENSION IF NOT EXISTS tablefunc;
    EXECUTE $view$
-- Name: waze_traffic_alert_ext_entities_with_values; Type: VIEW; Schema: reporting_bo; Owner: -
--

CREATE OR REPLACE VIEW reporting_bo.waze_traffic_alert_ext_entities_with_values AS
 SELECT e.uid AS id,
    ('ExtEntity:'::text || e.ext_entity_id) AS ext_entity_id,
    e.last_update AS fecha_actualizacion,
        CASE
            WHEN (e.ext_entity_subtype_id = ANY (ARRAY['7001'::bigint, '7002'::bigint])) THEN 'Accidente'::text
            WHEN (e.ext_entity_subtype_id = ANY (ARRAY['7003'::bigint, '7004'::bigint, '7005'::bigint, '7006'::bigint])) THEN 'Atasco'::text
            WHEN (e.ext_entity_subtype_id = ANY (ARRAY['7003'::bigint, '7004'::bigint, '7005'::bigint, '7006'::bigint, '7007'::bigint, '7008'::bigint, '7009'::bigint, '7010'::bigint, '7011'::bigint, '7012'::bigint, '7013'::bigint, '7014'::bigint, '7015'::bigint, '7016'::bigint, '7017'::bigint, '7018'::bigint, '7019'::bigint, '7020'::bigint, '7021'::bigint, '7022'::bigint, '7023'::bigint, '7024'::bigint, '7025'::bigint, '7026'::bigint, '7027'::bigint, '7028'::bigint, '7029'::bigint, '7030'::bigint, '7031'::bigint])) THEN 'Riesgo en el tráfico'::text
            WHEN (e.ext_entity_subtype_id = '7032'::bigint) THEN 'Varios'::text
            WHEN (e.ext_entity_subtype_id = '7033'::bigint) THEN 'Construcción'::text
            WHEN (e.ext_entity_subtype_id = ANY (ARRAY['7034'::bigint, '7035'::bigint, '7036'::bigint])) THEN 'Carretera cortada'::text
            ELSE 'Sin clasificación'::text
        END AS categoria,
        CASE
            WHEN (e.ext_entity_subtype_id = '7001'::bigint) THEN 'Accidente leve'::text
            WHEN (e.ext_entity_subtype_id = '7002'::bigint) THEN 'Accidente grave'::text
            WHEN (e.ext_entity_subtype_id = '7003'::bigint) THEN 'Tráfico moderado'::text
            WHEN (e.ext_entity_subtype_id = '7004'::bigint) THEN 'Tráfico intenso'::text
            WHEN (e.ext_entity_subtype_id = '7005'::bigint) THEN 'Tráfico detenido'::text
            WHEN (e.ext_entity_subtype_id = '7006'::bigint) THEN 'Tráfico ligero'::text
            WHEN (e.ext_entity_subtype_id = '7007'::bigint) THEN 'Peligro en la carretera'::text
            WHEN (e.ext_entity_subtype_id = '7008'::bigint) THEN 'Peligro en el arcén'::text
            WHEN (e.ext_entity_subtype_id = '7009'::bigint) THEN 'Peligro por condiciones meteorológicas'::text
            WHEN (e.ext_entity_subtype_id = '7010'::bigint) THEN 'Objeto en la carretera'::text
            WHEN (e.ext_entity_subtype_id = '7011'::bigint) THEN 'Bache en la carretera'::text
            WHEN (e.ext_entity_subtype_id = '7012'::bigint) THEN 'Animal muerto en la carretera'::text
            WHEN (e.ext_entity_subtype_id = '7013'::bigint) THEN 'Vehículo detenido en el arcén'::text
            WHEN (e.ext_entity_subtype_id = '7014'::bigint) THEN 'Animales en el arcén'::text
            WHEN (e.ext_entity_subtype_id = '7015'::bigint) THEN 'Señal de tráfico faltante en el arcén'::text
            WHEN (e.ext_entity_subtype_id = '7016'::bigint) THEN 'Niebla'::text
            WHEN (e.ext_entity_subtype_id = '7017'::bigint) THEN 'Granizo'::text
            WHEN (e.ext_entity_subtype_id = '7018'::bigint) THEN 'Lluvia intensa'::text
            WHEN (e.ext_entity_subtype_id = '7019'::bigint) THEN 'Nieve intensa'::text
            WHEN (e.ext_entity_subtype_id = '7020'::bigint) THEN 'Inundación'::text
            WHEN (e.ext_entity_subtype_id = '7021'::bigint) THEN 'Monzón'::text
            WHEN (e.ext_entity_subtype_id = '7022'::bigint) THEN 'Tornado'::text
            WHEN (e.ext_entity_subtype_id = '7023'::bigint) THEN 'Ola de calor'::text
            WHEN (e.ext_entity_subtype_id = '7024'::bigint) THEN 'Huracán'::text
            WHEN (e.ext_entity_subtype_id = '7025'::bigint) THEN 'Lluvia helada'::text
            WHEN (e.ext_entity_subtype_id = '7026'::bigint) THEN 'Carril cerrado'::text
            WHEN (e.ext_entity_subtype_id = '7027'::bigint) THEN 'Mancha de aceite en la carretera'::text
            WHEN (e.ext_entity_subtype_id = '7028'::bigint) THEN 'Hielo en la carretera'::text
            WHEN (e.ext_entity_subtype_id = '7029'::bigint) THEN 'Obras en la carretera'::text
            WHEN (e.ext_entity_subtype_id = '7030'::bigint) THEN 'Vehículo detenido en la carretera'::text
            WHEN (e.ext_entity_subtype_id = '7031'::bigint) THEN 'Semáforo averiado'::text
            WHEN (e.ext_entity_subtype_id = '7032'::bigint) THEN 'Varios'::text
            WHEN (e.ext_entity_subtype_id = '7033'::bigint) THEN 'Construcción'::text
            WHEN (e.ext_entity_subtype_id = '7034'::bigint) THEN 'Carretera cerrada por peligro'::text
            WHEN (e.ext_entity_subtype_id = '7035'::bigint) THEN 'Carretera cerrada por obras'::text
            WHEN (e.ext_entity_subtype_id = '7036'::bigint) THEN 'Carretera cerrada por evento'::text
            ELSE NULL::text
        END AS tipo,
    e.alias AS carretera,
    (((e.coordinates)::json -> 0) ->> 1) AS latitud,
    (((e.coordinates)::json -> 0) ->> 0) AS longitud,
    to_timestamp((((pv.param_1)::bigint / 1000))::double precision) AS fecha_publicacion,
    pv.param_2 AS direccion,
    COALESCE(pv.param_3, '-'::character varying) AS calle,
    COALESCE(pv.param_4, '-'::character varying) AS localidad,
    COALESCE(pv.param_5, '-'::character varying) AS pais,
    COALESCE(pv.param_6, '-'::character varying) AS valoracion,
    COALESCE(pv.param_7, '-'::character varying) AS fiabilidad,
    COALESCE(pv.param_8, '-'::character varying) AS confianza,
    COALESCE(pv.param_9, '-'::character varying) AS usuario_municipio,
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
          WHERE (ext_entities.ext_entity_type_id = 7)
          ORDER BY ext_entities.ext_entity_id, ext_entities.created_at DESC) e
     LEFT JOIN public.crosstab('
        SELECT
            v.ext_entity_id,
            v.ext_entity_type_param_id,
            v.value
        FROM hist.ext_entity_values v
        WHERE EXISTS (
            SELECT 1
            FROM hist.ext_entities ent
            WHERE ent.ext_entity_id = v.ext_entity_id
              AND ent.ext_entity_type_id = 7
        )
        ORDER BY v.ext_entity_id, v.created_at DESC, v.ext_entity_type_param_id
    '::text) pv(ext_entity_id bigint, param_1 character varying, param_2 character varying, param_3 character varying, param_4 character varying, param_5 character varying, param_6 character varying, param_7 character varying, param_8 character varying, param_9 character varying) ON ((e.ext_entity_id = pv.ext_entity_id)));


--
    $view$;
  END IF;
END $do$;
