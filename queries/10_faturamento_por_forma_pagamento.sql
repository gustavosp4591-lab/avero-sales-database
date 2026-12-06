-- 10_faturamento_por_forma_pagamento.sql
-- Objetivo: faturamento da loja por forma de pagamento.
-- Tabelas: pedidos, itens_pedido
-- Regra: só pedidos concluídos contam como faturamento.

USE AveroDB;
GO

SELECT
    A.forma_pagamento,
    SUM(B.quantidade * B.preco_unitario) AS faturamento
FROM pedidos A
JOIN itens_pedido B
    ON A.id_pedido = B.id_pedido
WHERE A.status = 'Concluído'
GROUP BY A.forma_pagamento
ORDER BY faturamento DESC;
