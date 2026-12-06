-- 04_ticket_medio_por_mes.sql
-- Objetivo: ticket médio (valor médio por pedido) de cada mês.
-- Tabelas: pedidos, itens_pedido
-- Regra: só pedidos concluídos contam.
-- Como funciona: a CTE calcula o valor total de cada pedido;
-- o SELECT principal tira a média desses valores por mês.

USE AveroDB;
GO

WITH Pedidos_calculados AS (
    SELECT
        A.id_pedido,
        A.data_pedido,
        SUM(B.preco_unitario * B.quantidade) AS valor_pedidos
    FROM pedidos A
    JOIN itens_pedido B
        ON A.id_pedido = B.id_pedido
    WHERE A.status = 'Concluído'
    GROUP BY A.id_pedido, A.data_pedido
)
SELECT
    MONTH(data_pedido) AS mes,
    ROUND(AVG(valor_pedidos), 2) AS media
FROM Pedidos_calculados
GROUP BY MONTH(data_pedido)
ORDER BY MONTH(data_pedido);
