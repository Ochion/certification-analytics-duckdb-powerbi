-- 07. RANKING DAS DIRETORIAS
-- Taxa = certificados / cursistas com registro na diretoria oficial.
-- Diretorias sem registros permanecem na tabela, mas sem posicao.

CREATE OR REPLACE TABLE f_ranking_diretoria AS
WITH indicadores AS (
    SELECT diretoria,
           COUNT(*) AS cursistas_com_registro,
           COUNT(*) FILTER (WHERE status_calculado = 'CERTIFICADO') AS certificados,
           COUNT(*) FILTER (WHERE status_calculado = 'EVADIDO') AS evadidos,
           COUNT(*) FILTER (WHERE status_calculado = 'NAO CERTIFICADO') AS nao_certificados
    FROM f_resultado
    WHERE tem_registro AND diretoria_oficial IS TRUE
    GROUP BY diretoria
), base AS (
    SELECT d.diretoria, d.total_servidores,
           COALESCE(i.cursistas_com_registro, 0) AS cursistas_com_registro,
           COALESCE(i.certificados, 0) AS certificados,
           COALESCE(i.evadidos, 0) AS evadidos,
           COALESCE(i.nao_certificados, 0) AS nao_certificados,
           CASE WHEN i.cursistas_com_registro > 0
                THEN i.certificados::DOUBLE / i.cursistas_com_registro
                ELSE NULL END AS taxa_certificacao
    FROM d_diretoria d
    LEFT JOIN indicadores i ON d.diretoria = i.diretoria
)
SELECT *,
       CASE WHEN cursistas_com_registro > 0
            THEN RANK() OVER (ORDER BY taxa_certificacao DESC)
            ELSE NULL END AS posicao_ranking
FROM base;
