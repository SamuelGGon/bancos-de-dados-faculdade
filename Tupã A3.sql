USE `mydb`;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE `ocorrencia`;
TRUNCATE TABLE `corpo_observado`;
TRUNCATE TABLE `evento`;
TRUNCATE TABLE `municipio`;
TRUNCATE TABLE `estado`;
SET FOREIGN_KEY_CHECKS = 1;

-- =====================================================================
-- 1. ESTADO (27 Unidades Federativas)
-- =====================================================================
INSERT INTO `estado` (`id_uf`, `Nome`, `Regiao`, `sigla`) VALUES
(1, 'Acre', 'Norte', 'AC'),
(2, 'Alagoas', 'Nordeste', 'AL'),
(3, 'Amapá', 'Norte', 'AP'),
(4, 'Amazonas', 'Norte', 'AM'),
(5, 'Bahia', 'Nordeste', 'BA'),
(6, 'Ceará', 'Nordeste', 'CE'),
(7, 'Distrito Federal', 'Centro-Oeste', 'DF'),
(8, 'Espírito Santo', 'Sudeste', 'ES'),
(9, 'Goiás', 'Centro-Oeste', 'GO'),
(10, 'Maranhão', 'Nordeste', 'MA'),
(11, 'Mato Grosso', 'Centro-Oeste', 'MT'),
(12, 'Mato Grosso do Sul', 'Centro-Oeste', 'MS'),
(13, 'Minas Gerais', 'Sudeste', 'MG'),
(14, 'Pará', 'Norte', 'PA'),
(15, 'Paraíba', 'Nordeste', 'PB'),
(16, 'Paraná', 'Sul', 'PR'),
(17, 'Pernambuco', 'Nordeste', 'PE'),
(18, 'Piauí', 'Nordeste', 'PI'),
(19, 'Rio de Janeiro', 'Sudeste', 'RJ'),
(20, 'Rio Grande do Norte', 'Nordeste', 'RN'),
(21, 'Rio Grande do Sul', 'Sul', 'RS'),
(22, 'Rondônia', 'Norte', 'RO'),
(23, 'Roraima', 'Norte', 'RR'),
(24, 'Santa Catarina', 'Sul', 'SC'),
(25, 'São Paulo', 'Sudeste', 'SP'),
(26, 'Sergipe', 'Nordeste', 'SE'),
(27, 'Tocantins', 'Norte', 'TO');

-- =====================================================================
-- 2. MUNICIPIO (Estações hidrológicas, barragens, UCs e referências)
-- =====================================================================
INSERT INTO `municipio` (`id_municipio`, `Nome`, `id_uf`) VALUES
(1, 'Manaus', 4),
(2, 'Boa Vista', 23),
(3, 'Iraí', 21),
(4, 'Itapiranga', 24),
(5, 'São Borja', 21),
(6, 'Itaqui', 21),
(7, 'Uruguaiana', 21),
(8, 'Otacílio Costa', 24),
(9, 'Joaçaba', 24),
(10, 'Quaraí', 21),
(11, 'Alegrete', 21),
(12, 'Santa Tereza', 21),
(13, 'Muçum', 21),
(14, 'Encantado', 21),
(15, 'Estrela', 21),
(16, 'Lajeado', 21),
(17, 'Bom Retiro do Sul', 21),
(18, 'Venâncio Aires (Porto Mariante)', 21),
(19, 'Taquari', 21),
(20, 'São Sebastião do Caí', 21),
(21, 'Montenegro', 21),
(22, 'Capela de Santana', 21),
(23, 'Porto Alegre', 21),
(24, 'Piraju', 25),
(25, 'Chavantes', 25),
(26, 'Porecatu', 16),
(27, 'Três Marias', 13),
(28, 'Sobradinho', 5),
(29, 'Minaçu', 9),
(30, 'São José da Barra', 13),
(31, 'Ibiraci', 13),
(32, 'Araguari', 13),
(33, 'Itumbiara', 9),
(34, 'Porto Velho', 22),
(35, 'Altamira', 14),
(36, 'Mairiporã', 25),
(37, 'Novo Airão', 4),
(38, 'Santa Isabel do Rio Negro', 4),
(39, 'Amajari', 23),
(40, 'Alto Alegre', 23),
(41, 'Canindé de São Francisco', 26),
(42, 'Nossa Senhora do Socorro', 26),
(43, 'Santarém', 14),
(44, 'Bacabal', 10),
(45, 'Laranjeiras do Sul', 16),
(46, 'Salto do Jacuí', 21),
(47, 'Teresina', 18),
(48, 'Natal', 20),
(49, 'Fortaleza', 6),
(50, 'João Pessoa', 15),
(51, 'Recife', 17),
(52, 'Maceió', 2),
(53, 'Consolidado Nacional / Oceânico (Boletim)', 7);

