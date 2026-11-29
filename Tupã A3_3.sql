USE `mydb`;

DROP TRIGGER IF EXISTS `trg_valida_ocorrencia_insert`;

DELIMITER //
CREATE TRIGGER `trg_valida_ocorrencia_insert`
BEFORE INSERT ON `ocorrencia`
FOR EACH ROW
BEGIN
    IF NEW.metrica < -50 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Erro de integridade: metrica climatica fora da faixa operacional permitida.';
    END IF;
END //
DELIMITER ;