-- 08. EXPORTACAO PARA O POWER BI
-- Criar previamente a pasta 'saida' na raiz do projeto.
-- Executar somente apos a validacao dos scripts 05 a 07.

COPY f_resultado TO 'saida/f_resultado.csv' (HEADER, DELIMITER ',');
COPY f_incompatibilidade TO 'saida/f_incompatibilidade.csv' (HEADER, DELIMITER ',');
COPY d_cursista TO 'saida/d_cursista.csv' (HEADER, DELIMITER ',');
COPY d_diretoria TO 'saida/d_diretoria.csv' (HEADER, DELIMITER ',');
COPY d_responsavel TO 'saida/d_responsavel.csv' (HEADER, DELIMITER ',');
COPY f_ranking_diretoria TO 'saida/f_ranking_diretoria.csv' (HEADER, DELIMITER ',');
