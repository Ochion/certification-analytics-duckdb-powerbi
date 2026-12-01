# Certification Analytics & Data Quality | DuckDB, SQL e Power BI

![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge)
![DuckDB](https://img.shields.io/badge/DuckDB-FFF000?style=for-the-badge&logo=duckdb&logoColor=black)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![ETL](https://img.shields.io/badge/ETL-2563EB?style=for-the-badge)
![Data Quality](https://img.shields.io/badge/Data%20Quality-16803C?style=for-the-badge)

## 1. Sobre o projeto

Projeto de análise, tratamento e qualidade de dados desenvolvido a partir de um case técnico de processo seletivo na área de análise de dados, com foco na consolidação de registros educacionais, validação de informações e análise de resultados de certificação.

A solução contempla a construção de um pipeline ETL utilizando SQL e DuckDB, a implementação de regras de negócio, a criação de uma camada de auditoria de incompatibilidades e o desenvolvimento de um dashboard analítico em Power BI.

O principal desafio consistiu em transformar múltiplas fontes de dados, contendo registros duplicados, informações divergentes e inconsistências cadastrais, em uma base analítica estruturada, consistente e auditável.

---

## 2. Projeto em números

| Indicador | Resultado |
|---|---:|
| Registros processados | 125.699 |
| Participantes inscritos | 75.781 |
| Planilhas consolidadas | 6 |
| Diretorias oficiais | 91 |
| Participantes certificados | 74.353 |
| Ocorrências de incompatibilidades | 4.807 |
| Identificadores distintos afetados | 4.752 |
| Categorias de incompatibilidades | 9 |
| Scripts SQL desenvolvidos | 9 |
| Páginas do dashboard | 3 |

---

## 3. Contexto e problema de negócio

Os dados de frequência e certificação estavam distribuídos em diferentes planilhas, provenientes de responsáveis distintos e atualizadas em diferentes momentos.

Essa estrutura apresentava desafios relacionados à qualidade, integridade e consistência das informações, incluindo:

- Duplicidade de registros.
- Divergências entre versões de uma mesma informação.
- Inconsistências cadastrais.
- Diretorias sem correspondência na base oficial.
- Participantes inscritos sem registro de frequência.
- Registros sem correspondência na base oficial de inscritos.
- Divergências entre os resultados informados e as regras de certificação.

A solução precisava garantir que os indicadores fossem calculados sobre uma base confiável, preservando a rastreabilidade das inconsistências identificadas durante o processamento.

---

## 4. Objetivos

- Consolidar seis planilhas em uma base integrada.
- Padronizar identificadores e atributos cadastrais.
- Identificar e tratar duplicidades.
- Selecionar os registros mais recentes de cada participante.
- Aplicar as regras de negócio de certificação.
- Validar informações contra as bases oficiais.
- Identificar, classificar e documentar incompatibilidades.
- Estruturar tabelas fato e dimensão.
- Desenvolver indicadores e visualizações no Power BI.
- Garantir rastreabilidade das decisões tomadas durante o tratamento dos dados.

---

## 5. Tecnologias utilizadas

| Tecnologia | Aplicação |
|---|---|
| DuckDB | Processamento e transformação analítica dos dados |
| SQL | Ingestão, limpeza, consolidação, validação e auditoria |
| Power BI | Modelagem e visualização de dados |
| DAX | Desenvolvimento de medidas e indicadores |
| Power Query | Preparação e integração dos dados no Power BI |
| GitHub | Versionamento e documentação do projeto |

---

## 6. Arquitetura da solução

O projeto foi estruturado em etapas sequenciais, separando a ingestão dos dados, o tratamento, a aplicação das regras de negócio e a construção das tabelas analíticas.

```mermaid
flowchart TD
    A["6 planilhas de frequência"] --> C["Ingestão e Staging - DuckDB"]
    B["Bases oficiais de inscritos e diretorias"] --> C
    C --> D["Limpeza e padronização"]
    D --> E["Consolidação dos registros"]
    E --> F["Tratamento de duplicidades e conflitos"]
    F --> G["Seleção da última versão"]
    G --> H["Aplicação das regras de certificação"]
    H --> I["Tabelas analíticas"]
    C --> J["Auditoria de qualidade"]
    E --> J
    F --> J
    H --> J
    J --> K["f_incompatibilidade"]
    I --> L["Power BI"]
    K --> L
    L --> M["Resultados de certificação"]
    L --> N["Auditoria de incompatibilidades"]
    L --> O["Ranking das diretorias"]
```

Essa abordagem permite separar os resultados consolidados das ocorrências de qualidade de dados, preservando a rastreabilidade dos problemas encontrados nas fontes.

---

## 7. Pipeline ETL

### 7.1. Extract — Extração

Importação das bases de origem para o ambiente DuckDB e criação das tabelas de staging.

Nesta etapa, foram consideradas as planilhas de frequência, a base oficial de inscritos e a relação oficial de diretorias.

### 7.2. Transform — Transformação

O tratamento dos dados contemplou:

- Padronização dos identificadores dos participantes.
- Normalização de atributos textuais.
- Consolidação vertical das planilhas.
- Padronização dos nomes das diretorias.
- Reconciliação com as bases oficiais.
- Identificação de registros duplicados.
- Identificação de conflitos entre versões.
- Seleção dos registros mais recentes.
- Aplicação das regras de certificação.
- Classificação das incompatibilidades.
- Construção das tabelas analíticas.

### 7.3. Load — Disponibilização

Exportação das tabelas resultantes do processamento para consumo no Power BI, permitindo a construção de indicadores, filtros, análises comparativas e consultas detalhadas.

---

## 8. Estrutura dos scripts SQL

Os scripts foram organizados em módulos numerados, respeitando a sequência lógica e as dependências do processamento.

| Script | Finalidade |
|---|---|
| [`00_carga.sql`](00_carga.sql) | Ingestão das bases e criação das estruturas iniciais |
| [`01_cpf.sql`](01_cpf.sql) | Limpeza e padronização dos identificadores |
| [`02_empilhar.sql`](02_empilhar.sql) | Consolidação das seis planilhas |
| [`03_diretorias.sql`](03_diretorias.sql) | Padronização e validação das diretorias |
| [`04_ultima_versao.sql`](04_ultima_versao.sql) | Seleção dos registros mais recentes |
| [`05_resultado_final.sql`](05_resultado_final.sql) | Aplicação das regras de negócio e consolidação dos resultados |
| [`06_incompatibilidades.sql`](06_incompatibilidades.sql) | Identificação e classificação das inconsistências |
| [`07_ranking_diretorias.sql`](07_ranking_diretorias.sql) | Construção do ranking de desempenho |
| [`08_exportacao.sql`](08_exportacao.sql) | Exportação das tabelas analíticas |

A modularização facilita a manutenção, a compreensão das transformações e a investigação de problemas em etapas específicas do pipeline.

---

## 9. Regras de negócio

### 9.1. Universo de participantes

A base oficial de inscritos foi utilizada como referência para a construção dos resultados de certificação.

Essa decisão permite preservar os participantes que não possuem registros nas planilhas de frequência e identificar registros externos ao universo oficial.

### 9.2. Classificação de certificação

| Condição | Classificação |
|---|---|
| Frequência igual a 0% | Evadido |
| Frequência superior a 0% e inferior a 75% | Não certificado |
| Frequência igual ou superior a 75% | Certificado |
| Ausência de registro de frequência | Sem registro |

O resultado foi calculado a partir das regras de negócio, permitindo identificar divergências em relação aos resultados originalmente informados.

### 9.3. Tratamento de múltiplos registros

Para participantes presentes em mais de uma planilha, foram estabelecidos critérios de seleção:

1. Identificação dos registros associados ao mesmo participante.
2. Priorização da versão mais recente.
3. Identificação de empates na data de atualização.
4. Utilização da menor frequência como critério conservador de desempate.
5. Registro das incompatibilidades para auditoria.

O critério de menor frequência foi adotado como uma decisão técnica provisória diante da ausência de uma regra definitiva de desempate, devendo ser validado com os responsáveis pelo processo em um ambiente de produção.

### 9.4. Validação das diretorias

Os nomes das diretorias foram padronizados e confrontados com a relação oficial.

As ocorrências sem correspondência foram registradas na camada de auditoria, evitando associações arbitrárias que poderiam comprometer a análise de desempenho.

---

## 10. Modelagem dimensional

A camada analítica foi estruturada utilizando tabelas fato e dimensão, separando os atributos cadastrais dos resultados e das ocorrências de qualidade de dados.

| Tabela | Tipo | Finalidade |
|---|---|---|
| `f_resultado` | Fato | Resultados individuais de certificação |
| `f_incompatibilidade` | Fato | Ocorrências de incompatibilidades |
| `d_cursista` | Dimensão | Informações cadastrais dos participantes |
| `d_diretoria` | Dimensão | Informações das diretorias oficiais |

A separação entre resultados e incompatibilidades permite analisar múltiplas ocorrências associadas a um mesmo participante sem duplicar indevidamente os resultados de certificação.

---

## 11. Auditoria e qualidade de dados

Um dos principais diferenciais do projeto foi o desenvolvimento de uma camada dedicada à auditoria de incompatibilidades.

Em vez de simplesmente descartar registros inconsistentes durante o tratamento, a solução registra e classifica as ocorrências identificadas, permitindo sua investigação posterior.

### 11.1. Incompatibilidades identificadas

| Tipo de incompatibilidade | Ocorrências |
|---|---:|
| Nome divergente | 1.789 |
| Diretoria não oficial | 1.017 |
| Conflito entre versões | 994 |
| Inscrito sem registro | 456 |
| CPF fora da lista oficial | 453 |
| Resultado final divergente | 74 |
| Indicador de certificado divergente | 13 |
| Empate na última data | 7 |
| CPF nulo | 4 |
| **Total** | **4.807** |

### 11.2. Classificação por gravidade

| Gravidade | Ocorrências |
|---|---:|
| Média | 3.269 |
| Alta | 1.538 |
| **Total** | **4.807** |

### 11.3. Rastreabilidade

A estrutura de auditoria permite investigar as ocorrências considerando atributos como:

- Identificador do participante.
- Tipo de incompatibilidade.
- Gravidade.
- Diretoria.
- Responsável pela informação.
- Planilha de origem.
- Descrição da inconsistência.

Essa abordagem contribui para a governança dos dados, a identificação de problemas nas fontes e a priorização de ações corretivas.

As 4.807 ocorrências não representam necessariamente 4.807 participantes diferentes, uma vez que um mesmo identificador pode apresentar mais de uma incompatibilidade.

---

## 12. Dashboard — Power BI

O dashboard foi organizado em três páginas, direcionadas a diferentes necessidades de análise e acompanhamento.

### 12.1. Resultado das certificações

Apresenta uma visão consolidada dos resultados, permitindo acompanhar o volume de participantes, a distribuição das classificações e o desempenho das diretorias.

#### Principais indicadores

| Indicador | Resultado |
|---|---:|
| Total de inscritos | 75.781 |
| Certificados | 74.353 |
| Não certificados | 488 |
| Evadidos | 484 |
| Sem registro | 456 |
| Taxa de certificação exibida no dashboard | 98,71% |

#### Recursos analíticos

- Indicadores gerais de certificação.
- Distribuição das situações que exigem atenção.
- Top 5 diretorias por volume de certificados.
- Consulta individual dos resultados.
- Filtros por diretoria, responsável, situação e cargo.

![Resultado das certificações](./certification_results.png)

---

### 12.2. Auditoria de incompatibilidades

Página dedicada ao monitoramento da qualidade dos dados e à investigação das inconsistências identificadas durante o processamento.

#### Principais indicadores

| Indicador | Resultado |
|---|---:|
| Ocorrências identificadas | 4.807 |
| Identificadores distintos afetados | 4.752 |
| Registros sem CPF | 4 |
| Categorias de incompatibilidades | 9 |
| Ocorrências de gravidade alta | 1.538 |
| Ocorrências de gravidade média | 3.269 |

#### Recursos analíticos

- Distribuição das ocorrências por categoria.
- Classificação por gravidade.
- Detalhamento das incompatibilidades.
- Identificação das fontes de origem.
- Filtros por tipo, gravidade, diretoria e responsável.

![Auditoria de incompatibilidades](./data_quality_audit.png)

---

### 12.3. Ranking de desempenho das diretorias

Página destinada à análise comparativa do desempenho das diretorias, considerando os participantes com registro e vinculados às diretorias oficiais.

#### Principais indicadores

| Indicador | Resultado |
|---|---:|
| Diretorias avaliadas | 91 |
| Participantes com registro no ranking | 74.308 |
| Certificados no ranking | 73.337 |

#### Top 5 diretorias por taxa de certificação

| Posição | Diretoria | Taxa de certificação |
|---:|---|---:|
| 1 | São José dos Campos | 99,52% |
| 2 | São Vicente | 99,40% |
| 3 | Tupã | 99,32% |
| 4 | Sertãozinho | 99,28% |
| 5 | Suzano | 99,22% |

#### Recursos analíticos

- Ranking por taxa de certificação.
- Comparação entre diretorias.
- Composição dos resultados.
- Classificação completa das 91 diretorias.
- Filtros por diretoria e posição no ranking.

![Ranking das diretorias](./directorate_ranking.png)

---

## 13. Principais resultados e contribuições

O projeto permitiu:

- Processar 125.699 registros distribuídos em seis planilhas.
- Consolidar informações referentes a 75.781 participantes.
- Aplicar critérios consistentes de certificação.
- Identificar 4.807 ocorrências de incompatibilidades.
- Classificar inconsistências em nove categorias.
- Preservar a rastreabilidade das informações.
- Estruturar tabelas analíticas para consumo em ferramentas de BI.
- Avaliar o desempenho de 91 diretorias.
- Centralizar os resultados em um dashboard interativo.

A solução demonstra como técnicas de transformação, reconciliação e qualidade de dados podem contribuir para a confiabilidade das informações utilizadas na tomada de decisão.

---

## 14. Estrutura do repositório

```text
certification-analytics-duckdb-powerbi/
│
├── 00_carga.sql
├── 01_cpf.sql
├── 02_empilhar.sql
├── 03_diretorias.sql
├── 04_ultima_versao.sql
├── 05_resultado_final.sql
├── 06_incompatibilidades.sql
├── 07_ranking_diretorias.sql
├── 08_exportacao.sql
│
├── certification_results.png
├── data_quality_audit.png
├── directorate_ranking.png
│
├── dashboard.pbix
├── diário de decisões.txt
└── README.md
```

O diário de decisões complementa os scripts SQL, documentando os critérios e as escolhas técnicas realizadas durante o desenvolvimento.

---

## 15. Execução do projeto

### Pré-requisitos

- DuckDB.
- Power BI Desktop.
- Bases de dados compatíveis com a estrutura esperada pelos scripts SQL.

### Sequência de execução

1. Configurar os caminhos das bases de origem no script `00_carga.sql`.
2. Executar os scripts SQL na ordem numérica, de `00_carga.sql` até `08_exportacao.sql`, utilizando a mesma base DuckDB.
3. Conferir os resultados das transformações e validações.
4. Exportar as tabelas analíticas.
5. Configurar as fontes de dados no Power BI.
6. Atualizar o modelo e conferir os indicadores.

### Limitações de reprodução

As bases originais utilizadas no desenvolvimento do case não são disponibilizadas neste repositório.

Portanto, a reprodução integral do pipeline depende da disponibilização de dados compatíveis com os esquemas e formatos esperados pelos scripts.

Os scripts, a documentação e as visualizações permitem compreender a metodologia e a estrutura da solução.

---

## 16. Competências técnicas demonstradas

### SQL e Engenharia de Dados

- Desenvolvimento de pipelines ETL.
- Ingestão e consolidação de múltiplas fontes.
- Transformação e padronização de dados.
- Tratamento de duplicidades.
- Reconciliação de bases.
- Modularização de scripts SQL.
- Processamento analítico com DuckDB.

### Data Quality

- Validação de integridade dos dados.
- Identificação de inconsistências cadastrais.
- Auditoria de incompatibilidades.
- Classificação de ocorrências por gravidade.
- Rastreabilidade das informações.
- Documentação de decisões técnicas.

### Business Intelligence

- Modelagem dimensional.
- Desenvolvimento de tabelas fato e dimensão.
- Construção de indicadores de desempenho.
- Desenvolvimento de medidas DAX.
- Visualização de dados.
- Desenvolvimento de dashboards interativos.
- Análise comparativa e ranking.

### Competências analíticas

- Interpretação de regras de negócio.
- Resolução de problemas.
- Pensamento analítico.
- Validação de resultados.
- Documentação técnica.
- Comunicação de informações por meio de visualizações.

---

## 17. Possíveis evoluções

Como continuidade do projeto, podem ser implementadas as seguintes melhorias:

- Disponibilização de uma base sintética para reprodução do pipeline.
- Automação da execução sequencial dos scripts.
- Implementação de testes automatizados de qualidade de dados.
- Parametrização dos caminhos das fontes de dados.
- Desenvolvimento de logs de processamento.
- Monitoramento da evolução dos indicadores de qualidade.
- Processamento incremental de novas versões das planilhas.
- Integração com ferramentas de orquestração de pipelines.

---

## 18. Privacidade e confidencialidade

Este projeto possui finalidade educacional e de demonstração de competências técnicas.

A disponibilização pública dos materiais deve respeitar a confidencialidade das fontes de dados e a privacidade dos participantes.

As bases originais não integram a documentação pública do projeto.

---

## 19. Autor

**Johan Manochio Borges**

Analista de Dados | Business Intelligence | SQL | Power BI

Estudante de Big Data e Inteligência Analítica, com foco em análise de dados, Business Intelligence, transformação de dados e desenvolvimento de soluções analíticas.

[![GitHub](https://img.shields.io/badge/GitHub-Ochion-181717?style=for-the-badge&logo=github)](https://github.com/Ochion)

---

*Projeto desenvolvido em 2026 para demonstração de competências em análise, transformação, modelagem e qualidade de dados.*
