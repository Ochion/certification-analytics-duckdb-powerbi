-- BLOCO D: diretorias e rotulos (premissas 8 e 9).

-- Texto padrao: maiusculas, sem acento, qualquer espaco/tabulacao vira um espaco.
CREATE OR REPLACE MACRO fn_texto(x) AS
    trim(regexp_replace(upper(strip_accents(x)), '\s+', ' ', 'g'));

-- Diretoria: texto padrao + remocao do prefixo (D.E.REG., D.E.RG., D.E. REG.,
-- D.DE E.REG., D.ENS REG., com ou sem espaco depois do prefixo).
CREATE OR REPLACE MACRO fn_diretoria(x) AS
    trim(regexp_replace(fn_texto(x),
        '^D\.\s*(?:DE\s+|ENS\s+)?(?:E\.)?\s*R(?:E)?G\.\s*', ''));

-- Dimensao oficial (91 diretorias). A tabela original tem 41 nomes com espacos sobrando.
CREATE OR REPLACE TABLE d_diretoria AS
SELECT
    fn_texto("DIRETORIA")                            AS diretoria,
    CAST(CAST("Total Servidores" AS DOUBLE) AS INTEGER) AS total_servidores
FROM raw_diretorias;

-- De-para explicito: erros de digitacao evidentes e nomes equivalentes.
-- PARANAPANEMA, SAO PAULO, RIBEIRAO PIRES e LORENA NAO sao mapeados (decisao: nao assumir).
-- TAQUARITINGA e uma suposicao a confirmar com o gestor.
CREATE OR REPLACE TABLE depara_diretoria (de VARCHAR, para VARCHAR);
INSERT INTO depara_diretoria VALUES
    ('CAIERIRAS',                      'CAIEIRAS'),
    ('CAIERAS',                        'CAIEIRAS'),
    ('PINDAMONHAGABA',                 'PINDAMONHANGABA'),
    ('GUARULHOS NOTE',                 'GUARULHOS NORTE'),
    ('RIEBIRAO PRETO',                 'RIBEIRAO PRETO'),
    ('REGIAO JAU',                     'JAU'),
    ('SAO JOAO DA BOA DA VISTA',       'SAO JOAO DA BOA VISTA'),
    ('SUL1',                           'SUL 1'),
    ('DE.PF.MARILDA A.B.PERIA TAQUAR', 'TAQUARITINGA');

-- Planilhas tratadas: diretoria padronizada, sinalizador de diretoria oficial
-- e rotulos dos gestores padronizados (Apovado -> APROVADO; NAO sem acento).
CREATE OR REPLACE TABLE stg_tratada AS
SELECT
    t.cpf,
    t.nome,
    t.diretoria_original,
    t.diretoria,
    (d.diretoria IS NOT NULL)          AS diretoria_oficial,
    t.frequencia,
    CASE WHEN fn_texto(t.resultado_final) = 'APOVADO' THEN 'APROVADO'
         ELSE fn_texto(t.resultado_final) END AS resultado_final,
    fn_texto(t.emitir_certificado)     AS emitir_certificado,
    t.responsavel,
    t.data_base,
    t.planilha
FROM (
    SELECT s.*,
           COALESCE(dp.para, fn_diretoria(s.diretoria_original)) AS diretoria
    FROM stg_planilhas s
    LEFT JOIN depara_diretoria dp
           ON dp.de = fn_diretoria(s.diretoria_original)
) t
LEFT JOIN d_diretoria d ON d.diretoria = t.diretoria;