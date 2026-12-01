-- 06. INCOMPATIBILIDADES
-- Uma linha por ocorrencia. O mesmo CPF pode ter mais de um problema.
-- Os conflitos historicos e os erros da ultima versao sao categorias distintas.

CREATE OR REPLACE TABLE f_incompatibilidade AS
WITH ocorrencias AS (
    -- CPF ausente nas planilhas dos gestores.
    SELECT CAST(NULL AS VARCHAR) AS cpf, 'CPF_NULO' AS tipo_incompatibilidade,
           'ALTA' AS gravidade, 'Registro sem CPF.' AS descricao,
           responsavel, planilha, data_base, diretoria_original AS diretoria
    FROM stg_planilhas WHERE cpf IS NULL

    UNION ALL
    -- CPF nao localizado na lista oficial.
    SELECT u.cpf, 'CPF_FORA_DA_LISTA_OFICIAL', 'ALTA',
           'CPF nao consta na lista oficial de inscritos.',
           u.responsavel, u.planilha, u.data_base, u.diretoria
    FROM stg_ultima_versao u
    LEFT JOIN stg_inscritos i ON u.cpf = i.cpf
    WHERE i.cpf IS NULL

    UNION ALL
    -- Inscrito sem frequencia registrada.
    SELECT f.cpf, 'INSCRITO_SEM_REGISTRO', 'MEDIA',
           'Inscrito sem registro nas planilhas dos gestores.',
           CAST(NULL AS VARCHAR), CAST(NULL AS VARCHAR),
           CAST(NULL AS DATE), CAST(NULL AS VARCHAR)
    FROM f_resultado f WHERE NOT f.tem_registro

    UNION ALL
    -- Empate na data mais recente; escolha conservadora e provisoria.
    SELECT u.cpf, 'EMPATE_NA_ULTIMA_DATA', 'MEDIA',
           'Mais de um registro na data mais recente; selecao provisoria.',
           u.responsavel, u.planilha, u.data_base, u.diretoria
    FROM stg_ultima_versao u WHERE u.n_na_data_max > 1

    UNION ALL
    -- Mudanca nos rotulos entre versoes.
    SELECT u.cpf, 'CONFLITO_ENTRE_VERSOES', 'ALTA',
           'Combinacoes diferentes de resultado e emissao entre versoes.',
           u.responsavel, u.planilha, u.data_base, u.diretoria
    FROM stg_ultima_versao u WHERE u.n_combinacoes > 1

    UNION ALL
    -- Diretoria nao encontrada no cadastro oficial.
    SELECT u.cpf, 'DIRETORIA_NAO_OFICIAL', 'MEDIA',
           'Diretoria nao encontrada no cadastro oficial.',
           u.responsavel, u.planilha, u.data_base, u.diretoria
    FROM stg_ultima_versao u WHERE u.diretoria_oficial IS NOT TRUE

    UNION ALL
    -- Resultado informado diferente da regra de frequencia.
    SELECT u.cpf, 'RESULTADO_FINAL_DIVERGENTE', 'ALTA',
           'Resultado informado diverge da regra de frequencia.',
           u.responsavel, u.planilha, u.data_base, u.diretoria
    FROM stg_ultima_versao u
    WHERE u.resultado_final IS DISTINCT FROM
          CASE WHEN u.frequencia >= 0.75 THEN 'APROVADO'
               WHEN u.frequencia = 0 THEN 'EVADIDO'
               ELSE 'REPROVADO' END

    UNION ALL
    -- Indicador de certificado diferente da regra de frequencia.
    SELECT u.cpf, 'INDICADOR_CERTIFICADO_DIVERGENTE', 'ALTA',
           'Indicador de certificado diverge da regra de frequencia.',
           u.responsavel, u.planilha, u.data_base, u.diretoria
    FROM stg_ultima_versao u
    WHERE u.emitir_certificado IS DISTINCT FROM
          CASE WHEN u.frequencia >= 0.75 THEN 'SIM' ELSE 'NAO' END

    UNION ALL
    -- Nome diferente do cadastro oficial, apos normalizacao textual.
    SELECT u.cpf, 'NOME_DIVERGENTE', 'MEDIA',
           'Nome do gestor diverge do nome cadastrado na lista oficial.',
           u.responsavel, u.planilha, u.data_base, u.diretoria
    FROM stg_ultima_versao u
    JOIN stg_inscritos i ON u.cpf = i.cpf
    WHERE fn_texto(u.nome) IS DISTINCT FROM fn_texto(i.nome)
)
SELECT ROW_NUMBER() OVER (ORDER BY tipo_incompatibilidade, cpf NULLS FIRST, planilha) AS id_ocorrencia,
       *
FROM ocorrencias;
