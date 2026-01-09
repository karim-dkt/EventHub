/*
    Procédure qui met à jour les statistiques de vente de places
    pour un événement donné en fonction du type de place et du nombre de places vendues. PAR DÉFAUT, UNE SEULE PLACE
*/
DELIMITER **
CREATE PROCEDURE maj_statistiques (
    IN p_id_event INT,
    IN p_type_place VARCHAR(20)
)
BEGIN
    IF p_type_place = 'Standard' THEN
        UPDATE Statistique_evenement
        SET standard_vendue = standard_vendue + 1
        WHERE id_event = p_id_event;
    ELSEIF p_type_place = 'VIP' THEN
        UPDATE Statistique_evenement
        SET vip_vendue = vip_vendue + 1
        WHERE id_event = p_id_event;
    ELSEIF p_type_place = 'Balcon' THEN
        UPDATE Statistique_evenement
        SET balcon_vendue = balcon_vendue + 1
        WHERE id_event = p_id_event;
    END IF;
END**


/*
    Procédure qui met à jour les statistiques de vente de places
    pour un événement donné en fonction du type de place et du nombre de places vendues.
*/
DELIMITER $$
CREATE PROCEDURE maj_N_statistiques (
    IN p_id_event INT,
    IN p_nombre_places INT,
    IN p_type_place VARCHAR(20)
)
BEGIN
    IF p_type_place = 'Standard' THEN
        UPDATE Statistique_evenement
        SET standard_vendue = standard_vendue + p_nombre_places
        WHERE id_event = p_id_event;
    ELSEIF p_type_place = 'VIP' THEN
        UPDATE Statistique_evenement
        SET vip_vendue = vip_vendue + p_nombre_places
        WHERE id_event = p_id_event;
    ELSEIF p_type_place = 'Balcon' THEN
        UPDATE Statistique_evenement
        SET balcon_vendue = balcon_vendue + p_nombre_places
        WHERE id_event = p_id_event;
    END IF;
END$$
