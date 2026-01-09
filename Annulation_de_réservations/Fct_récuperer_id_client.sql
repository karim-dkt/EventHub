/* Fonction pour recuperer l'id_client a partir de son email
  Parametres:
    r_email : email du client

  Valeur de retour:
    identifiant du client
*/

DELIMITER //
CREATE FUNCTION Recuperer_id_client(r_email VARCHAR(50))
RETURNS INT
DETERMINISTIC
BEGIN
   DECLARE v_id_client INT DEFAULT 0;

   SELECT id_client
   INTO v_id_client
   FROM Clients
   WHERE email = r_email
   LIMIT 1;

   RETURN v_id_client; 
END//