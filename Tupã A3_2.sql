USE `mydb`;

CREATE OR REPLACE VIEW `vw_resumo_risco_por_regiao` AS
SELECT 
    e.Regiao AS regiao,
    e.sigla AS uf,
    COUNT(o.id_ocorrencia) AS total_ocorrencias,
    SUM(DISTINCT co.populacao_estimada) AS populacao_exposta_estimada
FROM `ocorrencia` o
INNER JOIN `municipio` m ON o.id_municipio = m.id_municipio
INNER JOIN `estado` e ON m.id_uf = e.id_uf
INNER JOIN `corpo_observado` co ON o.id_corpo_observado = co.id_Corpo_observado
GROUP BY e.Regiao, e.sigla
ORDER BY total_ocorrencias DESC;

CREATE OR REPLACE VIEW `vw_situacao_reservatorios_sin` AS
SELECT 
    m.Nome AS municipio_referencia,
    e.sigla AS uf,
    co.nome AS sistema_reservatorio,
    o.metrica AS volume_util_percentual,
    o.data_referencia
FROM `ocorrencia` o
INNER JOIN `municipio` m ON o.id_municipio = m.id_municipio
INNER JOIN `estado` e ON m.id_uf = e.id_uf
INNER JOIN `corpo_observado` co ON o.id_corpo_observado = co.id_Corpo_observado
WHERE o.unidade_metrica = '%' AND o.id_evento IN (8, 10)
ORDER BY o.metrica ASC;

CREATE OR REPLACE VIEW `vw_alertas_hidrologicos_sul` AS
SELECT 
    e.sigla AS uf,
    m.Nome AS municipio,
    co.nome AS bacia_ou_rio,
    ev.categoria AS tipo_evento,
    o.unidade_metrica AS status_cota,
    o.data_referencia
FROM `ocorrencia` o
INNER JOIN `municipio` m ON o.id_municipio = m.id_municipio
INNER JOIN `estado` e ON m.id_uf = e.id_uf
INNER JOIN `evento` ev ON o.id_evento = ev.id_Evento
INNER JOIN `corpo_observado` co ON o.id_corpo_observado = co.id_Corpo_observado
WHERE e.Regiao = 'Sul' AND o.id_evento IN (5, 6, 7)
ORDER BY e.sigla, m.Nome;

SELECT * FROM `vw_resumo_risco_por_regiao`;
SELECT * FROM `vw_situacao_reservatorios_sin`;
SELECT * FROM `vw_alertas_hidrologicos_sul`;