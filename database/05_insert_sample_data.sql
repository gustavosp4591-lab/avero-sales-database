SET NOCOUNT ON;
SET XACT_ABORT ON;

DECLARE @MaiorIdProdutoAntes INT;

BEGIN TRY
    BEGIN TRANSACTION;

    -- Proteção contra execução duplicada
    IF EXISTS (
        SELECT 1
        FROM dbo.clientes
        WHERE email LIKE 'cliente[0-9][0-9]@averostore.com'
    )
    BEGIN
        ;THROW 50001, 'Os dados de exemplo ja foram inseridos. Nao execute este arquivo novamente.', 1;
    END;

    -- Guardar o último ID de produto antes das novas inserções
    SELECT @MaiorIdProdutoAntes = ISNULL(MAX(id_produto), 0)
    FROM dbo.produtos;


    /* =========================================
       1. INSERIR 50 CLIENTES
       ========================================= */

    INSERT INTO dbo.clientes
        (nome, email, endereco, cpf, telefone, data_cadastro)
    SELECT
        nome,
        CONCAT('cliente', RIGHT('00' + CAST(numero AS VARCHAR(2)), 2), '@averostore.com'),
        CONCAT('Rua das Flores, ', 100 + numero),
        CONCAT('900000000', RIGHT('00' + CAST(numero AS VARCHAR(2)), 2)),
        CONCAT('1199000', RIGHT('0000' + CAST(numero AS VARCHAR(4)), 4)),
        DATEADD(DAY, -numero, CONVERT(DATE, GETDATE()))
    FROM (VALUES
        (1, 'Ana Souza'),
        (2, 'Pedro Oliveira'),
        (3, 'Lucas Santos'),
        (4, 'Mariana Costa'),
        (5, 'Rafael Almeida'),
        (6, 'Juliana Ferreira'),
        (7, 'Gabriel Lima'),
        (8, 'Beatriz Rodrigues'),
        (9, 'Matheus Gomes'),
        (10, 'Camila Martins'),
        (11, 'Felipe Ribeiro'),
        (12, 'Larissa Carvalho'),
        (13, 'Bruno Alves'),
        (14, 'Isabela Pereira'),
        (15, 'Thiago Barbosa'),
        (16, 'Amanda Nunes'),
        (17, 'Eduardo Rocha'),
        (18, 'Leticia Dias'),
        (19, 'Vinicius Moreira'),
        (20, 'Sofia Cardoso'),
        (21, 'Daniel Teixeira'),
        (22, 'Helena Correia'),
        (23, 'Diego Mendes'),
        (24, 'Laura Freitas'),
        (25, 'André Monteiro'),
        (26, 'Manuela Castro'),
        (27, 'Guilherme Araujo'),
        (28, 'Valentina Melo'),
        (29, 'Leonardo Campos'),
        (30, 'Isadora Cunha'),
        (31, 'Henrique Pinto'),
        (32, 'Clara Moraes'),
        (33, 'Samuel Batista'),
        (34, 'Luiza Ramos'),
        (35, 'Caio Moreira'),
        (36, 'Melissa Lopes'),
        (37, 'Enzo Vieira'),
        (38, 'Nicole Andrade'),
        (39, 'João Carvalho'),
        (40, 'Alice Fernandes'),
        (41, 'Davi Santana'),
        (42, 'Cecilia Machado'),
        (43, 'Murilo Borges'),
        (44, 'Esther Tavares'),
        (45, 'Igor Farias'),
        (46, 'Yasmin Duarte'),
        (47, 'Arthur Peixoto'),
        (48, 'Rebeca Neves'),
        (49, 'Vitor Macedo'),
        (50, 'Livia Pacheco')
    ) AS Nomes(numero, nome);


    /* =========================================
       2. INSERIR 50 PRODUTOS
       ========================================= */

    INSERT INTO dbo.produtos
        (nome_produto, categoria, estoque, marca, preco_produto)
    VALUES
        ('Notebook Inspiron 15', 'Notebook', 25, 'Dell', 4200.00),
        ('Notebook IdeaPad 3', 'Notebook', 18, 'Lenovo', 3500.00),
        ('Notebook Aspire 5', 'Notebook', 20, 'Acer', 3800.00),
        ('Notebook Vivobook 15', 'Notebook', 15, 'Asus', 3900.00),
        ('Notebook MacBook Air M2', 'Notebook', 12, 'Apple', 7500.00),
        ('Smartphone Galaxy S24', 'Smartphone', 30, 'Samsung', 4200.00),
        ('Smartphone iPhone 15', 'Smartphone', 22, 'Apple', 4800.00),
        ('Smartphone Redmi Note 13', 'Smartphone', 40, 'Xiaomi', 1600.00),
        ('Smartphone Moto G84', 'Smartphone', 28, 'Motorola', 1800.00),
        ('Smartphone Galaxy A55', 'Smartphone', 35, 'Samsung', 2200.00),
        ('Tablet Galaxy Tab S9', 'Tablet', 14, 'Samsung', 3500.00),
        ('Tablet iPad 10', 'Tablet', 17, 'Apple', 3200.00),
        ('Tablet Redmi Pad SE', 'Tablet', 20, 'Xiaomi', 1400.00),
        ('Tablet Tab M10', 'Tablet', 16, 'Lenovo', 1300.00),
        ('Tablet Galaxy Tab A9', 'Tablet', 24, 'Samsung', 1100.00),
        ('Fone WH-1000XM5', 'Fone de ouvido', 12, 'Sony', 2200.00),
        ('Fone AirPods 3', 'Fone de ouvido', 20, 'Apple', 1600.00),
        ('Fone Galaxy Buds FE', 'Fone de ouvido', 30, 'Samsung', 550.00),
        ('Fone QuietComfort', 'Fone de ouvido', 10, 'Bose', 1900.00),
        ('Fone Tune 520BT', 'Fone de ouvido', 35, 'JBL', 300.00),
        ('Monitor UltraGear 24', 'Monitor', 18, 'LG', 1100.00),
        ('Monitor Odyssey G5', 'Monitor', 10, 'Samsung', 2100.00),
        ('Monitor TUF Gaming 27', 'Monitor', 12, 'Asus', 1800.00),
        ('Monitor Nitro 23', 'Monitor', 15, 'Acer', 950.00),
        ('Monitor Dell P2422H', 'Monitor', 14, 'Dell', 1300.00),
        ('Teclado mecânico K552', 'Periférico', 25, 'Redragon', 250.00),
        ('Teclado MX Keys Mini', 'Periférico', 18, 'Logitech', 650.00),
        ('Mouse G502 Hero', 'Periférico', 22, 'Logitech', 320.00),
        ('Mouse DeathAdder V2', 'Periférico', 20, 'Razer', 280.00),
        ('Mouse HyperX Pulsefire', 'Periférico', 16, 'HyperX', 230.00),
        ('Webcam C920', 'Acessório', 20, 'Logitech', 450.00),
        ('Webcam Kiyo', 'Acessório', 12, 'Razer', 600.00),
        ('Microfone QuadCast', 'Acessório', 10, 'HyperX', 850.00),
        ('Microfone Blue Yeti', 'Acessório', 8, 'Logitech', 900.00),
        ('Caixa de som Flip 6', 'Áudio', 25, 'JBL', 700.00),
        ('Caixa de som Charge 5', 'Áudio', 18, 'JBL', 950.00),
        ('Smartwatch Watch 6', 'Smartwatch', 20, 'Samsung', 1200.00),
        ('Smartwatch Apple Watch SE', 'Smartwatch', 15, 'Apple', 1800.00),
        ('Smartwatch Forerunner 255', 'Smartwatch', 9, 'Garmin', 2300.00),
        ('Smartwatch Band 8', 'Smartwatch', 30, 'Xiaomi', 350.00),
        ('Camera EOS Rebel T7', 'Câmera', 8, 'Canon', 3200.00),
        ('Camera Alpha A6400', 'Câmera', 6, 'Sony', 5800.00),
        ('Camera Instax Mini 12', 'Câmera', 14, 'Fujifilm', 550.00),
        ('Camera GoPro Hero 12', 'Câmera', 10, 'GoPro', 2800.00),
        ('SSD Externo 1TB', 'Armazenamento', 25, 'Kingston', 500.00),
        ('SSD NVMe 1TB', 'Armazenamento', 30, 'Samsung', 650.00),
        ('HD Externo 2TB', 'Armazenamento', 20, 'Seagate', 550.00),
        ('Pen Drive 128GB', 'Armazenamento', 40, 'SanDisk', 90.00),
        ('Roteador Archer AX55', 'Rede', 15, 'TP-Link', 600.00),
        ('Roteador Deco M4', 'Rede', 12, 'TP-Link', 750.00);


    /* =========================================
       3. INSERIR 50 PEDIDOS
       Cada novo cliente receberá um pedido.
       ========================================= */

    ;WITH ClientesNovos AS (
        SELECT
            id_cliente,
            ROW_NUMBER() OVER (ORDER BY id_cliente) AS numero
        FROM dbo.clientes
        WHERE email LIKE 'cliente[0-9][0-9]@averostore.com'
    )
    INSERT INTO dbo.pedidos
        (id_cliente, data_pedido, status, forma_pagamento, frete)
    SELECT
        id_cliente,
        DATEADD(DAY, -numero, CONVERT(DATE, GETDATE())),
        CASE
            WHEN numero % 3 = 0 THEN 'Concluído'
            WHEN numero % 3 = 1 THEN 'Em andamento'
            ELSE 'Cancelado'
        END,
        CASE
            WHEN numero % 4 = 0 THEN 'Pix'
            WHEN numero % 4 = 1 THEN 'Cartão de crédito'
            WHEN numero % 4 = 2 THEN 'Boleto bancário'
            ELSE 'Cartão de débito'
        END,
        CASE
            WHEN numero % 4 = 0 THEN 0.00
            WHEN numero % 4 = 1 THEN 15.00
            WHEN numero % 4 = 2 THEN 25.00
            ELSE 35.00
        END
    FROM ClientesNovos;


    /* =========================================
       4. INSERIR 50 ITENS DE PEDIDO
       Cada pedido receberá um produto.
       ========================================= */

    ;WITH PedidosNovos AS (
        SELECT
            p.id_pedido,
            ROW_NUMBER() OVER (ORDER BY p.id_pedido) AS numero
        FROM dbo.pedidos p
        INNER JOIN dbo.clientes c
            ON c.id_cliente = p.id_cliente
        WHERE c.email LIKE 'cliente[0-9][0-9]@averostore.com'
    ),
    ProdutosNovos AS (
        SELECT
            id_produto,
            preco_produto,
            ROW_NUMBER() OVER (ORDER BY id_produto) AS numero
        FROM dbo.produtos
        WHERE id_produto > @MaiorIdProdutoAntes
    )
    INSERT INTO dbo.itens_pedido
        (id_pedido, id_produto, quantidade, preco_unitario)
    SELECT
        p.id_pedido,
        pr.id_produto,
        1 + (p.numero % 4),
        pr.preco_produto
    FROM PedidosNovos p
    INNER JOIN ProdutosNovos pr
        ON pr.numero = p.numero;


    COMMIT TRANSACTION;

    PRINT 'Dados de exemplo inseridos com sucesso!';

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;