-- 11_pedidos_por_status.sql
-- Objetivo: quantos pedidos existem em cada status.
-- É também um diagnóstico: se "andamento" e "Em andamento"
-- aparecerem em linhas separadas, o vocabulário de status
-- ainda está inconsistente e precisa ser padronizado.
-- Tabelas: pedidos

USE AveroDB;
GO

SELECT
    status,
    COUNT(id_pedido) AS quantidade_status
FROM pedidos
GROUP BY status
ORDER BY quantidade_status DESC;
