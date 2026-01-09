/* Procedure pour mettre a jour les statistiques de l'evenement lors d'une annulation
  Parametres:
    p_id_event : identifiant de l'evenement
    p_type_place : type de la place annulee (standard, vip, balcon)
*/
DELIMITER $$
CREATE PROCEDURE MAJ_annulation_statistiques (
    IN p_id_event INT,
    IN p_type_place VARCHAR(20)
)
BEGIN
    IF p_type_place = 'Standard' THEN
        UPDATE Statistique_evenement
        SET standard_vendue = standard_vendue - 1
        WHERE id_event = p_id_event;
    ELSEIF p_type_place = 'VIP' THEN
        UPDATE Statistique_evenement
        SET vip_vendue = vip_vendue - 1
        WHERE id_event = p_id_event;
    ELSEIF p_type_place = 'Balcon' THEN
        UPDATE Statistique_evenement
        SET balcon_vendue = balcon_vendue - 1
        WHERE id_event = p_id_event;
    END IF;
END$$




-- procedure de mise à jour des statistiques d'un evenement après annulation de réservation
DELIMITER //
CREATE PROCEDURE MAJ_N_annulation_statistiques (
    IN p_id_event INT,
    IN nombre_places INT ,
    IN p_type_place VARCHAR(20)
)
BEGIN
    IF p_type_place = 'Standard' THEN
        UPDATE Statistique_evenement
        SET standard_vendue = standard_vendue - nombre_places
        WHERE id_event = p_id_event;
    ELSEIF p_type_place = 'VIP' THEN
        UPDATE Statistique_evenement
        SET vip_vendue = vip_vendue - nombre_places
        WHERE id_event = p_id_event;
    ELSEIF p_type_place = 'Balcon' THEN
        UPDATE Statistique_evenement
        SET balcon_vendue = balcon_vendue - nombre_places
        WHERE id_event = p_id_event;
    END IF;
END//