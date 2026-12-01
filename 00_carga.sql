-- ============================================================
-- CASE GRANDES TALENTOS - SCRIPT DE COMPATIBILIZACAO (SQL / DuckDB)
-- Objetivo: consolidar as 6 planilhas dos gestores, conferir contra a
-- lista oficial de inscritos, calcular a certificacao e gerar as tabelas
-- do painel: f_resultado, d_cursista, d_diretoria, f_incompatibilidade.
--
-- PREMISSAS
-- 1. Fontes confiaveis: "Inscritos no Curso" (75.781) e "Diretorias" (91).
--    As 6 planilhas dos gestores sao a fonte a conferir.
-- 2. Universo do resultado = os inscritos. CPF que so aparece nas
--    planilhas fica fora do resultado e vai para incompatibilidades.
-- 3. Chave = CPF, padronizado em 12 digitos com zeros a esquerda.
--    Os identificadores do case tem 12 digitos (nao 11); nao ha
--    validacao de digito verificador.
-- 4. Todas as abas sao lidas como texto, para nao perder zeros nem
--    transformar CPF em notacao cientifica.
-- 5. CPF repetido: vale a planilha mais recente. A data vem do nome da
--    planilha (dia de dezembro/2025), nao do horario de digitacao.
-- 6. Empate (mesma data): escolha provisoria pela MENOR frequencia (criterio
--    conservador), e o CPF e listado como incompatibilidade para o gestor decidir.
-- 7. Status pela regra do programa, e nao pelo rotulo digitado:
--    sem registro | evadido (0%) | certificado (75% ou mais) |
--    nao certificado (entre 0% e 75%).
-- 8. Resultado Final e Emitir Certificado digitados pelos gestores sao
--    apenas conferidos contra o status calculado.
-- 9. Diretoria: padronizada para o formato oficial (maiusculas, sem
--    acento, sem prefixo "D.E.REG."). Erros de digitacao evidentes sao
--    corrigidos por uma tabela de-para explicita. Nomes sem
--    correspondencia oficial (SAO PAULO, PARANAPANEMA, RIBEIRAO PIRES,
--    LORENA) ficam sem diretoria e fora do ranking.
-- 10. Premissa a confirmar com o gestor: o nome longo da diretoria de
--     Taquaritinga e mapeado para TAQUARITINGA (unico oficial com
--     "TAQUAR").
-- 11. CPF nulo nao entra no resultado; e listado como incompatibilidade.
-- ============================================================

-- BLOCO A: carga. Aplica a premissa 4 (tudo lido como texto).
INSTALL excel;
LOAD excel;

CREATE OR REPLACE TABLE raw_inscritos AS
SELECT * FROM read_xlsx('dados/CASE-_Analista_de_Dados.xlsx', sheet='Inscritos no Curso', all_varchar=true);

CREATE OR REPLACE TABLE raw_diretorias AS
SELECT * FROM read_xlsx('dados/CASE-_Analista_de_Dados.xlsx', sheet='Diretorias', all_varchar=true);

CREATE OR REPLACE TABLE raw_valentina_01 AS
SELECT * FROM read_xlsx('dados/CASE-_Analista_de_Dados.xlsx', sheet='01.12.2025 Valentina', all_varchar=true);

CREATE OR REPLACE TABLE raw_valentina_03 AS
SELECT * FROM read_xlsx('dados/CASE-_Analista_de_Dados.xlsx', sheet='03.12.2025 Valentina', all_varchar=true);

CREATE OR REPLACE TABLE raw_valentina_05 AS
SELECT * FROM read_xlsx('dados/CASE-_Analista_de_Dados.xlsx', sheet='05.12.2025 Valentina', all_varchar=true);

CREATE OR REPLACE TABLE raw_vanderleia_02 AS
SELECT * FROM read_xlsx('dados/CASE-_Analista_de_Dados.xlsx', sheet='02.12.2025 Vanderleia', all_varchar=true);

CREATE OR REPLACE TABLE raw_vanderleia_04 AS
SELECT * FROM read_xlsx('dados/CASE-_Analista_de_Dados.xlsx', sheet='04.12.2025 Vanderleia', all_varchar=true);

CREATE OR REPLACE TABLE raw_enzo_05 AS
SELECT * FROM read_xlsx('dados/CASE-_Analista_de_Dados.xlsx', sheet='05.12.2025 Enzo', all_varchar=true);
