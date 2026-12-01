-- BLOCO E: uma linha por CPF (premissas 5 e 6).
-- Vale a planilha de data_base mais recente. Em empate (mesma data),
-- fica a de menor frequencia (conservador) e o CPF e sinalizado.
-- Sinalizadores guardados:
--   n_linhas       = quantas linhas o CPF tem no total
--   n_combinacoes  = quantas combinacoes distintas de Resultado Final + Emitir Certificado
--   n_na_data_max  = quantas linhas ha na data mais recente (maior que 1 = empate)
CREATE OR REPLACE TABLE stg_ultima_versao AS
WITH resumo AS (
    SELECT
        cpf,
        COUNT(*)                                                     AS n_linhas,
        MAX(data_base)                                               AS data_max,
        COUNT(DISTINCT resultado_final || '|' || emitir_certificado) AS n_combinacoes
    FROM stg_tratada
    WHERE cpf IS NOT NULL
    GROUP BY cpf
)
SELECT * EXCLUDE (rn)
FROM (
    SELECT
        t.*,
        r.n_linhas,
        r.n_combinacoes,
        COUNT(*) OVER (PARTITION BY t.cpf) AS n_na_data_max,
        ROW_NUMBER() OVER (
            PARTITION BY t.cpf
            ORDER BY t.frequencia ASC, t.responsavel, t.planilha
        ) AS rn
    FROM stg_tratada t
    JOIN resumo r ON r.cpf = t.cpf AND t.data_base = r.data_max
)
WHERE rn = 1;