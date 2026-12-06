-- 06_faturamento_por_categoria.sql
-- Objetivo: faturamento da loja por categoria de produto.
-- Tabelas: produtos, itens_pedido, pedidos
-- Regra: só pedidos concluídos contam como faturamento.

USE AveroDB;
GO

SELECT
    A.categoria,
    SUM(B.quantidade * B.preco_unitario) AS Faturamento
FROM produtos A
JOIN itens_pedido B
    ON A.id_produto = B.id_produto
JOIN pedidos C
    ON B.id_pedido = C.id_pedido
WHERE C.status = 'Concluído'
GROUP BY A.categoria
ORDER BY Faturamento DESC;
