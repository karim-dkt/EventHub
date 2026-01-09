/*
  Procedure permettant de libérer les places réservées lors d'une annulation de réservation
*/
DELIMITER //
CREATE PROCEDURE Liberer_place_reservation_multiple (
    IN p_num_place INT,
    IN p_id_event INT,
    IN p_nombres_place INT
)
BEGIN
    DECLARE compteur INT DEFAULT 0;
    
   
    WHILE compteur < p_nombres_place DO
        
        
        DELETE FROM Place
        WHERE num_place = (p_num_place + compteur) 
          AND id_event = p_id_event;
          
        SET compteur = compteur + 1;
        
    END WHILE;
    
END//
