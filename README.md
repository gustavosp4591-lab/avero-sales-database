# AveroDB — Sales Database & Analytics

Banco de dados comercial de uma loja fictícia de eletrônicos, construído em Microsoft SQL Server. O projeto cobre modelagem, carga de dados, validações e 11 análises comerciais em SQL — do ticket médio ao faturamento por categoria.

## Tecnologias

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL — DDL, DML, CTE e window functions
- Markdown e Mermaid (documentação e diagrama ER)

## Estrutura do repositório

```
avero-sales-database/
├── README.md
├── database/                  # criação, carga e validação do banco
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_alter_tables.sql
│   ├── 04_insert_data.sql
│   ├── 05_insert_sample_data.sql
│   └── 06_validate_database.sql
├── queries/              # 11 análises comerciais (1 arquivo por análise)
├── diagrams/             # diagrama ER (Mermaid)
└── docs/
    ├── dicionario_de_dados.md
    └── regras_de_negocio.md
```

## Modelo de dados

4 tabelas: `clientes`, `produtos`, `pedidos` e `itens_pedido`.

- 1 cliente faz N pedidos; 1 pedido pertence a 1 cliente.
- 1 pedido tem N itens; 1 produto aparece em N itens (relação N:N via `itens_pedido`).
- `itens_pedido` tem chave primária composta (`id_pedido`, `id_produto`).
- `clientes.email` e `clientes.cpf` são únicos.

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

O detalhamento de cada coluna está em [`docs/dicionario_de_dados.md`](docs/dicionario_de_dados.md) e as regras que governam os dados em [`docs/regras_de_negocio.md`](docs/regras_de_negocio.md).

## Como executar

Execute os scripts na ordem numérica, de `01` a `06`:

1. `database/01_create_database.sql` — cria o banco `AveroDB`
2. `database/02_create_tables.sql` — cria as 4 tabelas
3. `database/03_alter_tables.sql` — adiciona as colunas complementares e o `CHECK` de status
4. `database/04_insert_data.sql` — carga inicial
5. `database/05_insert_sample_data.sql` — carga de 50 registros por tabela (com proteção contra execução duplicada)
6. `database/06_validate_database.sql` — valida integridade e contagens

Contagens esperadas após a carga: **53 clientes, 55 produtos, 53 pedidos, 55 itens_pedido**.

## Resultados das análises

Números obtidos com a carga completa dos scripts (53 clientes, 55 produtos, 53 pedidos, 55 itens), contando **só pedidos concluídos** como receita e sem incluir frete:

| Indicador | Resultado |
|---|---|
| Faturamento total (pedidos concluídos) | R$ 82.430,00 |
| Pedidos concluídos | 17 de 53 |
| Ticket médio por pedido concluído | R$ 4.848,82 |
| Pedidos por status | 17 concluídos · 18 em andamento · 18 cancelados |
| Categoria campeã de faturamento | Câmera — R$ 17.400,00 (21,1% do total) |
| Produto campeão de faturamento | Camera Alpha A6400 — R$ 17.400,00 (3 unidades) |
| Forma de pagamento com maior faturamento | Boleto bancário — R$ 32.340,00 |

Leitura rápida: só 1 em cada 3 pedidos vira receita, e o faturamento se concentra em itens de ticket alto (câmeras, notebooks e smartphones). As consultas que geram esses números estão em `queries/`.

## Análises comerciais (`queries/`)

Cada análise está em um arquivo próprio, com cabeçalho explicando objetivo, tabelas e regra.

| Arquivo | Análise |
|---|---|
| `01_total_pedidos_por_cliente.sql` | Quantos pedidos cada cliente fez |
| `02_total_gasto_por_cliente.sql` | Quanto cada cliente já gastou |
| `03_faturamento_mensal.sql` | Faturamento por mês e ano |
| `04_ticket_medio_por_mes.sql` | Ticket médio (valor médio por pedido) de cada mês, com CTE |
| `05_produtos_mais_vendidos.sql` | Produtos mais vendidos por quantidade |
| `06_faturamento_por_categoria.sql` | Faturamento por categoria |
| `07_estoque_baixo.sql` | Produtos com menos de 10 unidades em estoque |
| `08_clientes_sem_pedidos.sql` | Clientes cadastrados que nunca compraram |
| `09_participacao_faturamento_por_produto.sql` | Faturamento por produto e participação % no total (window function) |
| `10_faturamento_por_forma_pagamento.sql` | Faturamento por forma de pagamento |
| `11_pedidos_por_status.sql` | Quantos pedidos existem em cada status |

**Regra que vale para todas:** só pedidos com status `'Concluído'` contam como venda, gasto ou faturamento.

## Autor

**Gustavo da Cruz Carvalho** — estudante de Análise e Desenvolvimento de Sistemas (FIAP), em busca da primeira oportunidade em dados.

- GitHub: https://github.com/gustavosp4591-lab
- LinkedIn: https://www.linkedin.com/in/gustavo-dacruz-92279437b
