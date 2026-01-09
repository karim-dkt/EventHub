DELIMITER $$
CREATE FUNCTION Determiner_prix_place (
    id_event INT,
    type_place VARCHAR(20)
) RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE prix DECIMAL(10,2);

    IF type_place = 'Standard' THEN
        SELECT prix_standard INTO prix FROM Evenement E WHERE E.id_event = id_event;
    ELSEIF type_place = 'VIP' THEN
        SELECT prix_vip INTO prix FROM Evenement E WHERE E.id_event = id_event;
    ELSEIF type_place = 'Balcon' THEN
        SELECT prix_balcon INTO prix FROM Evenement E WHERE E.id_event = id_event;
    END IF;

    RETURN prix;
END$$

