-- 05. RESULTADO FINAL
-- Usa a lista de inscritos como universo oficial e a ultima versao de cada CPF.
-- Pre-requisito: executar os scripts 00 a 04.

CREATE OR REPLACE TABLE d_cursista AS
SELECT cpf, nome, cargo
FROM stg_inscritos;

CREATE OR REPLACE TABLE d_responsavel AS
SELECT DISTINCT responsavel
FROM stg_planilhas
WHERE responsavel IS NOT NULL;

-- Uma linha por inscrito. A frequencia determina o status, nao o rotulo do gestor.
CREATE OR REPLACE TABLE f_resultado AS
SELECT
    i.cpf,
    i.nome,
    i.cargo,
    u.nome AS nome_informado_gestor,
    u.diretoria,
    u.diretoria_oficial,
    u.frequencia,
    u.resultado_final AS resultado_informado,
    u.emitir_certificado AS certificado_informado,
    u.responsavel,
    u.data_base,
    u.planilha,
    COALESCE(u.n_linhas, 0) AS quantidade_registros,
    COALESCE(u.n_combinacoes, 0) AS combinacoes_resultado_certificado,
    COALESCE(u.n_na_data_max, 0) AS registros_na_ultima_data,
    CASE
        WHEN u.cpf IS NULL THEN 'SEM REGISTRO'
        WHEN u.frequencia IS NULL THEN 'FREQUENCIA INVALIDA'
        WHEN u.frequencia = 0 THEN 'EVADIDO'
        WHEN u.frequencia >= 0.75 THEN 'CERTIFICADO'
        ELSE 'NAO CERTIFICADO'
    END AS status_calculado,
    (u.cpf IS NOT NULL) AS tem_registro,
    (u.frequencia >= 0.75) AS elegivel_certificado
FROM stg_inscritos i
LEFT JOIN stg_ultima_versao u ON i.cpf = u.cpf;
