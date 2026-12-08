-- 11_pedidos_por_status.sql
-- Objetivo: quantos pedidos existem em cada status.
-- O vocabulário de status é padronizado ('Concluído',
-- 'Em andamento', 'Cancelado') e protegido por CHECK.
-- Tabelas: pedidos

USE AveroDB;
GO

SELECT
    status,
    COUNT(id_pedido) AS quantidade_status
FROM pedidos
GROUP BY status
ORDER BY quantidade_status DESC;
