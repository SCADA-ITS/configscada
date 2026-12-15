INSERT INTO conf.elements (element_type_id, element_subtype_id, element_id, location_id, alias, description, enabled, visible, alert, alarm_count, created_at, updated_at) VALUES
(21, NULL, 1, 10021, 'OPA01', 'Opacímetro + CO · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(21, NULL, 2, 20021, 'OPA02', 'Opacímetro + CO · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO conf.element_values (element_type_id, element_type_param_id, param_type_id, element_id, value, enabled, visible, created_at, updated_at) VALUES
(21, 1, 1, 1, 'Vicotec', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(21, 2, 1, 1, '414', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(21, 1, 1, 2, 'Vicotec', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(21, 2, 1, 2, '414', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
