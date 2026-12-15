INSERT INTO conf.elements (element_type_id, element_subtype_id, element_id, location_id, alias, description, enabled, visible, alert, alarm_count, created_at, updated_at) VALUES
(51, NULL, 1, 10051, 'ETD-1', 'ETD · Existente · DGT', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(51, NULL, 2, 20051, 'ETD-2', 'ETD · Existente · DGT', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO conf.element_values (element_type_id, element_type_param_id, param_type_id, element_id, value, enabled, visible, created_at, updated_at) VALUES
(51, 1, 1, 1, 'EYP SCAP', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(51, 2, 1, 1, 'ETD 2K4', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(51, 1, 1, 2, 'EYP SCAP', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(51, 2, 1, 2, 'ETD 2K4', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
