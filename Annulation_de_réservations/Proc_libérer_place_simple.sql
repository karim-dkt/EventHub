/* Procedure pour liberer une place lors de l'annulation d'une reservation
  Parametres:
    p_num_place : numero de la place a liberer
*/

DELIMITER //
CREATE PROCEDURE Liberer_place_reservation (
    IN p_num_place INT,
    IN p_id_event INT
)
BEGIN
    DELETE FROM Place
    WHERE num_place = p_num_place AND id_event = p_id_event ;
END//