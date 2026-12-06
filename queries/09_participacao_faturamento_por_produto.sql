-- 09_participacao_faturamento_por_produto.sql
-- Objetivo: faturamento de cada produto e sua participação
-- em % no faturamento total da loja.
-- Tabelas: produtos, itens_pedido, pedidos
-- Regra: só pedidos concluídos contam como faturamento.
-- Como funciona: a CTE calcula o faturamento por produto;
-- SUM(faturamento) OVER() é uma window function que soma
-- o faturamento de todos os produtos sem agrupar.

USE AveroDB;
GO

WITH faturamento_produtos AS (
    SELECT
        A.nome_produto,
        SUM(B.quantidade * B.preco_unitario) AS faturamento
    FROM produtos A
    JOIN itens_pedido B
        ON A.id_produto = B.id_produto
    JOIN pedidos C
        ON B.id_pedido = C.id_pedido
    WHERE C.status = 'Concluído'
    GROUP BY A.nome_produto
)
SELECT
    nome_produto,
    faturamento,
    SUM(faturamento) OVER() AS faturamento_total,
    ROUND(
        (faturamento * 100.0) / SUM(faturamento) OVER(),
        2
    ) AS participacao_percentual
FROM faturamento_produtos
ORDER BY participacao_percentual DESC;
