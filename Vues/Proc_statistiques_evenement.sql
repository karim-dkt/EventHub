DELIMITER $$
CREATE PROCEDURE Statistique_evenement_vue(IN se_id_event INT)
BEGIN
    CREATE OR REPLACE VIEW Informations_evenement_vue AS 
    SELECT 
        se.id_event AS `Id évènement`, 
        e.titre_event AS `Nom Évènement`,
        se.standard_vendue AS `Billets standards vendus`, 
        (sa.nb_place_standard - se.standard_vendue) AS `Billets standards restants`,
        se.vip_vendue AS `Billets VIP vendus`, 
        (sa.nb_place_vip - se.vip_vendue) AS `Billets vip restants`,
        se.balcon_vendue AS `Billets balcons vendus`, 
        (sa.nb_place_balcon - se.balcon_vendue) AS `Billets balcons restants`, 
        (se.balcon_vendue + se.vip_vendue + se.standard_vendue) / sa.capacite_max AS `Taux d'occupation`,
        (
            se.standard_vendue * e.prix_standard + 
            se.vip_vendue * e.prix_vip + 
            se.balcon_vendue * e.prix_balcon
        ) AS `Chiffre d'affaires`
    FROM Evenement e 
    JOIN Salle sa ON e.id_salle = sa.id_salle
    JOIN Statistique_evenement se ON e.id_event = se.id_event;

    SELECT * FROM Informations_evenement_vue
    WHERE `Id évènement` = se_id_event;
    
END$$
DELIMITER ;
