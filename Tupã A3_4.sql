USE `mydb`;

START TRANSACTION;

-- 1. Inserção válida: projeção de anomalia Niño 3.4 para Novembro/2026
INSERT INTO `ocorrencia` (`data_referencia`, `metrica`, `unidade_metrica`, `id_municipio`, `id_evento`, `id_corpo_observado`)
VALUES ('2026-11-30', 2.70, '°C', 53, 1, 33);

SAVEPOINT `apos_insercao_valida`;

-- 2. Inserção equivocada de teste (será descartada)
INSERT INTO `ocorrencia` (`data_referencia`, `metrica`, `unidade_metrica`, `id_municipio`, `id_evento`, `id_corpo_observado`)
VALUES ('2026-11-30', 999.00, '°C', 53, 1, 33);

-- 3. Desfaz apenas o registro de teste e confirma o registro válido
ROLLBACK TO SAVEPOINT `apos_insercao_valida`;
COMMIT;

-- Conferência do registro confirmado
SELECT * FROM `ocorrencia` WHERE `data_referencia` = '2026-11-30';