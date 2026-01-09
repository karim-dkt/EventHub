-- FONCTION POUR ENREGISTRER LA RÉSERVATION D'UNE SEULE PLACE
DELIMITER //
CREATE FUNCTION inserer_reservation (
    p_id_client INT,
    p_id_event INT,
    p_N_place INT,
    p_place_type VARCHAR(20)
)
RETURNS INT
DETERMINISTIC
BEGIN
    INSERT INTO Reservation (num_place, type_place, id_client, id_event)
    VALUES (p_N_place, p_place_type, p_id_client, p_id_event);
    RETURN LAST_INSERT_ID();
END//


-- FUNCTION POUR ENREGISTRER UNE RESERVATION DE PLUSIEURS PLACES
DELIMITER $$
CREATE FUNCTION inserer_N_reservation (
    p_id_client INT,
    p_id_event INT,
    p_N_place INT,       -- numéro de la place
    p_N_place_res INT,   -- nombre de places réservées
    p_place_type VARCHAR(20)
)
RETURNS INT
DETERMINISTIC
MODIFIES SQL DATA
BEGIN
    INSERT INTO Reservation (num_place, nb_place_res, type_place, id_client, id_event)
    VALUES (p_N_place, p_N_place_res, p_place_type, p_id_client, p_id_event);
    
    RETURN LAST_INSERT_ID();
END$$