# Tupã — Banco de Dados Relacional para Monitoramento Climático e Hidrológico (El Niño 2026/2027)

Projeto desenvolvido para a **Avaliação A3** da disciplina de **Modelagem e Implementação de Banco de Dados** (Universidade Anhembi Morumbi), aplicando soluções de bancos de dados relacionais à **sustentabilidade** com foco no **Mapeamento de Áreas de Risco Climático**.

---

## Integrantes do Grupo

| Aluno(a) | RA |
| :--- | :--- |
| Alberto da Silva | `12525178737` |
| Armando José Martins Júnior | `12525192042` |
| Ian Furtado | `12525156081` |
| Samuel Guimarães Gonçalves | `12525151029` |

---

## Sobre o Projeto

O **Sistema Tupã** (referência à divindade guarani associada aos trovões, chuvas e fenômenos atmosféricos) centraliza e estrutura dados hidrometeorológicos oficiais sobre os impactos do **El Niño 2026/2027** no Brasil — incluindo secas severas no Norte e Nordeste, inundações e deslizamentos na Região Sul, focos de incêndio na Amazônia Legal e níveis de armazenamento dos reservatórios do Sistema Interligado Nacional (SIN).

Os registros quantitativos que povoam a base foram extraídos do **Boletim Mensal Nº 05 do Painel El Niño 2026–2027** (divulgado em outubro de 2026 por INMET, INPE, ANA, CEMADEN, SGB, SEDEC e CENSIPAM).

---

## Modelagem e Arquitetura (3ª Forma Normal)

O banco de dados (`schema mydb`, motor `InnoDB`) foi projetado a partir do Modelo Conceitual (notação Peter Chen) e convertido em Modelo Lógico/EER no MySQL Workbench, atendendo à **3ª Forma Normal (3FN)**:

| Tabela | Chave Primária (PK) | Chaves Estrangeiras (FK) | Descrição e Volumetria |
| :--- | :--- | :--- | :--- |
| `Estado` | `id_uf` | — | 27 Unidades Federativas, siglas e macrorregiões geográficas. |
| `Municipio` | `id_municipio` | `id_uf` → `Estado` | 53 municípios, estações hidrológicas, barragens e pontos de referência. |
| `Corpo_observado` | `id_Corpo_observado` | `id_municipio` → `Municipio` | 35 bacias hidrográficas, rios, reservatórios, UCs e sistemas monitorados. |
| `Evento` | `id_Evento` | `id_municipio` → `Municipio` | 15 categorias de fenômenos climáticos, hidrológicos e operacionais. |
| `ocorrencia` | `id_ocorrencia` | `id_municipio`, `id_evento`, `id_corpo_observado` | Tabela fato com 96 medições e projeções quantitativas (data, métrica e unidade). |

---

## Estrutura dos Arquivos e Ordem de Execução

Para reproduzir o banco de dados localmente no **MySQL Workbench** ou **MySQL Server 8.0+**, execute os scripts na seguinte ordem:

| Ordem | Arquivo | Etapa Técnica | Descrição |
| :---: | :--- | :--- | :--- |
| `0` | `modelo logicv_4.mwb` | Modelagem EER | Arquivo fonte do diagrama relacional no MySQL Workbench. |
| `1` | `tupam A3_6_2.sql` | **DDL** (*Forward Engineering*) | Cria o schema `mydb` e as 5 tabelas com restrições `PK`, `FK`, `UNIQUE` e `NOT NULL`. |
| `2` | `tupam A3_1_2.sql` | **DML** (Carga de Dados) | Insere os dados oficiais do Boletim Nº 05 e valida a contagem de registros via `UNION ALL`. |
| `3` | `tupam A3_2_3.sql` | **DQL** (*Views* Analíticas) | Cria e consulta 3 visões com `INNER JOIN`, `GROUP BY` e agregações (`vw_resumo_risco_por_regiao`, `vw_situacao_reservatorios_sin`, `vw_alertas_hidrologicos_sul`). |
| `4` | `tupam A3_3_3.sql` | Integridade Ativa (*Trigger*) | Cria o gatilho `trg_valida_ocorrencia_insert` (`BEFORE INSERT`), bloqueando métricas `< -50` (`SQLSTATE '45000'`). |
| `5` | `tupam A3_4_3.sql` | Transações (**TCL**) | Demonstra atomicidade com `START TRANSACTION`, `SAVEPOINT`, `ROLLBACK TO SAVEPOINT` e `COMMIT`. |
| `6` | `tupam A3_5_3.sql` | Segurança (**DCL**) | Cria os perfis `admin_defesa_civil`, `analista_cemaden` e `consulta_publica` aplicando o princípio do menor privilégio. |

---

## Governança, Segurança e Recuperação

* **Controle de Acesso (DCL):** Segmentação entre administração plena (`ALL PRIVILEGES`), operação técnica sem exclusão/alteração estrutural (`SELECT, INSERT, UPDATE`) e consulta pública restrita exclusivamente às 3 `VIEW`s analíticas.
* **Backup e Recuperação:** Rotina de backup lógico diário via `mysqldump --single-transaction mydb` combinada com *binary logs* do MySQL para recuperação pontual (*Point-in-Time Recovery*) e controle transacional explícito (`TCL`).
* **Monitoramento:** Validação preventiva na entrada de dados via `TRIGGER` e auditoria de permissões via `SHOW GRANTS`.
