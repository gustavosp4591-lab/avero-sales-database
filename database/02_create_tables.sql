USE AveroDB;
GO

-- Tabela de clientes

CREATE TABLE clientes (
    id_cliente INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    data_cadastro DATE NOT NULL DEFAULT (GETDATE())
);
GO

-- tabela de pedidos 

CREATE TABLE pedidos (
    id_pedido INT IDENTITY (1,1) NOT NULL PRIMARY KEY,
    id_cliente INT NOT NULL REFERENCES clientes(id_cliente),
    data_pedido DATE NOT NULL DEFAULT (GETDATE()),
    status VARCHAR(100) NOT NULL

);

GO

--tabela de produtos

CREATE TABLE produtos(
    id_produto INT IDENTITY (1,1) NOT NULL PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    categoria VARCHAR(100) NOT NULL,
    preco_produto DECIMAL(10,2) NOT NULL
        CHECK (preco_produto > 0)

)
GO


--Tabela de itens de pedidos


CREATE TABLE itens_pedido(
    id_pedido INT NOT NULL REFERENCES pedidos(id_pedido),
    id_produto INT NOT NULL REFERENCES produtos(id_produto),
    quantidade INT NOT NULL CHECK (quantidade > 0),
    preco_unitario DECIMAL(10,2) NOT NULL CHECK (preco_unitario > 0),

    PRIMARY KEY(id_pedido, id_produto)
)
GO
