/*
    Fonction qui retourne le numero de la premiere place contigue disponible
    pour un evenement donne, un nombre de places et un type de place.
    Retourne 0 si aucune place n'est disponible.
*/
DELIMITER $$
CREATE FUNCTION Place_contigue_disponible(
    ide_event INT,
    nombre_places INT,
    type_de_place VARCHAR(20)
)   
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_id_salle INT;
    DECLARE nb_total_places INT;
    DECLARE num_debut INT DEFAULT 1;

    -- Récupérer l'id de la salle
    SELECT id_salle
    INTO v_id_salle
    FROM Evenement
    WHERE id_event = ide_event;

    -- Récupérer le nombre total de places dans la salle
    SELECT nb_place_vip + nb_place_standard + nb_place_balcon
    INTO nb_total_places
    FROM Salle
    WHERE id_salle = v_id_salle;

    -- Boucle pour tester chaque bloc possible
    WHILE num_debut <= nb_total_places - nombre_places + 1 DO
        IF Place_disponible_multiple(ide_event, nombre_places, type_de_place, num_debut) = 1 THEN
            RETURN num_debut; -- bloc trouvé
        END IF;
        SET num_debut = num_debut + 1;
    END WHILE;

    RETURN 0; -- aucun bloc disponible
END$$
