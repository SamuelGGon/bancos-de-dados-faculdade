USE `mydb`;

CREATE USER IF NOT EXISTS 'admin_defesa_civil'@'localhost' IDENTIFIED BY 'Admin@ElNino2026!';
CREATE USER IF NOT EXISTS 'analista_cemaden'@'localhost' IDENTIFIED BY 'Analista@Clima2026!';
CREATE USER IF NOT EXISTS 'consulta_publica'@'localhost' IDENTIFIED BY 'Publico@Dados2026!';

GRANT ALL PRIVILEGES ON `mydb`.* TO 'admin_defesa_civil'@'localhost';
GRANT SELECT, INSERT, UPDATE ON `mydb`.* TO 'analista_cemaden'@'localhost';
GRANT SELECT ON `mydb`.`vw_resumo_risco_por_regiao` TO 'consulta_publica'@'localhost';
GRANT SELECT ON `mydb`.`vw_situacao_reservatorios_sin` TO 'consulta_publica'@'localhost';
GRANT SELECT ON `mydb`.`vw_alertas_hidrologicos_sul` TO 'consulta_publica'@'localhost';

FLUSH PRIVILEGES;

SHOW GRANTS FOR 'admin_defesa_civil'@'localhost';
SHOW GRANTS FOR 'analista_cemaden'@'localhost';
SHOW GRANTS FOR 'consulta_publica'@'localhost';