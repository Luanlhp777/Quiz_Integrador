
-- ============================================================
-- PROJETO: Quiz Integrador
-- ARQUIVO: consultas_ranking.sql
-- REQUISITOS: RF16, RF17 e RF18
--
-- OBJETIVO:
-- Exibir o ranking geral dos alunos.
--
-- REGRAS:
-- 1. Somar as pontuações dos quizzes das disciplinas.
-- 2. Considerar apenas uma tentativa válida por quiz.
-- 3. Não somar duas vezes um quiz que foi refeito.
-- 4. Alunos empatados recebem a mesma posição.
-- 5. Exibir todos os alunos, sem limite de resultados.
-- 6. Professores não participam da classificação.
--
-- OBSERVAÇÃO:
-- A consulta apenas lê os dados do banco.
-- ============================================================

USE quiz_ds_db;


-- ============================================================
-- ETAPA 01 - IDENTIFICAR A ÚLTIMA TENTATIVA POR QUIZ
--
-- ROW_NUMBER():
-- Numera as tentativas de cada aluno em cada quiz.
--
-- PARTITION BY:
-- Separa os registros por aluno e quiz.
--
-- A tentativa mais recente recebe o número 1.
-- ============================================================

WITH ultimas_tentativas AS (

    SELECT
        usuario_id,
        quiz_id,
        pontuacao_total,
        status,

        ROW_NUMBER() OVER (
            PARTITION BY usuario_id, quiz_id
            ORDER BY data_hora_inicio DESC, id DESC
        ) AS numero

    FROM tentativa
),


-- ============================================================
-- PROJETO: Quiz Integrador
-- ARQUIVO: consultas_ranking.sql
-- REQUISITOS: RF16, RF17 e RF18
--
-- OBJETIVO:
-- Exibir o ranking geral dos alunos.
--
-- REGRAS:
-- 1. Somar as pontuações dos quizzes das disciplinas.
-- 2. Considerar a última tentativa finalizada por quiz.
-- 3. Não somar duas vezes um quiz que foi refeito.
-- 4. Alunos empatados recebem a mesma posição.
-- 5. Exibir todos os alunos, sem limite de resultados.
-- 6. Professores não participam da classificação.
--
-- OBSERVAÇÃO:
-- Esta consulta apenas lê os dados do banco.
-- A regra de substituição durante um refazer em
-- andamento ainda precisa ser validada (RF14).
-- ============================================================

USE quiz_ds_db;


-- ============================================================
-- ETAPA 01 - IDENTIFICAR A ÚLTIMA TENTATIVA FINALIZADA
--
-- ROW_NUMBER():
-- Numera as tentativas de cada aluno em cada quiz.
--
-- PARTITION BY:
-- Separa os registros por aluno e quiz.
--
-- Consideramos somente tentativas finalizadas.
-- A mais recente recebe o número 1.
-- ============================================================

WITH ultimas_tentativas AS (

    SELECT
        usuario_id,
        quiz_id,
        pontuacao_total,

        ROW_NUMBER() OVER (
            PARTITION BY usuario_id, quiz_id
            ORDER BY data_hora_fim DESC, id DESC
        ) AS numero

    FROM tentativa

    -- Ignora tentativas em andamento.
    WHERE status = 'FINALIZADA'
),


-- ============================================================
-- ETAPA 02 - SOMAR AS PONTUAÇÕES
--
-- SUM():
-- Soma os pontos dos diferentes quizzes.
--
-- GROUP BY:
-- Agrupa as pontuações por aluno.
--
-- numero = 1:
-- Seleciona somente a última tentativa
-- finalizada de cada aluno em cada quiz.
-- ============================================================

pontuacoes AS (

    SELECT
        usuario_id,
        SUM(pontuacao_total) AS pontuacao

    FROM ultimas_tentativas

    WHERE numero = 1

    GROUP BY usuario_id
)


-- ============================================================
-- ETAPA 03 - MONTAR O RANKING GERAL
--
-- RANK():
-- Calcula a posição dos alunos.
-- Pontuações iguais recebem a mesma posição.
--
-- LEFT JOIN:
-- Inclui alunos sem tentativas finalizadas.
--
-- COALESCE():
-- Substitui pontuações NULL por zero.
-- ============================================================

SELECT
    RANK() OVER (
        ORDER BY COALESCE(p.pontuacao, 0) DESC
    ) AS posicao,

    u.id AS alunoId,
    u.nome AS nome,

    COALESCE(p.pontuacao, 0) AS pontuacao

FROM usuario AS u

LEFT JOIN pontuacoes AS p
    ON p.usuario_id = u.id

-- Professores não participam do ranking.
WHERE u.tipo = 'ALUNO'

-- Ordena pela posição e pelo nome.
ORDER BY posicao, u.nome, u.id;

-- ============================================================
-- ETAPA 02 - SOMAR AS PONTUAÇÕES
--
-- SUM():
-- Soma os pontos obtidos nos diferentes quizzes.
--
-- GROUP BY:
-- Agrupa as pontuações por aluno.
--
-- Apenas a tentativa mais recente de cada quiz
-- pode contribuir para a pontuação do aluno.
--
-- Tentativas em andamento não geram pontos.
-- ============================================================

pontuacoes AS (

    SELECT
        usuario_id,
        SUM(pontuacao_total) AS pontuacao

    FROM ultimas_tentativas

    WHERE numero = 1
      AND status = 'FINALIZADA'

    GROUP BY usuario_id
)


-- ============================================================
-- ETAPA 03 - MONTAR O RANKING GERAL
--
-- RANK():
-- Calcula a posição de cada aluno.
-- Alunos com a mesma pontuação recebem a
-- mesma posição no ranking.
--
-- LEFT JOIN:
-- Permite listar também alunos que ainda
-- não possuem quizzes finalizados.
--
-- COALESCE():
-- Substitui valores NULL por zero.
-- ============================================================

SELECT
    RANK() OVER (
        ORDER BY COALESCE(p.pontuacao, 0) DESC
    ) AS posicao,

    u.id AS alunoId,
    u.nome AS nome,

    COALESCE(p.pontuacao, 0) AS pontuacao

FROM usuario AS u

LEFT JOIN pontuacoes AS p
    ON p.usuario_id = u.id

-- Considera somente alunos.
WHERE u.tipo = 'ALUNO'

-- Organiza pela classificação.
ORDER BY posicao, u.nome, u.id;
