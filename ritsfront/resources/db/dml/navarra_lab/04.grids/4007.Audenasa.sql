INSERT INTO ui.grids(id, adapter_id, "label", enabled, visible) VALUES
(4007, 2, 'LBL_EXT_ENTITY_AUDENASA', true, true);

INSERT INTO ui.grid_fields(id, grid_id, grid_field_data_type_id, "position", required, parameterized, extended, filtered, "label", label_tooltip, source_field, is_pk, is_epoch_milli, align, needs_translation, grouping_summary, width_px, grid_field_group_operation_id, enabled, visible, adjust, header_vertical, fixed_column, replacement_function) VALUES
(014007, 4007, 2, 1, true, false, false, false, 'ID', 'ID', 'id', true, false, null, false, false, 80, NULL, true, false, false, false, false, NULL),
(024007, 4007, 4, 2, true, false, false, true, 'Fecha de inicio', 'Fecha de inicio', 'fecha_inicio', false, true, null, false, false, 175, NULL, true, true, false, false, false, NULL),
(034007, 4007, 1, 3, true, false, false, true, 'Tipo de evento', 'Tipo de evento', 'tipo_evento', false, false, null, false, false, 140, NULL, true, true, false, false, false, NULL),
(044007, 4007, 1, 4, true, false, false, true, 'Título', 'Título', 'titulo', false, false, null, false, false, 190, NULL, true, true, false, false, false, NULL),
(054007, 4007, 1, 5, true, false, false, true, 'Carretera', 'Carretera', 'carretera', false, false, null, false, false, 110, NULL, true, true, false, false, false, NULL),
(064007, 4007, 1, 6, true, false, false, true, 'Localización', 'Localización', 'localizacion', false, false, null, false, false, 240, NULL, true, true, false, false, false, NULL),
(074007, 4007, 1, 7, true, false, false, true, 'Afecciones', 'Afecciones', 'afecciones', false, false, null, false, false, 220, NULL, true, true, false, false, false, NULL),
(084007, 4007, 1, 8, true, false, false, true, 'PK inicio', 'PK inicio', 'pk_inicio', false, false, null, false, false, 90, NULL, true, true, false, false, false, NULL),
(094007, 4007, 1, 9, true, false, false, true, 'Metros inicio', 'Metros inicio', 'metros_inicio', false, false, null, false, false, 100, NULL, true, true, false, false, false, NULL),
(104007, 4007, 1, 10, true, false, false, true, 'Sentido inicio', 'Sentido inicio', 'sentido_inicio', false, false, null, false, false, 120, NULL, true, true, false, false, false, NULL),
(114007, 4007, 1, 11, true, false, false, true, 'PK fin', 'PK fin', 'pk_fin', false, false, null, false, false, 90, NULL, true, true, false, false, false, NULL),
(124007, 4007, 1, 12, true, false, false, true, 'Metros fin', 'Metros fin', 'metros_fin', false, false, null, false, false, 100, NULL, true, true, false, false, false, NULL),
(134007, 4007, 1, 13, true, false, false, true, 'Sentido fin', 'Sentido fin', 'sentido_fin', false, false, null, false, false, 120, NULL, true, true, false, false, false, NULL),
(144007, 4007, 1, 14, true, false, false, true, 'Estado', 'Estado', 'estado', false, false, null, false, false, 100, NULL, true, true, false, false, false, NULL),
(154007, 4007, 4, 15, true, false, false, true, 'Fecha actualización', 'Fecha actualización', 'fecha_actualizacion', false, true, null, false, false, 175, NULL, true, true, false, false, false, NULL),
(164007, 4007, 1, 16, true, false, true, true, 'Latitud', 'Latitud', 'latitud', false, false, null, false, false, 120, NULL, true, true, false, false, false, NULL),
(174007, 4007, 1, 17, true, false, true, true, 'Longitud', 'Longitud', 'longitud', false, false, null, false, false, 120, NULL, true, true, false, false, false, NULL);
