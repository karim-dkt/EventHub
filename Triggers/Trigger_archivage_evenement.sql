DELIMITER $$
CREATE TRIGGER Enregistrement_evenement_archive 
AFTER INSERT ON Evenement
FOR EACH ROW
BEGIN
    INSERT INTO Evenement_Archive(id_archive, titre_event, description_event, categorie_event, date_event, lieu_event, prix_standard, prix_vip, prix_balcon , id_salle)
    VALUES (NEW.id_event, NEW.titre_event, NEW.description_event, NEW.categorie_event, NEW.date_event, NEW.lieu_event, NEW.prix_standard, NEW.prix_vip, NEW.prix_balcon, NEW.id_salle);
END$$