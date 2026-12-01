-- BLOCO B: padronizacao do CPF (premissas 3 e 4).
-- O CPF e convertido para numero e de volta para texto, completando
-- com zeros a esquerda ate 12 digitos. Valor vazio ou invalido vira NULL.
CREATE OR REPLACE MACRO fn_cpf(x) AS
    lpad(CAST(CAST(TRY_CAST(TRIM(x) AS DOUBLE) AS BIGINT) AS VARCHAR), 12, '0');

-- Inscritos com CPF padronizado (fonte confiavel; universo do resultado).
CREATE OR REPLACE TABLE stg_inscritos AS
SELECT
    fn_cpf("CPF")                    AS cpf,
    TRIM("Nome completo do Cursista") AS nome,
    TRIM("Cargo")                     AS cargo
FROM raw_inscritos;