-- =====================================================================
-- 3. CORPO_OBSERVADO (Bacias, rios, reservatórios, UCs e sistemas)
-- =====================================================================
INSERT INTO `corpo_observado` (`id_Corpo_observado`, `nome`, `tipo`, `populacao_estimada`, `modo_de_acesso`, `id_municipio`) VALUES
(1, 'Bacia dos Rios Negro e Solimões', 'Bacia Hidrográfica', 2250000, 'Fluvial / Rodoviário / Aéreo', 1),
(2, 'Bacia do Rio Branco', 'Bacia Hidrográfica', 450000, 'Fluvial / Rodoviário', 2),
(3, 'Rio Uruguai - Médio Uruguai (Estações Iraí e Itapiranga)', 'Rio / Estação Hidrológica', 45000, 'Rodoviário', 3),
(4, 'Rio Uruguai - Baixo Uruguai (São Borja, Itaqui, Uruguaiana)', 'Rio / Estação Hidrológica', 220000, 'Rodoviário', 7),
(5, 'Rios Canoas e do Peixe - Alto Uruguai', 'Rio / Bacia Hidrográfica', 50000, 'Rodoviário', 9),
(6, 'Rios Quaraí, Ibirapuitã, Santa Maria e Ibicuí', 'Rio / Bacia Hidrográfica', 180000, 'Rodoviário', 10),
(7, 'Rio Taquari - Vale do Taquari', 'Rio / Bacia Hidrográfica', 250000, 'Rodoviário', 16),
(8, 'Rio Caí', 'Rio / Bacia Hidrográfica', 110000, 'Rodoviário', 21),
(9, 'Lago Guaíba - Estação Usina do Gasômetro (e Jacuí/Sinos/Gravataí)', 'Lago / Estação Hidrológica', 1400000, 'Rodoviário / Hidroviário', 23),
(10, 'Reservatório UHE Jurumirim (Rio Paranapanema)', 'Reservatório / Hidrelétrica', 30000, 'Rodoviário', 24),
(11, 'Reservatório UHE Chavantes (Rio Paranapanema)', 'Reservatório / Hidrelétrica', 15000, 'Rodoviário', 25),
(12, 'Reservatório UHE Capivara (Rio Paranapanema)', 'Reservatório / Hidrelétrica', 15000, 'Rodoviário', 26),
(13, 'Reservatório UHE Três Marias (Rio São Francisco)', 'Reservatório / Hidrelétrica', 30000, 'Rodoviário', 27),
(14, 'Reservatório UHE Sobradinho (Rio São Francisco)', 'Reservatório / Hidrelétrica', 25000, 'Rodoviário', 28),
(15, 'Reservatório UHE Serra da Mesa (Rio Tocantins)', 'Reservatório / Hidrelétrica', 30000, 'Rodoviário', 29),
(16, 'Reservatório UHE Furnas (Rio Grande)', 'Reservatório / Hidrelétrica', 10000, 'Rodoviário', 30),
(17, 'Reservatório UHE Mascarenhas de Moraes (Rio Grande)', 'Reservatório / Hidrelétrica', 12000, 'Rodoviário', 31),
(18, 'Reservatório UHE Emborcação (Rio Paranaíba)', 'Reservatório / Hidrelétrica', 118000, 'Rodoviário', 32),
(19, 'Reservatório UHE Itumbiara (Rio Paranaíba)', 'Reservatório / Hidrelétrica', 107000, 'Rodoviário', 33),
(20, 'Rio Madeira - UHEs Jirau e Santo Antônio', 'Rio / Hidrelétrica', 500000, 'Hidroviário / Rodoviário', 34),
(21, 'Rio Xingu - Reservatório Intermediário UHE Belo Monte', 'Rio / Reservatório', 130000, 'Rodoviário / Fluvial', 35),
(22, 'Sistema Cantareira (Manancial RMSP)', 'Sistema de Abastecimento', 9000000, 'Rodoviário', 36),
(23, 'Parque Nacional do Jaú', 'Unidade de Conservação', 2000, 'Fluvial', 37),
(24, 'Floresta Nacional do Amazonas', 'Unidade de Conservação', 5000, 'Fluvial', 38),
(25, 'Estação Ecológica de Maracá', 'Unidade de Conservação', 1000, 'Fluvial / Rodoviário', 39),
(26, 'Floresta Nacional do Parima', 'Unidade de Conservação', 8000, 'Aéreo / Fluvial', 40),
(27, 'Monumento Natural do Rio São Francisco', 'Unidade de Conservação', 35000, 'Rodoviário / Fluvial', 41),
(28, 'Floresta Nacional do Ibura', 'Unidade de Conservação', 190000, 'Rodoviário', 42),
(29, 'Sub-bacia do Rio Tapajós', 'Sub-bacia Hidrográfica', 310000, 'Fluvial / Rodoviário', 43),
(30, 'Sub-bacia do Rio Mearim', 'Sub-bacia Hidrográfica', 105000, 'Rodoviário / Fluvial', 44),
(31, 'Reservatório UHE Salto Santiago (Rio Iguaçu)', 'Reservatório / Hidrelétrica', 25000, 'Rodoviário', 45),
(32, 'Reservatório UHE Passo Real (Rio Jacuí)', 'Reservatório / Hidrelétrica', 12000, 'Rodoviário', 46),
(33, 'Oceano Pacífico Equatorial (Regiões Niño 4, Niño 3.4, Niño 3 e Niño 1+2)', 'Oceano / Monitoramento ENOS', 0, 'Satélite / Boias Oceânicas', 53),
(34, 'Sistema Interligado Nacional (SIN) e 411 Açudes Nordeste/Semiárido', 'Rede Nacional de Reservatórios', 2166513, 'Telemetria / Satélite', 53),
(35, 'Amazônia Legal e Territórios Vulneráveis (Cemaden / SipamHidro)', 'Macrorregião Monitorada', 2166513, 'Fluvial / Aéreo / Rodoviário', 53);

