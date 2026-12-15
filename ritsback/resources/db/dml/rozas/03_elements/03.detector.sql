INSERT INTO conf.elements (element_type_id, element_subtype_id, element_id, location_id, alias, description, enabled, visible, alert, alarm_count, created_at, updated_at) VALUES
(3, NULL, 1, 10003, 'DET-1', 'Detector espiras · Existente · DGT', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(3, NULL, 2, 20003, 'DET-2', 'Detector espiras · Existente · DGT', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(3, NULL, 3, 30003, 'DET-3', 'Detector espiras · Existente · DGT', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(3, NULL, 4, 40003, 'DET-4', 'Detector espiras · Existente · DGT', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO conf.element_values (element_type_id, element_type_param_id, param_type_id, element_id, value, enabled, visible, created_at, updated_at) VALUES
(3, 2, 1, 1, '1', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(3, 2, 1, 2, '1', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(3, 2, 1, 3, '2', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(3, 2, 1, 4, '2', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
