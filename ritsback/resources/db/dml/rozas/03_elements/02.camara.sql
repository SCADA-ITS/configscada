INSERT INTO conf.elements (element_type_id, element_subtype_id, element_id, location_id, alias, description, enabled, visible, alert, alarm_count, created_at, updated_at) VALUES
(2, 3, 1, 10002, 'CTV01', 'Cámara · Móvil · Existente · Analógico', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 1, 2, 20002, 'CTV02', 'Cámara · Fija · Existente · Analógico', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 1, 3, 30002, 'CTV03', 'Cámara · Fija · Existente · Analógico', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 1, 4, 40002, 'CTV04', 'Cámara · Fija · Existente · Analógico', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 1, 5, 50002, 'CTV05', 'Cámara · Fija · Existente · Analógico', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 1, 6, 60002, 'CTV06', 'Cámara · Fija · Existente · Analógico', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 3, 7, 70002, 'CTV07', 'Cámara · Móvil · Existente · Analógico', true, true, false, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

INSERT INTO conf.element_values (element_type_id, element_type_param_id, param_type_id, element_id, value, enabled, visible, created_at, updated_at) VALUES
(2, 1, 1, 1, 'Plettac', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 2, 1, 1, 'FAC741', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 1, 1, 2, 'Plettac', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 2, 1, 2, 'FAC741', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 1, 1, 3, 'Plettac', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 2, 1, 3, 'FAC741', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 1, 1, 4, 'Plettac', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 2, 1, 4, 'FAC741', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 1, 1, 5, 'Plettac', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 2, 1, 5, 'FAC741', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 1, 1, 6, 'Plettac', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 2, 1, 6, 'FAC741', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 1, 1, 7, 'Plettac', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
(2, 2, 1, 7, 'FAC741', true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