-- =====================================================================
-- 4. EVENTO (Categorias climáticas, hidrológicas, agropecuárias e operacionais)
-- =====================================================================
INSERT INTO `evento` (`id_Evento`, `categoria`, `escala_severidade`, `impacto`, `id_municipio`) VALUES
(1, 'Anomalia Térmica Oceânica - El Niño 2026/2027', 'Muito Forte (>= 2,0 °C)', 'Aquecimento intenso no Pacífico Equatorial alterando padrões globais de chuva e temperatura no Brasil.', 53),
(2, 'Seca Grave e Extrema (Monitor de Secas / IIS-3)', 'Seca Grave (S2) a Excepcional (S4)', 'Escassez hídrica, perda de umidade do solo e prejuízos à agricultura familiar no Norte e Nordeste.', 1),
(3, 'Estiagem Severa em Bacias Amazônicas e Meio-Norte', 'Estiagem Severa (Dt / Q90)', 'Vazante acentuada nos rios Branco, Negro, Tapajós e Mearim, elevando risco de isolamento fluvial.', 2),
(4, 'Incêndios Florestais e Eventos de Fogo (Amazônia Legal)', 'Alerta Alto', 'Aumento atípico de focos de calor na Amazônia Legal (pico de 12.659 eventos em set/2026), crítico em AM e PA.', 1),
(5, 'Inundação e Elevação Fluvial - Bacia do Rio Uruguai', 'Cota de Alerta / Atenção', 'Chuvas acima da média elevando níveis nos trechos Alto, Médio e Baixo Uruguai com inundações em SC e RS.', 3),
(6, 'Inundação Recorrente - Bacia do Rio Taquari', 'Inundação / Alerta Hidrológico', 'Sequência de cheias ao longo de setembro/2026 atingindo municípios ribeirinhos do Vale do Taquari (RS).', 16),
(7, 'Inundação Recorrente - Bacia do Rio Caí e Guaíba', 'Inundação / Cota de Atenção', 'Elevação nos rios Caí, Jacuí, Sinos, Gravataí e Guaíba (próximo à cota de atenção em Porto Alegre).', 21),
(8, 'Monitoramento de Reservatórios do SIN (Faixa Normal)', 'Normal (Controle Operativo ANA)', 'Manutenção dos armazenamentos na Faixa Normal nas bacias do Paranapanema, São Francisco, Grande, Paranaíba e Tocantins.', 24),
(9, 'Restrição de Vazão Hidrelétrica - UHE Belo Monte', 'Flexibilização (Res. ANA 299/2026)', 'Recessão das vazões no rio Xingu exigindo redução temporária da vazão mínima garantida de 300 para 100 m³/s.', 35),
(10, 'Atenção Hídrica em Manancial Urbano - Sistema Cantareira', 'Faixa 2 - Atenção (Res. ANA/DAEE 925/17)', 'Operação em Faixa 2 (Atenção) no principal manancial da Região Metropolitana de São Paulo com 46,0% do volume útil.', 36),
(11, 'Seca Severa e Extrema em Unidades de Conservação', 'Seca Severa a Extrema (IIS-3)', '27 UCs em seca severa ou mais intensa em out/2026, elevando vulnerabilidade ecológica e risco de fogo.', 40),
(12, 'Seca em Territórios Indígenas (DSEIs) e Assentamentos', 'Seca Severa a Excepcional', '70 polos indígenas (86 mil pessoas) e 455 assentamentos rurais afetados por seca severa/extrema no Norte e Nordeste.', 2),
(13, 'Previsão de Risco de Fogo Sazonal (Trimestre NDJ 2026/27)', 'Alerta Alto a Baixa Probabilidade', '307 municípios em Alerta Alto e 464 em Alerta de fogo no trimestre nov/2026-jan/2027, concentrados no Norte e Nordeste.', 53),
(14, 'Restrição Logística e Isolamento Hidrológico (SipamHidro)', 'IPO Alta / Muito Alta (Extrema)', '1.821 localidades virtuais e 2,16 milhões de pessoas com restrição logística fluvial/aérea na Amazônia e Pantanal.', 53),
(15, 'Risco Agrometeorológico Sazonal (NDJ 2026/2027 - INMET)', 'Atenção Agrícola Regional', 'Déficit hídrico e calor no Norte/Nordeste (MATOPIBA) e excedentes de chuva no Centro-Sul afetando safras.', 53);

