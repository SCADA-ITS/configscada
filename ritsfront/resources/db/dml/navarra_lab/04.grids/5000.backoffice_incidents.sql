INSERT INTO ui.grids(id, adapter_id, "label", enabled, visible) VALUES
(5000, 2, 'LBL_INCIDENTS', true, true);

INSERT INTO ui.grid_fields(id, grid_id, grid_field_data_type_id, "position", required, parameterized, extended, filtered, "label", label_tooltip, source_field, is_pk, is_epoch_milli, align, needs_translation, grouping_summary, width_px, grid_field_group_operation_id, enabled, visible, adjust, header_vertical, fixed_column, replacement_function, precision_filter) VALUES
(500001, 5000, 2, 1, true, false, false, false, 'LBL_GRID_FIELD_ID', 'LBL_GRID_FIELD_ID', 'id', true, false, NULL, false, false, 50, NULL, true, false, NULL, NULL, NULL, NULL, NULL),
(500002, 5000, 2, 2, true, false, false, true, '', '', 'incident_report_id', false, false, NULL, false, false, 100, NULL, true, true, NULL, NULL, NULL, NULL, NULL),
(500003, 5000, 1, 3, true, false, false, false, 'tipo incidencia', 'tipo incidencia', 'incident_type', false, false, NULL, false, false, 150, NULL, true, true, NULL, NULL, NULL, NULL, NULL),
(500018, 5000, 1, 4, true, false, false, true, 'alias', 'alias', 'incident_report_alias', false, false, NULL, false, false, 200, NULL, true, true, NULL, NULL, NULL, NULL, NULL),
(500004, 5000, 1, 5, true, false, false, true, 'descripción', 'descripción', 'incident_sub_type', false, false, NULL, false, false, 150, NULL, true, true, NULL, NULL, NULL, NULL, NULL),
(500005, 5000, 1, 6, true, false, false, true, 'nivel', 'nivel', 'level', false, false, NULL, false, false, 150, NULL, true, true, NULL, NULL, NULL, NULL, NULL),
(500006, 5000, 1, 7, true, false, false, true, 'tramo', 'tramo', 'stretch', false, false, NULL, false, false, 150, NULL, true, true, NULL, NULL, NULL, NULL, NULL),
(500007, 5000, 1, 8, true, false, false, true, 'localización', 'localización', 'location', false, false, NULL, false, false, 150, NULL, true, true, NULL, NULL, NULL, NULL, NULL),
(500008, 5000, 1, 9, true, false, false, true, 'latitud', 'latitud', 'lat', false, false, NULL, false, false, 150, NULL, true, true, NULL, NULL, NULL, NULL, NULL),
(500009, 5000, 1, 10, true, false, false, true, 'longitud', 'longitud', 'lon', false, false, NULL, false, false, 150, NULL, true, true, NULL, NULL, NULL, NULL, NULL),
(500010, 5000, 1, 11, true, false, false, true, 'comentarios', 'comentarios', 'comment', false, false, NULL, false, false, 150, NULL, true, true, NULL, NULL, NULL, NULL, NULL),
(500011, 5000, 4, 12, true, false, false, true, 'inicio', 'inicio', 'created_at', false, true, NULL, false, false, 200, NULL, true, true, NULL, NULL, NULL, NULL, NULL),
(500012, 5000, 4, 13, true, false, false, true, 'final', 'final', 'finish_at', false, true, NULL, false, false, 200, NULL, true, true, NULL, NULL, NULL, NULL, NULL),
(500015, 5000, 1, 14, true, false, false, true, 'victimas', 'victimas', 'deceassed', false, false, NULL, false, false, 75, NULL, true, true, NULL, NULL, NULL, NULL, NULL),
(500016, 5000, 1, 15, true, false, false, true, 'nº víctimas mortales', 'nº víctimas mortales', 'num_decesseased', false, false, NULL, false, false, 200, NULL, true, true, NULL, NULL, NULL, NULL, NULL),
(500017, 5000, 1, 16, true, false, false, true, 'afección máxima', 'afección máxima', 'max_affection', false, false, NULL, false, false, 150, NULL, true, true, NULL, NULL, NULL, NULL, NULL);

INSERT INTO ui.grid_option_values(grid_id, grid_option_id, value) VALUES
(5000, 1, 'true'),
(5000, 2, 'true'),
(5000, 7, 'false'),
(5000, 8, 'true'),
(5000, 9, 'false'),
(5000, 10, 'true'),
(5000, 11, 'true'),
(5000, 12, 'true'),
(5000, 13, 'true'),
(5000, 14, 'false'),
(5000, 15, 'false'),
(5000, 17, 'true'),
(5000, 21, 'custom'),
(5000, 25, 'true'),
(5000, 26, 'true');



