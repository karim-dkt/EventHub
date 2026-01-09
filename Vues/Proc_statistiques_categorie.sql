DELIMITER $$

CREATE PROCEDURE Statistique_par_categorie(IN se_categorie VARCHAR(30))
BEGIN
    SELECT 
        e.categorie_event AS `Catégorie`,

        SUM(se.standard_vendue) AS `Billets standards vendus`,
        SUM(se.vip_vendue) AS `Billets VIP vendus`,
        SUM(se.balcon_vendue) AS `Billets balcons vendus`,

        SUM(sa.nb_place_standard) AS `Capacité standard`,
        SUM(sa.nb_place_vip) AS `Capacité VIP`,
        SUM(sa.nb_place_balcon) AS `Capacité balcon`,

        ROUND(
            (SUM(se.standard_vendue + se.vip_vendue + se.balcon_vendue) /
             SUM(sa.capacite_max)) * 100, 2
        ) AS `Taux d'occupation (%)`,

        SUM(
            se.standard_vendue * e.prix_standard +
            se.vip_vendue * e.prix_vip +
            se.balcon_vendue * e.prix_balcon
        ) AS `Chiffre d'affaires`

    FROM Evenement e
    JOIN Salle sa ON e.id_salle = sa.id_salle
    JOIN Statistique_evenement se ON e.id_event = se.id_event
    WHERE e.categorie_event = se_categorie
    GROUP BY e.categorie_event;
END$$

DELIMITER ;
