-- triger d'insertion de la table Historique_paiement lors de l'insertion d'un nouveau paiement
DELIMITER **
CREATE TRIGGER Enregistrement_historique_paiement
AFTER INSERT ON Paiement
FOR EACH ROW
BEGIN
    INSERT INTO Historique_paiement (id_paiement, id_reservation, montant, mode_paiement, statut, date_operation, employe)
    VALUES (NEW.id_paiement, NEW.id_reservation, NEW.montant, NEW.mode_paiement, NEW.statut, CURRENT_TIMESTAMP(), CURRENT_USER());
END**

-- triger d'insertion de la table Historique_paiement lors de la modification d'un paiement
DELIMITER //
CREATE TRIGGER Maj_historique_paiement 
AFTER UPDATE ON Paiement
FOR EACH ROW
BEGIN
    INSERT INTO Historique_paiement (id_paiement, id_reservation, montant, mode_paiement, statut, date_operation, employe)
    VALUES (NEW.id_paiement, NEW.id_reservation, NEW.montant, NEW.mode_paiement, NEW.statut, CURRENT_TIMESTAMP(), CURRENT_USER());              
END//