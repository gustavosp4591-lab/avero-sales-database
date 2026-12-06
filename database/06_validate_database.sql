USE AveroDB;
GO

SELECT
    (SELECT COUNT(*) FROM dbo.clientes) AS total_clientes,
    (SELECT COUNT(*) FROM dbo.produtos) AS total_produtos,
    (SELECT COUNT(*) FROM dbo.pedidos) AS total_pedidos,
    (SELECT COUNT(*) FROM dbo.itens_pedido) AS total_itens_pedido;


-- 2. Verificar pedidos sem cliente correspondente

SELECT
    P.id_pedido,
    P.id_cliente
FROM dbo.pedidos P
LEFT JOIN dbo.clientes C
    ON P.id_cliente = C.id_cliente
WHERE C.id_cliente IS NULL;


-- 3. Verificar itens sem pedido correspondente

SELECT
    I.id_pedido,
    I.id_produto
FROM dbo.itens_pedido I
LEFT JOIN dbo.pedidos P
    ON I.id_pedido = P.id_pedido
WHERE P.id_pedido IS NULL;


-- 4. Verificar itens sem produto correspondente

SELECT
    I.id_pedido,
    I.id_produto
FROM dbo.itens_pedido I
LEFT JOIN dbo.produtos PR
    ON I.id_produto = PR.id_produto
WHERE PR.id_produto IS NULL;


-- 5. Produtos com estoque negativo

SELECT *
FROM dbo.produtos
WHERE estoque < 0;


-- 6. Pedidos com frete negativo

SELECT *
FROM dbo.pedidos
WHERE frete < 0;


-- 7. Produtos com preço inválido

SELECT *
FROM dbo.produtos
WHERE preco_produto <= 0;


-- 8. Itens com quantidade ou preço inválido

SELECT *
FROM dbo.itens_pedido
WHERE quantidade <= 0
   OR preco_unitario <= 0;