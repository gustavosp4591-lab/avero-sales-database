-- 01_total_pedidos_por_cliente.sql
-- Objetivo: contar quantos pedidos cada cliente fez,
-- incluindo clientes que nunca fizeram pedido.
-- Tabelas: clientes, pedidos
-- Regra: LEFT JOIN para clientes sem pedido não sumirem da lista.

USE AveroDB;
GO

SELECT
    A.id_cliente,
    A.nome,
    COUNT(B.id_pedido) AS Total_pedidos
FROM clientes A
LEFT JOIN pedidos B
    ON A.id_cliente = B.id_cliente
GROUP BY A.id_cliente, A.nome
ORDER BY Total_pedidos DESC;