-- =====================================================================
-- 5. OCORRENCIA (Todas as medições e projeções quantitativas do Boletim)
-- =====================================================================
INSERT INTO `ocorrencia` (`data_referencia`, `metrica`, `unidade_metrica`, `id_municipio`, `id_evento`, `id_corpo_observado`) VALUES
-- Anomalias Oceânicas NOAA / NCEP / CPC
('2026-10-26', 3.00, '°C', 53, 1, 33),
('2026-10-26', 0.20, '°C', 53, 1, 33),
('2026-10-26', 2.50, '°C', 53, 1, 33),
('2026-10-26', 3.40, '°C', 53, 1, 33),
('2026-10-26', 4.40, '°C', 53, 1, 33),
('2026-11-01', 2.50, '°C', 53, 1, 33),

-- Monitor de Secas - ANA
('2026-08-31', 16.00, '%', 53, 2, 34),
('2026-09-30', 28.00, '%', 53, 2, 34),
('2026-08-31', 4.00, '%', 1, 2, 1),
('2026-09-30', 8.00, '%', 1, 2, 1),
('2026-08-31', 39.00, '%', 36, 2, 22),
('2026-09-30', 21.00, '%', 36, 2, 22),
('2026-09-30', 0.00, '%', 23, 2, 9),

-- Eventos de Fogo na Amazônia Legal - Painel do Fogo
('2026-08-31', 6542.00, 'focos', 1, 4, 35),
('2026-09-30', 12659.00, 'focos', 1, 4, 35),
('2026-10-23', 11662.00, 'focos', 1, 4, 35),

