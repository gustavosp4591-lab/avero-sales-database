# Diagrama ER — AveroDB

Diagrama entidade-relacionamento do banco AveroDB (loja fictícia de eletrônicos).
Em formato Mermaid — o GitHub renderiza esse bloco automaticamente no README.

```mermaid
erDiagram
    CLIENTES ||--o{ PEDIDOS : realiza
    PEDIDOS ||--o{ ITENS_PEDIDO : possui
    PRODUTOS ||--o{ ITENS_PEDIDO : compoe

    CLIENTES {
        int id_cliente PK
        varchar nome
        varchar email UK
        varchar endereco
        char(11) cpf UK
        varchar telefone
        date data_cadastro
    }

    PEDIDOS {
        int id_pedido PK
        int id_cliente FK
        date data_pedido
        varchar status
        varchar forma_pagamento
        decimal(10,2) frete
    }

    PRODUTOS {
        int id_produto PK
        varchar nome_produto
        varchar categoria
        decimal(10,2) preco_produto
        int estoque
        varchar marca
    }

    ITENS_PEDIDO {
        int id_pedido PK, FK
        int id_produto PK, FK
        int quantidade
        decimal(10,2) preco_unitario
    }
```

## Regras representadas

- 1 cliente faz N pedidos; 1 pedido pertence a 1 cliente.
- 1 pedido tem N itens; 1 produto aparece em N itens (N:N via `itens_pedido`).
- `itens_pedido` tem chave primária composta (`id_pedido`, `id_produto`).
- `clientes.email` e `clientes.cpf` são únicos.
- `data_cadastro` e `data_pedido` têm valor padrão `GETDATE()`.
- `preco_produto`, `quantidade` e `preco_unitario` têm CHECK > 0.

## Observação

O vocabulário de `pedidos.status` ainda precisa ser padronizado na base
(`'andamento'` e `'Em andamento'` são valores diferentes hoje).
Valores usados: `'Concluído'`, `'Em andamento'`, `'Cancelado'`.
