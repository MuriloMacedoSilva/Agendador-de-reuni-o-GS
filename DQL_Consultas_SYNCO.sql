\rtf1\ansi\ansicpg1252\cocoartf2865
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fswiss\fcharset0 Helvetica;}
{\colortbl;\red255\green255\blue255;}
{\*\expandedcolortbl;;}
\paperw11900\paperh16840\margl1440\margr1440\vieww11520\viewh8400\viewkind0
\pard\tx720\tx1440\tx2160\tx2880\tx3600\tx4320\tx5040\tx5760\tx6480\tx7200\tx7920\tx8640\pardirnatural\partightenfactor0

\f0\fs24 \cf0 -- SCRIPT DQL/DRS - CONSULTAS PARA TOMADA DE DECIS\'c3O (40 PONTOS)\
\
-- 1. Consulta Simples (SELECT/FROM/WHERE/ORDER BY)\
-- Objetivo: Identificar projetos em andamento, ordenados pelo in\'edcio.\
SELECT\
    NM_PROJETO,\
    DS_STATUS,\
    VL_ORCAMENTO,\
    DT_INICIO\
FROM\
    TB_PROJETO\
WHERE\
    DS_STATUS = 'Em Andamento'\
ORDER BY\
    DT_INICIO DESC;\
\
\
-- 2. Consulta com Jun\'e7\'e3o (JOIN)\
-- Objetivo: Listar o nome completo dos usu\'e1rios e o setor que eles pertencem.\
SELECT\
    U.NM_PRIMEIRO || ' ' || U.NM_SOBRENOME AS "Nome Completo",\
    S.NM_SETOR\
FROM\
    TB_USUARIO U\
INNER JOIN\
    TB_SETOR S ON U.ID_SETOR = S.ID_SETOR\
ORDER BY\
    S.NM_SETOR, "Nome Completo";\
\
\
-- 3. Consulta com Agrupamento (GROUP BY e Fun\'e7\'e3o de Grupo COUNT)\
-- Objetivo: Contar quantos projetos cada usu\'e1rio est\'e1 participando (gest\'e3o de carga de trabalho).\
SELECT\
    U.NM_PRIMEIRO || ' ' || U.NM_SOBRENOME AS "Participante",\
    COUNT(PP.ID_PROJETO) AS "Total de Projetos"\
FROM\
    TB_USUARIO U\
INNER JOIN\
    TB_PROJETO_PARTICIPANTE PP ON U.ID_USUARIO = PP.ID_USUARIO\
GROUP BY\
    U.NM_PRIMEIRO, U.NM_SOBRENOME\
ORDER BY\
    "Total de Projetos" DESC;\
\
\
-- 4. Consulta com Filtro de Agrupamento (HAVING e JOIN)\
-- Objetivo: Identificar setores que t\'eam mais de duas participa\'e7\'f5es totais em projetos (foco estrat\'e9gico).\
SELECT\
    S.NM_SETOR,\
    COUNT(PP.ID_PROJETO) AS "Total de Participacoes em Projetos"\
FROM\
    TB_SETOR S\
INNER JOIN\
    TB_USUARIO U ON S.ID_SETOR = U.ID_SETOR\
INNER JOIN\
    TB_PROJETO_PARTICIPANTE PP ON U.ID_USUARIO = PP.ID_USUARIO\
GROUP BY\
    S.NM_SETOR\
HAVING\
    COUNT(PP.ID_PROJETO) > 2\
ORDER BY\
    "Total de Participacoes em Projetos" DESC;