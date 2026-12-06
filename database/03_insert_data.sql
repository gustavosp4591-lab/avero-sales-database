USE AveroDB;
GO

INSERT INTO dbo.clientes
(nome, email, endereco, cpf, telefone, data_cadastro)
VALUES 
('Gustavo Dacruz', 'gustavo.cruz@gamil.com', 'Rua serra do panati 420', '12345678901','11913267003', '2026-01-15'),

('Maria Silva', 'maria.silva@email.com', 'Avenida Principal, 456', '98765432109','11912364783','2026-01-15'),

('Bianca dos Anjos', 'bianca.anjos@email.com','rua jeronimo monteiro 214', '45678912309','11923463195','2026-01-15');

GO


INSERT INTO dbo.pedidos
(id_cliente, status, forma_pagamento, frete)
VALUES 
(1, 'andamento', 'Cartão de crédito', 20.00),
(2, 'cancelado', 'Boleto bancário', 10.00),
(3, 'concluído', 'Pix', 32.00);

GO

INSERT INTO dbo.produtos 
( nome_produto, categoria, estoque, marca, preco_produto)
VALUES
('notebook gamer','eletrônicos', 45, 'dell', 5000.00),
('smartphone', 'eletrônicos', 20, 'apple', 6000.00),
('câmera digital', 'eletrônicos', 15, 'Canon', 2000.00),
('fones de ouvido', 'eletrônicos', 30, 'Sony', 500.00),
('tablet', 'eletrônicos', 25, 'Apple', 3500.00);



INSERT INTO dbo.itens_pedido
(id_pedido, id_produto, quantidade, preco_unitario)
VALUES
(1, 1, 2, 5000.00),
(1, 2, 1, 6000.00),
(2, 3, 1, 2000.00),
(3, 4, 3, 500.00),
(3, 5, 1, 3500.00);
