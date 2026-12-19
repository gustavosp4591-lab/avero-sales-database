-- 12_clientes_acima_da_media.sql
-- Objetivo: quais clientes gastaram acima da média de gasto por cliente.
-- Tabelas: clientes, pedidos, itens_pedido
-- Regra: só pedidos concluídos contam como gasto.
-- Técnica: duas CTEs (total por cliente + média geral) e CROSS JOIN
--          para colar a média (uma linha só) em cada cliente.
-- Autor: Gustavo da Cruz Carvalho — escrita e validada no SSMS em 12/12/2026.
-- Resultado validado: 5 clientes acima da média de R$ 4.848,82
--   Cecilia Machado R$ 17.400,00 | Lucas Santos R$ 15.200,00
--   Juliana Ferreira R$ 12.600,00 | João Carvalho R$ 9.200,00
--   Bianca dos Anjos R$ 5.000,00

USE AveroDB;
GO

WITH TotalClientes AS (
    SELECT
        A.id_cliente,
        A.nome,
        SUM(C.quantidade * C.preco_unitario) AS TotalVendas
    FROM clientes A
    JOIN pedidos B
        ON A.id_cliente = B.id_cliente
    JOIN itens_pedido C
        ON B.id_pedido = C.id_pedido
    WHERE B.status = 'Concluído'
    GROUP BY A.id_cliente, A.nome
),
MediaGeral AS (
    -- Média geral é um número só: AVG sem GROUP BY.
    -- Com GROUP BY por cliente, cada cliente viraria a própria média.
    SELECT AVG(TotalVendas) AS Media
    FROM TotalClientes
)
SELECT
    A.id_cliente,
    A.nome,
    A.TotalVendas,
    B.Media
FROM TotalClientes A
CROSS JOIN MediaGeral B  -- CROSS JOIN não tem ON: cruza tudo; com 1 linha, só cola a média
WHERE A.TotalVendas > B.Media
ORDER BY A.TotalVendas DESC;
