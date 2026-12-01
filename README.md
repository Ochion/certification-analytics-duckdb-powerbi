# Certification Analytics & Data Quality | DuckDB, SQL e Power BI

## 1. Sobre o projeto

Projeto de análise, engenharia e qualidade de dados desenvolvido a partir de um desafio técnico de processo seletivo, com foco na consolidação de registros educacionais, validação de informações e análise de resultados de certificação.

O projeto contempla um pipeline de tratamento de dados em SQL, utilizando DuckDB, e a construção de um modelo analítico para visualização de indicadores no Power BI.

## 2. Dimensão do projeto

| Indicador | Volume |
|---|---:|
| Participantes inscritos | 75.781 |
| Registros nas bases de origem | 125.699 |
| Planilhas consolidadas | 6 |
| Diretorias oficiais | 91 |

## 3. Objetivos

- Consolidar múltiplas fontes de dados.
- Padronizar identificadores e atributos cadastrais.
- Identificar registros duplicados e conflitantes.
- Aplicar regras de negócio para certificação.
- Desenvolver uma camada de auditoria de incompatibilidades.
- Estruturar um modelo de dados analítico.
- Construir dashboards e indicadores no Power BI.

## 4. Tecnologias utilizadas

- DuckDB
- SQL
- Power BI
- DAX
- Power Query
- Excel

## 5. Pipeline de dados

O processamento foi estruturado nas seguintes etapas:

1. Ingestão das bases de origem.
2. Criação das tabelas de staging.
3. Limpeza e padronização dos dados.
4. Validação dos identificadores.
5. Identificação de duplicidades e conflitos.
6. Seleção dos registros conforme critérios de atualização.
7. Aplicação das regras de certificação.
8. Auditoria de incompatibilidades.
9. Construção das tabelas analíticas.
10. Visualização dos resultados no Power BI.

## 6. Modelagem de dados

O modelo analítico foi estruturado utilizando tabelas fato e dimensão:

| Tabela | Finalidade |
|---|---|
| f_resultado | Resultados individuais de certificação |
| f_incompatibilidade | Registro e categorização das inconsistências |
| d_cursista | Dimensão de participantes |
| d_diretoria | Dimensão de diretorias |

## 7. Regras de negócio

A classificação dos participantes considera os seguintes critérios:

- Frequência igual a 0%: evadido.
- Frequência superior a 0% e inferior a 75%: não certificado.
- Frequência igual ou superior a 75%: certificado.
- Ausência de registro de frequência: sem registro.

Para registros conflitantes, foram estabelecidos critérios de seleção baseados na data de atualização e na frequência registrada.

## 8. Auditoria e qualidade de dados

Um dos principais diferenciais do projeto é a construção de uma camada de auditoria dedicada à identificação de incompatibilidades entre as fontes.

Entre as verificações realizadas estão:

- Divergências de nomes.
- Diretorias sem correspondência na base oficial.
- Conflitos entre versões de registros.
- Participantes inscritos sem registro de frequência.
- Identificadores fora da base oficial de inscritos.
- Divergências entre resultado informado e calculado.
- Incompatibilidades nos indicadores de emissão de certificados.
- Empates entre versões de registros.
- Identificadores ausentes.

Essa estrutura permite rastrear inconsistências sem comprometer a integridade da tabela principal de resultados.

## 9. Resultados

| Classificação | Participantes |
|---|---:|
| Certificados | 74.353 |
| Não certificados | 488 |
| Evadidos | 484 |
| Sem registro | 456 |
| Total | 75.781 |

A camada de auditoria identificou 4.807 ocorrências de incompatibilidades.

## 10. Dashboard — Power BI

O relatório analítico foi estruturado em três páginas,
cada uma direcionada a uma necessidade de negócio.

### 1. Resultado das certificações

Visão consolidada dos resultados de certificação,
com indicadores gerais, distribuição de status,
análise por diretoria e consulta individual.

- 75.781 participantes inscritos.
- 74.353 participantes certificados.
- 98,71% de taxa de certificação.
- 488 participantes não certificados.
- 484 participantes evadidos.
- 456 participantes sem registro.

![Resultado das certificações](./images/certification_results.png)

### 2. Auditoria de incompatibilidades

Camada de monitoramento da qualidade dos dados,
desenvolvida para identificar, classificar e rastrear
inconsistências entre as fontes de informação.

- 4.807 ocorrências identificadas.
- 4.752 identificadores distintos afetados.
- 9 categorias de incompatibilidades.
- 1.538 ocorrências de gravidade alta.
- 3.269 ocorrências de gravidade média.

![Auditoria de incompatibilidades](./images/data_quality_audit.png)

### 3. Ranking de desempenho das diretorias

Análise comparativa do desempenho das diretorias,
considerando a taxa de certificação dos participantes
elegíveis para o ranking.

- 91 diretorias avaliadas.
- 74.308 participantes com registro no universo do ranking.
- 73.337 participantes certificados no ranking.

![Ranking das diretorias](./images/directorate_ranking.png)

## 11. Competências demonstradas

- SQL e transformação de dados.
- ETL e consolidação de múltiplas fontes.
- Data Quality e Data Cleansing.
- Validação e reconciliação de dados.
- Modelagem dimensional.
- Business Intelligence.
- Desenvolvimento de indicadores.
- Documentação técnica.
- Tradução de regras de negócio em soluções analíticas.

## 12. Privacidade e confidencialidade

As bases originais não são disponibilizadas publicamente. A versão pública do projeto deve preservar a confidencialidade das informações e a privacidade dos participantes.

## Autor

Johan Manochio Borges

GitHub: https://github.com/Ochion
