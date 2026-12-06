-- 07_estoque_baixo.sql
-- Objetivo: listar produtos com estoque baixo (menos de 10 unidades)
-- para planejar a reposição.
-- Tabelas: produtos
-- Regra: estoque < 10, do mais crítico (menor estoque) para o menos crítico.

USE AveroDB;
GO

SELECT
    nome_produto,
    categoria,
    marca,
    estoque
FROM produtos
WHERE estoque < 10
ORDER BY estoque ASC;
