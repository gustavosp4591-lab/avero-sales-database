-- 02_total_gasto_por_cliente.sql
-- Objetivo: quanto cada cliente já gastou na loja.
-- Tabelas: clientes, pedidos, itens_pedido
-- Regra: só pedidos concluídos contam como gasto.

USE AveroDB;
GO

SELECT
    A.id_cliente,
    A.nome,
    SUM(C.preco_unitario * C.quantidade) AS Total_gasto
FROM clientes A
JOIN pedidos B
    ON A.id_cliente = B.id_cliente
JOIN itens_pedido C
    ON B.id_pedido = C.id_pedido
WHERE B.status = 'Concluído'
GROUP BY A.id_cliente, A.nome
ORDER BY Total_gasto DESC;
