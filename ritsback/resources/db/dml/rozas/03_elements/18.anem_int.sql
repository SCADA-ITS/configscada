INSERT INTO conf.elements (element_type_id, element_subtype_id, element_id, location_id, alias, description, enabled, visible, alert, alarm_count, created_at, updated_at) VALUES
(18, NULL, 1, 10018, 'ANM01', 'Anemómetro · Interior · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(18, NULL, 2, 20018, 'ANM02', 'Anemómetro · Interior · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(18, NULL, 3, 30018, 'ANM03', 'Anemómetro · Interior · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO conf.element_values (element_type_id, element_type_param_id, param_type_id, element_id, value, enabled, visible, created_at, updated_at) VALUES
(18, 1, 1, 1, 'Lambrecht', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(18, 2, 1, 1, 'WL1468', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(18, 1, 1, 2, 'Lambrecht', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(18, 2, 1, 2, 'WL1468', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(18, 1, 1, 3, 'Lambrecht', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(18, 2, 1, 3, 'WL1468', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
