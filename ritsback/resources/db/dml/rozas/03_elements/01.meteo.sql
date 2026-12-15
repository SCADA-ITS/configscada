INSERT INTO conf.elements (element_type_id, element_subtype_id, element_id, location_id, alias, description, enabled, visible, alert, alarm_count, created_at, updated_at) VALUES
(1, 3, 1, 10001, 'MET', 'Estación meteorológica · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO conf.element_values (element_type_id, element_type_param_id, param_type_id, element_id, value, enabled, visible, created_at, updated_at) VALUES
(1, 1, 1, 1, 'RM YOUNG', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(1, 2, 1, 1, '03002-5', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
