drop trigger if exists before_insert_evenement ;
DELIMITER //
CREATE TRIGGER before_insert_evenement
BEFORE INSERT ON Evenement
FOR EACH ROW
BEGIN
  DECLARE place_vip INT;
  DECLARE place_balcon INT;

  SELECT nb_place_vip, nb_place_balcon 
  INTO place_vip, place_balcon 
  FROM Salle 
  WHERE id_salle = NEW.id_salle;

  IF NEW.prix_vip IS NULL AND place_vip <> 0 THEN
      SIGNAL SQLSTATE '45000' 
      SET MESSAGE_TEXT = "Cette salle possède des places VIP, veuillez renseigner le prix de ces places";
  END IF;

  IF NEW.prix_balcon IS NULL AND place_balcon <> 0 THEN
      SIGNAL SQLSTATE '45000' 
      SET MESSAGE_TEXT = "Cette salle possède des places Balcon, veuillez renseigner le prix de ces places";
  END IF;

END //