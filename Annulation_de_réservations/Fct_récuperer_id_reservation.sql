/* Fonction pour recuperer l'id_reservation a partir de l'email du client, de l'id_event et du num_place
  Parametres:
    r_email : email du client
    r_id_event : identifiant de l'evenement
    r_num_place : numero de la place

  Valeur de retour:
    identifiant de la reservation
*/
DROP FUNCTION IF EXISTS Recuperer_id_reservation;
DELIMITER  $$
CREATE FUNCTION Recuperer_id_reservation(r_email VARCHAR(50), r_id_event INT, r_num_place INT)
RETURNS INT
DETERMINISTIC
 BEGIN
   DECLARE v_id_reservation INT DEFAULT 0;
   DECLARE v_id_client INT;

   SET v_id_client = Recuperer_id_client(r_email);
  IF v_id_client = 0 THEN
      RETURN 0; -- client non trouve
   END IF;
   SELECT id_reservation
   INTO v_id_reservation
   FROM Reservation
   WHERE id_client = v_id_client 
     AND id_event = r_id_event 
     AND num_place = r_num_place
   LIMIT 1;

   RETURN v_id_reservation;
END$$