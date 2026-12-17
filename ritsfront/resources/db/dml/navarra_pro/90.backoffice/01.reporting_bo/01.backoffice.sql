DO $$
BEGIN
  -- Verifica si el TABLESPACE existe
  IF EXISTS (SELECT 1 FROM pg_tablespace WHERE spcname = 'tbs_controltrafico_reporting_bo') THEN
	
  	INSERT INTO ui.backoffices (id, "name", description, "label", jdbc, "user", "password", "schema", default_metadata_backoffice, default_metadata_table, default_metadata_column, enabled) 
	VALUES(1, 'reporting_bo', NULL, NULL, 'jdbc:postgresql://10.238.4.128:5432/controltrafico', 'dbo_controltrafico', 'HQK1Ix3eeT1oNm0DK5SeFw==', 'reporting_bo',
	-- default_metadata_backoffice
	'{}',
	-- default_metadata_table
	'{
		"formHeight": 700,
    	"formWidth": 900,
    	"tableHeight": 700,
    	"tableWidth": 900,
    	"showIdForm": true,
    	"showIdTable": true,
    	"showIdSearch": false,
    	"gridFilters": true,
		"autorefresh": 60,
		"editable": false
	}',
	-- default_metadata_column
	'{
	    "required": false,
	    "editable": false,
	    "refAddButton": false
	}',
	true);
	
	INSERT INTO reporting_bo.sg_metadata_tables (id, name, label, label_singular, label_description, mdi_icon, support_images, support_attachments, sql_view, grid_id, metadata) 
	VALUES
		(1, 'c4_all_ext_entities_with_values', 'LBL_EXT_ENTITY_C4', 'LBL_EXT_ENTITY_C4', 'LBL_EXT_ENTITY_C4_DESCRIPTION', NULL, false, false, 
			-- sql_view 
			'SELECT
			    id,
			    ext_entity_id,
			    fecha_actualizacion,
			    categoria,
			    tipo,
			    titulo,
			    afeccion,
			    carretera,
			    localizacion,
			    fecha,
			    estado,
			    latitud,
			    longitud,
			    fecha_finalizacion
			FROM (
			    SELECT DISTINCT ON (id)
			        id,
			        ext_entity_id,
			        fecha_actualizacion,
			        categoria,
			        tipo,
			        titulo,
			        afeccion,
			        carretera,
			        localizacion,
			        fecha,
			        estado,
			        latitud,
			        longitud,
			        fecha_finalizacion
			    FROM reporting_bo.c4_ext_entities_with_values
			    ORDER BY
			        id,
			        fecha_actualizacion DESC
			) t
			ORDER BY fecha_actualizacion DESC
			FETCH FIRST 1000 ROWS ONLY'
			, 4001, '{"mapLauncherModuleAction": 200006, "mapLauncherModuleActionViewType": 1, "autorefresh": 300, "autorefreshMin": 60}'),
		(2, 'e112_all_ext_entities_with_values', 'LBL_EXT_ENTITY_112', 'LBL_EXT_ENTITY_112', 'LBL_EXT_ENTITY_112_DESCRIPTION', NULL, false, false, 
			-- sql_view 
			'SELECT
			    id,
			    ext_entity_id,
			    fecha_actualizacion,
			    categoria,
			    tipo,
			    localizacion,
			    fecha,
			    estado,
			    num_recursos,
			    num_vehiculos,
			    latitud,
			    longitud,
			    fecha_finalizacion,
			    estado112
			FROM (
			    SELECT DISTINCT ON (id)
			        id,
			        ext_entity_id,
			        fecha_actualizacion,
			        categoria,
			        tipo,
			        localizacion,
			        fecha,
			        estado,
			        num_recursos,
			        num_vehiculos,
			        latitud,
			        longitud,
			        fecha_finalizacion,
			        estado112
			    FROM reporting_bo.e112_ext_entities_with_values
			    ORDER BY
			        id,
			        fecha_actualizacion DESC
			) t
			ORDER BY fecha_actualizacion DESC
			FETCH FIRST 1000 ROWS ONLY'
			, 4002, '{"mapLauncherModuleAction": 200006, "mapLauncherModuleActionViewType": 1, "autorefresh": 300, "autorefreshMin": 60}'),
		(3, 'e112_resources_ext_entities_with_values', 'LBL_EXT_ENTITY_TYPE_112_RESOURCES', 'LBL_EXT_ENTITY_TYPE_112_RESOURCES', 'LBL_EXT_ENTITY_TYPE_112_RESOURCES_DESCRIPTION', NULL, false, false, 
			-- sql_view 
			'SELECT 
				id_incidente, nombre, fecha_salida, agencia, estacion, estado, fecha_ultimo_estado 
			 FROM 
				reporting_bo.e112_resources_ext_entities'
			, 4003, null),
		(4, 'e112_vehicles_ext_entities_with_values', 'LBL_EXT_ENTITY_TYPE_112_VEHICLES', 'LBL_EXT_ENTITY_TYPE_112_VEHICLES', 'LBL_EXT_ENTITY_TYPE_112_VEHICLES_DESCRIPTION', NULL, false, false, 
			-- sql_view 
			'SELECT 
				id_incidente, matricula, marca, modelo, color 
			 FROM 
				reporting_bo.e112_vehicles_ext_entities'
			, 4004, null),	
		(5, 'all_waze_traffic_alert_ext_entities_with_values', 'LBL_EXT_ENTITY_WAZE_TRAFFIC_ALERT', 'LBL_EXT_ENTITY_WAZE_TRAFFIC_ALERT', 'LBL_EXT_ENTITY_WAZE_TRAFFIC_ALERT_DESCRIPTION', NULL, false, false, 
			-- sql_view 
			'SELECT
			    id,
			    ext_entity_id,
			    categoria,
			    tipo,
			    carretera,
			    latitud,
			    longitud,
			    fecha_publicacion,
			    direccion,
			    calle,
			    localidad,
			    pais,
			    valoracion,
			    fiabilidad,
			    confianza,
			    usuario_municipio,
			    estado,
			    fecha_finalizacion
			FROM (
			    SELECT DISTINCT ON (id)
			        id,
			        ext_entity_id,
			        categoria,
			        tipo,
			        carretera,
			        latitud,
			        longitud,
			        fecha_publicacion,
			        direccion,
			        calle,
			        localidad,
			        pais,
			        valoracion,
			        fiabilidad,
			        confianza,
			        usuario_municipio,
			        estado,
			        fecha_finalizacion,
			        fecha_actualizacion
			    FROM reporting_bo.waze_traffic_alert_ext_entities_with_values
			    ORDER BY id, fecha_actualizacion DESC
			) t
			ORDER BY fecha_publicacion DESC
			FETCH FIRST 1000 ROWS ONLY'
			, 4005, '{"mapLauncherModuleAction": 200006, "mapLauncherModuleActionViewType": 1, "autorefresh": 300, "autorefreshMin": 60}'),
		(6, 'all_waze_traffic_jam_ext_entities_with_values', 'LBL_EXT_ENTITY_WAZE_TRAFFIC_JAM', 'LBL_EXT_ENTITY_WAZE_TRAFFIC_JAM', 'LBL_EXT_ENTITY_WAZE_TRAFFIC_JAM_DESCRIPTION', NULL, false, false, 
			-- sql_view 
			'SELECT 
				* 
			FROM 
				reporting_bo.waze_traffic_jam_ext_entities_with_values
			ORDER BY fecha_publicacion DESC
			FETCH FIRST 1000 ROWS ONLY'
			, 4006, '{"mapLauncherModuleAction": 200006, "mapLauncherModuleActionViewType": 1, "autorefresh": 300, "autorefreshMin": 60}'),
        (7, 'audenasa_all_ext_entities_with_values', 'LBL_EXT_ENTITY_AUDENASA', 'LBL_EXT_ENTITY_AUDENASA_SINGULAR', 'LBL_EXT_ENTITY_AUDENASA_DESCRIPTION', NULL, false, false,
            'SELECT id, ext_entity_id, fecha_actualizacion, fecha_inicio, tipo_evento, titulo, carretera, localizacion, afecciones, pk_inicio, metros_inicio, sentido_inicio, pk_fin, metros_fin, sentido_fin, estado, latitud, longitud
             FROM reporting_bo.audenasa_ext_entities_with_values
             ORDER BY fecha_inicio DESC NULLS LAST, fecha_actualizacion DESC
             FETCH FIRST 1000 ROWS ONLY',
            4007, '{"mapLauncherModuleAction": 200006, "mapLauncherModuleActionViewType": 1, "autorefresh": 300, "autorefreshMin": 60}');			
			
	INSERT INTO reporting_bo.sg_metadata_columns (id, sg_metadata_table_id, column_name, "label", label_description, needs_translation, metadata, ref_view_column_id) VALUES
		(0101, 1, 'id', 'LBL_EXT_ENTITY_C4_COLUMN_ID', NULL, true, '{"position": 1, "editable": false, "refName": true}', NULL),
		(0102, 1, 'categoria', 'LBL_EXT_ENTITY_C4_COLUMN_CATEGORY', NULL, true, '{"position": 2, "editable": false}', NULL),
		(0103, 1, 'tipo', 'LBL_EXT_ENTITY_C4_COLUMN_TYPE', NULL, true, '{"position": 3, "editable": false}', NULL),
		(0104, 1, 'titulo', 'LBL_EXT_ENTITY_C4_COLUMN_TITLE', NULL, true, '{"position": 4, "editable": false}', NULL),
		(0105, 1, 'afeccion', 'LBL_EXT_ENTITY_C4_COLUMN_ROAD_IMPACT', NULL, true, '{"position": 5, "editable": false}', NULL),
		(0106, 1, 'carretera', 'LBL_EXT_ENTITY_C4_COLUMN_ROAD', NULL, true, '{"position": 6, "editable": false}', NULL),
		(0107, 1, 'localizacion', 'LBL_EXT_ENTITY_C4_COLUMN_LOCATION', NULL, true, '{"position": 7, "editable": false}', NULL),
		(0108, 1, 'fecha', 'LBL_EXT_ENTITY_C4_COLUMN_DATE', NULL, true, '{"position": 8, "editable": false}', NULL),
		(0109, 1, 'estado', 'LBL_EXT_ENTITY_C4_COLUMN_STATE', NULL, true, '{"position": 9, "editable": false}', NULL),
		(0110, 1, 'fecha_finalizacion', 'fecha_finalizacion', NULL, true, '{"position": 10, "editable": false}', NULL),
		(0111, 1, 'latitud', 'latitud', NULL, true, '{"position": 11, "editable": false}', NULL),
		(0112, 1, 'longitud', 'longitud', NULL, true, '{"position": 12, "editable": false}', NULL),
		(0113, 1, 'ext_entity_id', NULL, NULL, false, '{ "mappableFieldId": true, "tableVisible": false, "formVisible": false, "searchVisible": false }', NULL),
		
		(0201, 2, 'id', 'LBL_EXT_ENTITY_112_COLUMN_ID', NULL, true, '{"position": 1, "editable": false, "refName": true}', NULL),
		(0202, 2, 'categoria', 'LBL_EXT_ENTITY_112_COLUMN_ID', NULL, true, '{"position": 2, "editable": false}', NULL),
		(0203, 2, 'tipo', 'LBL_EXT_ENTITY_112_COLUMN_TYPE', NULL, true, '{"position": 3, "editable": false}', NULL),
		(0204, 2, 'localizacion', 'LBL_EXT_ENTITY_112_COLUMN_LOCATION', NULL, true, '{"position": 4, "editable": false}', NULL),
		(0205, 2, 'fecha', 'LBL_EXT_ENTITY_112_COLUMN_DATE', NULL, true, '{"position": 5, "editable": false}', NULL),
		(0206, 2, 'estado112', 'situación', NULL, true, '{"position": 6, "editable": false}', NULL),
		(0207, 2, 'num_recursos', 'LBL_EXT_ENTITY_112_COLUMN_NRECURSES', NULL, true, '{"position": 7, "editable": false}', NULL),
		(0208, 2, 'num_vehiculos', 'LBL_EXT_ENTITY_112_COLUMN_NVEHICLES', NULL, true, '{"position": 8, "editable": false}', NULL),
		(0209, 2, 'estado', 'LBL_EXT_ENTITY_112_COLUMN_STATE', NULL, true, '{"position": 9, "editable": false}', NULL),
		(0210, 2, 'fecha_finalizacion', 'fecha_finalizacion', NULL, true, '{"position": 10, "editable": false}', NULL),
		(0211, 2, 'latitud', 'latitud', NULL, true, '{"position": 11, "editable": false}', NULL),
		(0212, 2, 'longitud', 'longitud', NULL, true, '{"position": 12, "editable": false}', NULL),
		(0213, 2, 'ext_entity_id', NULL, NULL, false, '{ "mappableFieldId": true, "tableVisible": false, "formVisible": false, "searchVisible": false }', NULL),
		
		(0501, 3, 'id_incidente', 'LBL_EXT_ENTITY_112_COLUMN_ID_INCIDENTE', NULL, true, '{"position": 1, "editable": false, "refName": true}', 201),
		(0502, 3, 'nombre', 'LBL_EXT_ENTITY_112_COLUMN_NAME', NULL, true, '{"position": 2, "editable": false}', NULL),
		(0503, 3, 'fecha_salida', 'LBL_EXT_ENTITY_112_EXIT_DATE', NULL, true, '{"position": 3, "editable": false}', NULL),
		(0504, 3, 'agencia', 'LBL_EXT_ENTITY_112_AGENCY', NULL, true, '{"position": 4, "editable": false}', NULL),
		(0505, 3, 'station', 'LBL_EXT_ENTITY_112_STATION', NULL, true, '{"position": 5, "editable": false}', NULL),
		(0506, 3, 'estado', 'LBL_EXT_ENTITY_112_STATE', NULL, true, '{"position": 6, "editable": false}', NULL),
		(0507, 3, 'fecha_ultimo_estado', 'LBL_EXT_ENTITY_112_COLUMN_DATE_LAST_STATE', NULL, true, '{"position": 7, "editable": false}', NULL),
		
		(0601, 4, 'id_incidente', 'LBL_EXT_ENTITY_112_COLUMN_ID_INCIDENTE', NULL, true, '{"position": 1, "editable": false, "refName": true}', 201),
		(0602, 4, 'matricula', 'LBL_EXT_ENTITY_112_COLUMN_PLATE', NULL, true, '{"position": 2, "editable": false}', NULL),
		(0603, 4, 'marca', 'LBL_EXT_ENTITY_112_COLUMN_BRAND', NULL, true, '{"position": 3, "editable": false}', NULL),
		(0604, 4, 'modelo', 'LBL_EXT_ENTITY_112_COLUMN_MODEL', NULL, true, '{"position": 4, "editable": false}', NULL),
		(0605, 4, 'color', 'LBL_EXT_ENTITY_112_COLUMN_COLOR', NULL, true, '{"position": 5, "editable": false}', NULL),
		
		(0701, 5, 'id', 'LBL_EXT_ENTITY_WAZE_COLUMN_ID', NULL, true, '{"position": 1, "editable": false, "refName": true}', NULL),
		(0702, 5, 'fecha_publicacion', 'LBL_EXT_ENTITY_WAZE_COLUMN_PUBLICATION_DATE', NULL, true, '{"position": 2, "editable": false}', NULL),
		(0703, 5, 'subtipo', 'LBL_EXT_ENTITY_WAZE_SUBTYPE', NULL, true, '{"position": 3, "editable": false}', NULL),
		(0704, 5, 'description', 'LBL_EXT_ENTITY_WAZE_COLUMN_DESCRIPTION', NULL, true, '{"position": 4, "editable": false}', NULL),
		(0705, 5, 'calle', 'LBL_EXT_ENTITY_WAZE_COLUMN_ROAD', NULL, true, '{"position": 5, "editable": false}', NULL),
		(0706, 5, 'pais', 'LBL_EXT_ENTITY_WAZE_COLUMN_COUNTRY', NULL, true, '{"position": 6, "editable": false}', NULL),
		(0707, 5, 'localidad', 'LBL_EXT_ENTITY_WAZE_COLUMN_LOCATION', NULL, true, '{"position": 7, "editable": false}', NULL),
		(0708, 5, 'fiabilidad', 'fiabilidad', NULL, true, '{"position": 8, "editable": false}', NULL),
		(0709, 5, 'confianza', 'confianza', NULL, true, '{"position": 9, "editable": false}', NULL),
		(0710, 5, 'usuario_municipio', 'LBL_EXT_ENTITY_WAZE_COLUMN_MUNICIPALITY', NULL, true, '{"position": 10, "editable": false}', NULL),
		(0711, 5, 'estado', 'LBL_EXT_ENTITY_WAZE_COLUMN_STATE', NULL, true, '{"position": 11, "editable": false}', NULL),
		(0712, 5, 'fecha_finalizacion', 'fecha_finalizacion', NULL, true, '{"position": 12, "editable": false}', NULL),
		(0713, 5, 'latitud', 'latitud', NULL, true, '{"position": 13, "editable": false}', NULL),
		(0714, 5, 'longitud', 'longitud', NULL, true, '{"position": 14, "editable": false}', NULL),
		(0715, 5, 'ext_entity_id', NULL, NULL, false, '{ "mappableFieldId": true, "tableVisible": false, "formVisible": false, "searchVisible": false }', NULL),
		
		(0801, 6, 'id', 'LBL_EXT_ENTITY_WAZE_COLUMN_ID', NULL, true, '{"position": 1, "editable": false, "refName": true}', NULL),
		(0802, 6, 'circulacion', 'LBL_EXT_ENTITY_WAZE_COLUMN_CIRCULATION', NULL, true, '{"position": 2, "editable": false}', NULL),
		(0803, 6, 'calle', 'LBL_EXT_ENTITY_WAZE_COLUMN_ROAD', NULL, true, '{"position": 3, "editable": false}', NULL),
		(0804, 6, 'ciudad', 'LBL_EXT_ENTITY_WAZE_COLUMN_CITY', NULL, true, '{"position": 4, "editable": false}', NULL),
		(0805, 6, 'pais', 'LBL_EXT_ENTITY_WAZE_COLUMN_COUNTRY', NULL, true, '{"position": 5, "editable": false}', NULL),
		(0806, 6, 'fecha_publicacion', 'LBL_EXT_ENTITY_WAZE_COLUMN_PUBLICATION_DATE', NULL, true, '{"position": 6, "editable": false}', NULL),
		(0807, 6, 'velocidad_km_h', 'LBL_EXT_ENTITY_WAZE_COLUMN_SPEED', NULL, true, '{"position": 7, "editable": false}', NULL),
		(0808, 6, 'distancia_m', 'LBL_EXT_ENTITY_WAZE_COLUMN_DISTANCE', NULL, true, '{"position": 8, "editable": false}', NULL),
		(0809, 6, 'retraso_s', 'LBL_EXT_ENTITY_WAZE_COLUMN_DELAY', NULL, true, '{"position": 9, "editable": false}', NULL),
		(0810, 6, 'comienzo', 'LBL_EXT_ENTITY_WAZE_COLUMN_START', NULL, true, '{"position": 10, "editable": false}', NULL),
		(0811, 6, 'fin', 'LBL_EXT_ENTITY_WAZE_COLUMN_END', NULL, true, '{"position": 11, "editable": false}', NULL),
		(0812, 6, 'estado', 'LBL_EXT_ENTITY_WAZE_COLUMN_STATE', NULL, true, '{"position": 12, "editable": false}', NULL),
		(0813, 6, 'fecha_finalizacion', 'fecha_finalizacion', NULL, true, '{"position": 13, "editable": false}', NULL),
		(0814, 6, 'latitud', 'latitud', NULL, true, '{"position": 14, "editable": false}', NULL),
		(0815, 6, 'longitud', 'longitud', NULL, true, '{"position": 15, "editable": false}', NULL),
		(0816, 6, 'ext_entity_id', NULL, NULL, false, '{ "mappableFieldId": true, "tableVisible": false, "formVisible": false, "searchVisible": false }', NULL),
        (0901, 7, 'id', 'ID', 'Identificador interno', false, '{"position": 1, "editable": false, "refName": true}', NULL),
        (0902, 7, 'fecha_inicio', 'Fecha de inicio', 'Fecha de inicio de la incidencia', false, '{"position": 2, "editable": false}', NULL),
        (0903, 7, 'tipo_evento', 'Tipo de evento', 'Tipo de incidencia recibida', false, '{"position": 3, "editable": false}', NULL),
        (0904, 7, 'titulo', 'Título', 'Nombre resumido de la incidencia', false, '{"position": 4, "editable": false}', NULL),
        (0905, 7, 'carretera', 'Carretera', 'Carretera afectada', false, '{"position": 5, "editable": false}', NULL),
        (0906, 7, 'localizacion', 'Localización', 'Descripción de la localización', false, '{"position": 6, "editable": false}', NULL),
        (0907, 7, 'afecciones', 'Afecciones', 'Afecciones comunicadas', false, '{"position": 7, "editable": false}', NULL),
        (0908, 7, 'pk_inicio', 'PK inicio', 'Punto kilométrico inicial', false, '{"position": 8, "editable": false}', NULL),
        (0909, 7, 'metros_inicio', 'Metros inicio', 'Metros del punto kilométrico inicial', false, '{"position": 9, "editable": false}', NULL),
        (0910, 7, 'sentido_inicio', 'Sentido inicio', 'Sentido en el punto inicial', false, '{"position": 10, "editable": false}', NULL),
        (0911, 7, 'pk_fin', 'PK fin', 'Punto kilométrico final', false, '{"position": 11, "editable": false}', NULL),
        (0912, 7, 'metros_fin', 'Metros fin', 'Metros del punto kilométrico final', false, '{"position": 12, "editable": false}', NULL),
        (0913, 7, 'sentido_fin', 'Sentido fin', 'Sentido en el punto final', false, '{"position": 13, "editable": false}', NULL),
        (0914, 7, 'estado', 'Estado', 'Estado actual', false, '{"position": 14, "editable": false}', NULL),
        (0915, 7, 'fecha_actualizacion', 'Fecha de actualización', 'Última actualización recibida', false, '{"position": 15, "editable": false}', NULL),
        (0916, 7, 'latitud', 'Latitud', 'Latitud del inicio', false, '{"position": 16, "editable": false}', NULL),
        (0917, 7, 'longitud', 'Longitud', 'Longitud del inicio', false, '{"position": 17, "editable": false}', NULL),
        (0918, 7, 'ext_entity_id', NULL, NULL, false, '{ "mappableFieldId": true, "tableVisible": false, "formVisible": false, "searchVisible": false }', NULL));
  END IF;
END $$;
