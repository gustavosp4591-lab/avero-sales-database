-- 05_produtos_mais_vendidos.sql
-- Objetivo: produtos mais vendidos por quantidade.
-- Tabelas: produtos, itens_pedido, pedidos
-- Regra: só itens de pedidos concluídos contam como vendidos.

USE AveroDB;
GO

SELECT
    A.id_produto,
    A.nome_produto,
    SUM(B.quantidade) AS Mais_vendidos
FROM produtos A
JOIN itens_pedido B
    ON A.id_produto = B.id_produto
JOIN pedidos C
    ON B.id_pedido = C.id_pedido
WHERE C.status = 'Concluído'
GROUP BY A.id_produto, A.nome_produto
ORDER BY Mais_vendidos DESC;
