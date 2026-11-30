-- Estado de prueba exclusivo de la maqueta Navarra
INSERT INTO master.transit_states
    (transit_state_id, transit_state_code, alias, description, label_alias, label_description,
     user_transit_enable, enabled, visible, created_at, updated_at)
VALUES
    (13, 'EP', 'Test state', 'Test state',
     'LBL_TRANSIT_STATE_TEST', 'LBL_TRANSIT_STATE_TEST_DESC',
     true, true, true, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);
