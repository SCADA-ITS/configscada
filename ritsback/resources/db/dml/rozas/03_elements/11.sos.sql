INSERT INTO conf.elements (element_type_id, element_subtype_id, element_id, location_id, alias, description, enabled, visible, alert, alarm_count, created_at, updated_at) VALUES
(11, 2, 1, 10011, 'SOS01', 'Poste SOS · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(11, 2, 2, 20011, 'SOS02', 'Poste SOS · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(11, 2, 3, 30011, 'SOS03', 'Poste SOS · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(11, 2, 4, 40011, 'SOS04', 'Poste SOS · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(11, 2, 5, 50011, 'SOS01''', 'Poste SOS · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(11, 2, 6, 60011, 'SOS02''', 'Poste SOS · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(11, 2, 7, 70011, 'SOS03''', 'Poste SOS · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(11, 2, 8, 80011, 'SOS04''', 'Poste SOS · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO conf.element_values (element_type_id, element_type_param_id, param_type_id, element_id, value, enabled, visible, created_at, updated_at) VALUES
(11, 1, 1, 1, 'Himel', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(11, 1, 1, 2, 'Himel', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(11, 1, 1, 3, 'Himel', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(11, 1, 1, 4, 'Himel', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(11, 1, 1, 5, 'Himel', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(11, 1, 1, 6, 'Himel', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(11, 1, 1, 7, 'Himel', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(11, 1, 1, 8, 'Himel', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
