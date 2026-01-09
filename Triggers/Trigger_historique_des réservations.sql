-- trigger d'insertion de la table Historique_reservation lors de l'insertion d'une nouvelle reservation
DELIMITER $$
CREATE TRIGGER Enregistrement_historique_reservation 
AFTER INSERT ON Reservation
FOR EACH ROW
BEGIN
    INSERT INTO Historique_reservation (id_reservation, nb_place_res, num_place, type_place, statut, id_client, id_event, date_operation)
    VALUES (NEW.id_reservation, NEW.nb_place_res, NEW.num_place, NEW.type_place, NEW.statut, NEW.id_client, NEW.id_event, CURRENT_TIMESTAMP());
END$$

-- trigger d'insertion de la table Historique_reservation lors de la modification d'une reservation
DELIMITER **
CREATE TRIGGER Maj_historique_reservation 
AFTER UPDATE ON Reservation
FOR EACH ROW
BEGIN
    INSERT INTO Historique_reservation (id_reservation, nb_place_res, num_place, type_place, statut, id_client, id_event, date_operation)
    VALUES (NEW.id_reservation, NEW.nb_place_res, NEW.num_place, NEW.type_place, NEW.statut, NEW.id_client, NEW.id_event, CURRENT_TIMESTAMP());
END**  