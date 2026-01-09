-- Insérer une seule place
DELIMITER $$
CREATE PROCEDURE inserer_place (
    IN id_event INT,
    IN N_place INT,
    IN place_type VARCHAR(20)
)
 BEGIN
    -- variables necessaires
    DECLARE salle INT;
    DECLARE N_rangee INT;

    -- Récupérer le numéro de la salle de l'événement
    SELECT id_salle INTO salle
    FROM Evenement E
    WHERE E.id_event = id_event;

    -- Calculer le numéro de la rangée
    SET N_rangee = rangee_place (N_place,salle) ;

    -- Insérer la place
    INSERT INTO Place (num_place, num_rangee, id_salle, type_place,id_event)
    VALUES (N_place, N_rangee, salle, place_type,id_event);
END$$



-- Insérer plusieurs places

DELIMITER $$
CREATE PROCEDURE inserer_N_places (
    IN p_id_client INT,
    IN p_id_event INT,
    IN Nombre_place INT,
    IN Num_debut_place INT,
    IN place_type VARCHAR(20)
)
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE n INT;

    SET n = Num_debut_place;

    -- Boucle d'insertion
    WHILE i <= Nombre_place DO
        CALL inserer_place(p_id_event, n, place_type) ;
        SET n = n + 1;
        SET i = i + 1;
    END WHILE;
END$$