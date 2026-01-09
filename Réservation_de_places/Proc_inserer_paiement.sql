
DELIMITER **
CREATE PROCEDURE inserer_paiement (
    IN p_montant DECIMAL(10,2),
    IN p_mode_paiement VARCHAR(20)
)
BEGIN
    DECLARE p_id_reservation INT; 
-- recuperer la derniere reservation inseree 
    SET p_id_reservation = (select MAX(id_reservation) from Reservation);
    INSERT INTO Paiement (id_reservation, montant, mode_paiement,employe)
    VALUES (p_id_reservation, p_montant, p_mode_paiement,CURRENT_USER());
END**