-- Hidrologia e Inundações na Região Sul - SGB
('2026-10-26', 270.00, 'boletins', 23, 7, 9),
('2026-09-30', 1.00, 'alerta', 3, 5, 3),
('2026-09-30', 1.00, 'alerta', 4, 5, 3),
('2026-09-30', 1.00, 'atencao', 5, 5, 4),
('2026-09-30', 1.00, 'atencao', 6, 5, 4),
('2026-09-30', 1.00, 'atencao', 7, 5, 4),
('2026-09-30', 1.00, 'inundacao', 8, 5, 5),
('2026-09-30', 1.00, 'inundacao', 9, 5, 5),
('2026-09-30', 1.00, 'atencao', 10, 5, 6),
('2026-09-30', 1.00, 'atencao', 11, 5, 6),
('2026-09-30', 1.00, 'inundacao', 12, 6, 7),
('2026-09-30', 1.00, 'inundacao', 13, 6, 7),
('2026-09-30', 1.00, 'inundacao', 14, 6, 7),
('2026-09-30', 1.00, 'inundacao', 15, 6, 7),
('2026-09-30', 1.00, 'inundacao', 16, 6, 7),
('2026-09-30', 1.00, 'inundacao', 17, 6, 7),
('2026-09-30', 1.00, 'inundacao', 18, 6, 7),
('2026-09-30', 1.00, 'inundacao', 19, 6, 7),
('2026-09-30', 1.00, 'inundacao', 20, 7, 8),
('2026-09-30', 1.00, 'inundacao', 21, 7, 8),
('2026-09-30', 1.00, 'inundacao', 22, 7, 8),
('2026-09-30', 1.00, 'atencao', 23, 7, 9),

-- Reservatórios e Sistemas Hídricos - ANA / SAR
('2026-09-23', 65.89, '%', 53, 8, 34),
('2026-10-23', 65.90, '%', 53, 8, 34),
('2026-10-23', 78.10, '%', 23, 8, 9),
('2026-10-23', 79.90, '%', 24, 8, 10),
('2026-10-23', 78.50, '%', 25, 8, 11),
('2026-10-23', 73.80, '%', 26, 8, 12),
('2026-10-23', 71.90, '%', 27, 8, 13),
('2026-10-23', 62.00, '%', 28, 8, 14),
('2026-10-23', 43.60, '%', 29, 8, 15),
('2026-10-23', 63.00, '%', 30, 8, 16),
('2026-10-23', 76.00, '%', 31, 8, 17),
('2026-10-23', 54.00, '%', 32, 8, 18),
('2026-10-23', 64.00, '%', 33, 8, 19),
('2026-10-23', 100.00, 'm³/s', 35, 9, 21),
('2026-09-30', 47.20, '%', 53, 2, 34),
('2026-10-23', 45.36, '%', 53, 2, 34),
('2026-10-23', 59.95, '%', 28, 2, 14),
('2026-10-23', 58.65, '%', 47, 2, 34),
('2026-10-23', 45.42, '%', 48, 2, 34),
('2026-10-23', 43.90, '%', 49, 2, 34),
('2026-10-23', 43.79, '%', 50, 2, 34),
('2026-10-23', 32.56, '%', 51, 2, 34),
('2026-10-23', 103.00, 'acudes', 53, 2, 34),
('2026-10-23', 12.00, 'sistemas', 53, 2, 34),
('2026-10-22', 46.00, '%', 36, 10, 22),

