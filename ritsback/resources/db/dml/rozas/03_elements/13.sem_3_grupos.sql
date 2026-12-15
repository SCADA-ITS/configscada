INSERT INTO conf.elements (element_type_id, element_subtype_id, element_id, location_id, alias, description, enabled, visible, alert, alarm_count, created_at, updated_at) VALUES
(13, 2, 1, 10013, 'SMF01', 'Semáforo · RAV · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(13, 1, 2, 20013, 'SMF02', 'Semáforo · RAV · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(13, 1, 3, 30013, 'SMF03', 'Semáforo · RAV · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(13, 1, 4, 40013, 'SMF04', 'Semáforo · RAV · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(13, 1, 5, 50013, 'SMF05', 'Semáforo · RAV · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(13, 2, 6, 60013, 'SMF06', 'Semáforo · RAV · Existente · Modbus', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO conf.element_values (element_type_id, element_type_param_id, param_type_id, element_id, value, enabled, visible, created_at, updated_at) VALUES
(13, 1, 1, 1, 'Alitrafic', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(13, 1, 1, 2, 'Alitrafic', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(13, 1, 1, 3, 'Alitrafic', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(13, 1, 1, 4, 'Alitrafic', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(13, 1, 1, 5, 'Alitrafic', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(13, 1, 1, 6, 'Alitrafic', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
