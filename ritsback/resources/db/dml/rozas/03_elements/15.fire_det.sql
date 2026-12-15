INSERT INTO conf.elements (element_type_id, element_subtype_id, element_id, location_id, alias, description, enabled, visible, alert, alarm_count, created_at, updated_at) VALUES
(15, NULL, 1, 10015, 'WIRES', 'Fibroláser · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(15, NULL, 2, 20015, 'WIREN', 'Fibroláser · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO conf.element_values (element_type_id, element_type_param_id, param_type_id, element_id, value, enabled, visible, created_at, updated_at) VALUES
(15, 1, 1, 1, 'Protectowire', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(15, 2, 1, 1, 'PSHC-155-EPC-M', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(15, 1, 1, 2, 'Protectowire', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(15, 2, 1, 2, 'PSHC-155-EPC-M', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