-- IIS-3, Agricultura Familiar, Indígenas, Assentamentos e UCs - Cemaden
('2026-10-23', 68.00, 'munic.', 53, 2, 35),
('2026-10-23', 232.00, 'munic.', 53, 2, 35),
('2026-10-23', 380.00, 'munic.', 53, 15, 35),
('2026-10-23', 70.00, 'polos', 2, 12, 2),
('2026-10-23', 86000.00, 'pessoas', 2, 12, 2),
('2026-10-23', 455.00, 'assentam.', 41, 12, 35),
('2026-10-23', 27.00, 'UCs', 40, 11, 26),
('2026-10-23', 1.00, 'seca_sev', 37, 11, 23),
('2026-10-23', 1.00, 'seca_sev', 38, 11, 24),
('2026-10-23', 1.00, 'seca_sev', 39, 11, 25),
('2026-10-23', 1.00, 'seca_ext', 40, 11, 26),
('2026-10-23', 1.00, 'seca_ext', 41, 11, 27),
('2026-10-23', 1.00, 'seca_ext', 42, 11, 28),

-- Previsão de Risco de Fogo NDJ 2026/2027 - Cemaden
('2026-11-01', 307.00, 'munic.', 53, 13, 35),
('2026-11-01', 1183614.00, 'km²', 53, 13, 35),
('2026-11-01', 464.00, 'munic.', 53, 13, 35),
('2026-11-01', 1779586.00, 'km²', 53, 13, 35),
('2026-11-01', 1336.00, 'munic.', 53, 13, 35),
('2026-11-01', 2222735.00, 'km²', 53, 13, 35),
('2026-11-01', 1306.00, 'munic.', 53, 13, 35),
('2026-11-01', 1944771.00, 'km²', 53, 13, 35),
('2026-11-01', 2135.00, 'munic.', 53, 13, 35),
('2026-11-01', 1355273.00, 'km²', 53, 13, 35),

-- Restrição Logística e Isolamento Hidrológico - SipamHidro
('2026-10-23', 7421.00, 'alertas', 53, 14, 35),
('2026-10-23', 1821.00, 'localid.', 53, 14, 35),
('2026-10-23', 2166513.00, 'pessoas', 53, 14, 35),
('2026-10-23', 1162.00, 'localid.', 53, 14, 35),
('2026-10-23', 577.00, 'localid.', 53, 14, 35),
('2026-10-23', 82.00, 'localid.', 53, 14, 35),
('2026-10-23', 365.00, 'rotas', 53, 14, 35),
('2026-10-23', 124.00, 'subbacias', 1, 3, 1),
('2026-10-23', 1.00, 'seca_sev', 43, 3, 29),
('2026-10-23', 1.00, 'seca_sev', 44, 3, 30);

SELECT 'estado' AS tabela, COUNT(*) AS total_registros FROM estado
UNION ALL
SELECT 'municipio', COUNT(*) FROM municipio
UNION ALL
SELECT 'corpo_observado', COUNT(*) FROM corpo_observado
UNION ALL
SELECT 'evento', COUNT(*) FROM evento
UNION ALL
SELECT 'ocorrencia', COUNT(*) FROM ocorrencia;