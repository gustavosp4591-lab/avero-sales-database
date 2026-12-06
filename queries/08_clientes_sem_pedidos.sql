-- 08_clientes_sem_pedidos.sql
-- Objetivo: identificar clientes cadastrados
-- que nunca realizaram uma compra.
-- Tabelas: clientes, pedidos
-- Regra: LEFT JOIN + IS NULL. Nunca use = NULL:
-- comparar com = NULL sempre dá falso e a query volta vazia.

USE AveroDB;
GO

SELECT
    A.id_cliente,
    A.nome
FROM clientes A
LEFT JOIN pedidos B
    ON A.id_cliente = B.id_cliente
WHERE B.id_pedido IS NULL;
