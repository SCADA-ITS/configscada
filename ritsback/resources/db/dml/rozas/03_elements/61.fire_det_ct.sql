INSERT INTO conf.elements (element_type_id, element_subtype_id, element_id, location_id, alias, description, enabled, visible, alert, alarm_count, created_at, updated_at) VALUES
(61, NULL, 1, 10061, 'CTINC', 'Central fibroláser · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO conf.element_values (element_type_id, element_type_param_id, param_type_id, element_id, value, enabled, visible, created_at, updated_at) VALUES
(61, 1, 1, 1, 'Jandei', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(61, 2, 1, 1, 'Serie 4000', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
