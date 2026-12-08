USE AveroDB;
GO


ALTER TABLE clientes
ADD cpf CHAR(11) UNIQUE NOT NULL,
    telefone varchar(20) NOT NULL;
GO

ALTER TABLE produtos
ADD estoque INT NOT NULL,
    marca VARCHAR(50) NOT NULL;
GO

ALTER TABLE pedidos
ADD forma_pagamento VARCHAR(20) NOT NULL,
    frete DECIMAL(10, 2) NOT NULL;
GO


ALTER TABLE clientes
ADD endereco VARCHAR(100) NOT NULL;

-- Vocabulário único de status dos pedidos
ALTER TABLE pedidos
ADD CONSTRAINT CK_pedidos_status
    CHECK (status IN ('Concluído', 'Em andamento', 'Cancelado'));
GO
