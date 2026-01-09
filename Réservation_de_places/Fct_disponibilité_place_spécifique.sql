-- Vérifier la disponibilité d'une seule place
DELIMITER $$
CREATE FUNCTION Place_disponible_simple(
    ide_event INT,
    type_de_place VARCHAR(20),
    numero_place INT
)
RETURNS INT
DETERMINISTIC 
BEGIN
    DECLARE nbplace_dispo INT DEFAULT 0;
    DECLARE place_reservee INT DEFAULT 0;

    IF type_de_place = 'standard' THEN

        SELECT sa.nb_place_standard - se.standard_vendue
        INTO nbplace_dispo
        FROM Evenement e
        JOIN Salle sa ON e.id_salle = sa.id_salle
        JOIN Statistique_evenement se ON e.id_event = se.id_event
        WHERE e.id_event = ide_event;

    ELSEIF type_de_place = 'vip' THEN

        SELECT sa.nb_place_vip - se.vip_vendue
        INTO nbplace_dispo
        FROM Evenement e
        JOIN Salle sa ON e.id_salle = sa.id_salle
        JOIN Statistique_evenement se ON e.id_event = se.id_event
        WHERE e.id_event = ide_event;

    ELSEIF type_de_place = 'balcon' THEN

        SELECT sa.nb_place_balcon - se.balcon_vendue
        INTO nbplace_dispo
        FROM Evenement e
        JOIN Salle sa ON e.id_salle = sa.id_salle
        JOIN Statistique_evenement se ON e.id_event = se.id_event
        WHERE e.id_event = ide_event;

    ELSE
        RETURN 1; -- type invalide
    END IF;

    /* Plus de places disponibles pour ce type */
    IF nbplace_dispo <= 0 THEN
        RETURN 1;
    END IF;

    /* Vérifier si la place précise est déjà réservée */
    SELECT COUNT(*)
    INTO place_reservee
    FROM Place P
    WHERE P.id_event = ide_event
      AND num_place = numero_place
      AND P.type_place = type_de_place;

    IF place_reservee > 0 THEN
        RETURN 2;
    END IF;

    /* Tout est OK */
    RETURN 0;
END$$
DELIMITER ;






-- verifier la disponibilité de plusieurs places contigues

DELIMITER $$
CREATE FUNCTION Place_disponible_multiple(
    ide_event INT,
    nombre_places INT ,
    type_de_place VARCHAR(20),
    numero_place INT
)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_id_salle INT;
    DECLARE num_rangee INT;
    DECLARE v_count INT DEFAULT 1;
    
    -- Utilisation correcte du paramètre ide_event
    SELECT id_salle INTO v_id_salle FROM Evenement E WHERE E.id_event = ide_event; 
    
    SET num_rangee= rangee_place(numero_place,v_id_salle);
    
    WHILE v_count <= nombre_places DO
        -- Correction de l'appel : id_event remplacé par ide_event
        IF Place_disponible_simple(ide_event, type_de_place, numero_place + v_count - 1) <> 0 OR rangee_place(numero_place + v_count-1,v_id_salle)<>num_rangee THEN
            RETURN  0;
        END IF;
        SET v_count = v_count + 1;
    END WHILE;
    RETURN 1 ;
END$$
DELIMITER ;
