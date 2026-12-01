-- BLOCO C: empilhamento das 6 planilhas (premissas 4 e 5).
-- A data_base vem do nome da planilha (dezembro/2025), nao do horario de digitacao.
CREATE OR REPLACE TABLE stg_planilhas AS
WITH uniao AS (
    SELECT *, 'Valentina' AS responsavel, DATE '2025-12-01' AS data_base, '01.12.2025 Valentina' AS planilha FROM raw_valentina_01
    UNION ALL BY NAME
    SELECT *, 'Valentina' AS responsavel, DATE '2025-12-03' AS data_base, '03.12.2025 Valentina' AS planilha FROM raw_valentina_03
    UNION ALL BY NAME
    SELECT *, 'Valentina' AS responsavel, DATE '2025-12-05' AS data_base, '05.12.2025 Valentina' AS planilha FROM raw_valentina_05
    UNION ALL BY NAME
    SELECT *, 'Vanderleia' AS responsavel, DATE '2025-12-02' AS data_base, '02.12.2025 Vanderleia' AS planilha FROM raw_vanderleia_02
    UNION ALL BY NAME
    SELECT *, 'Vanderleia' AS responsavel, DATE '2025-12-04' AS data_base, '04.12.2025 Vanderleia' AS planilha FROM raw_vanderleia_04
    UNION ALL BY NAME
    SELECT *, 'Enzo' AS responsavel, DATE '2025-12-05' AS data_base, '05.12.2025 Enzo' AS planilha FROM raw_enzo_05
)
SELECT
    fn_cpf("CPF")                      AS cpf,
    TRIM("Nome completo do Cursista")  AS nome,
    TRIM("Diretoria de Ensino")        AS diretoria_original,
    TRY_CAST("% Frequência" AS DOUBLE) AS frequencia,
    TRIM("Resultado Final")            AS resultado_final,
    TRIM("Emitir Certificado")         AS emitir_certificado,
    responsavel,
    data_base,
    planilha
FROM uniao;