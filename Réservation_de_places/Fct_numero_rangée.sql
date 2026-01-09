DELIMITER //
CREATE FUNCTION rangee_place (
    num_place INT,
    salle INT
)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE N_rangee INT;
    DECLARE nb_place_range INT;

    SET nb_place_range = (SELECT nb_place_rangee FROM Salle WHERE id_salle = salle);
    SET N_rangee = (num_place - 1) DIV nb_place_range + 1;

    RETURN N_rangee;
END//