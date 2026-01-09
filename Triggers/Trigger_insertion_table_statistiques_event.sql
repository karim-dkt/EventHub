DROP TRIGGER IF EXISTS AI_event;
DELIMITER //
CREATE TRIGGER AI_event 
AFTER INSERT ON Evenement
FOR EACH ROW
BEGIN
INSERT INTO Statistique_evenement ( id_event, standard_vendue, vip_vendue, balcon_vendue)
VALUES (NEW.id_event, 0, 0, 0 ) ;
END//
