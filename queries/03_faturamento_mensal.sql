-- 03_faturamento_mensal.sql
-- Objetivo: faturamento da loja por mês e ano.
-- Tabelas: pedidos, itens_pedido
-- Regra: só pedidos concluídos contam como faturamento.

USE AveroDB;
GO

SELECT
    YEAR(A.data_pedido) AS ANO,
    MONTH(A.data_pedido) AS MES,
    SUM(B.preco_unitario * B.quantidade) AS Faturamento
FROM pedidos A
JOIN itens_pedido B
    ON A.id_pedido = B.id_pedido
WHERE A.status = 'Concluído'
GROUP BY YEAR(A.data_pedido), MONTH(A.data_pedido)
ORDER BY ANO, MES;
