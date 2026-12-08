# Regras de negócio — AveroDB

Regras que governam os dados da loja fictícia de eletrônicos do projeto AveroDB. Cada regra diz onde ela é aplicada: no banco (constraint), na carga dos dados ou nas consultas.

## RN01 — Só pedido concluído conta como venda

Pedidos com status `'Em andamento'` ou `'Cancelado'` **não** contam como venda, gasto ou faturamento.

- **Onde é aplicada:** nas consultas (`WHERE status = 'Concluído'`).
- **Por quê:** um pedido cancelado nunca gerou receita, e um pedido em andamento ainda pode ser cancelado. Contar os dois infla o faturamento.

## RN02 — Status de um pedido

Os status possíveis são: `'Concluído'`, `'Em andamento'` e `'Cancelado'`.

- **Onde é aplicada:** coluna `pedidos.status`.
- **Onde é aplicada:** constraint `CK_pedidos_status` (criada em `database/03_alter_tables.sql`), que só aceita os três valores acima.

## RN03 — Cliente é único por e-mail e por CPF

Cada cliente tem um `id_cliente` único, um e-mail único e um CPF único. O CPF é obrigatório.

- **Onde é aplicada:** `UNIQUE` em `clientes.email` e `clientes.cpf`; `NOT NULL` em `clientes.cpf`.
- **Por quê:** impede o mesmo cliente cadastrado duas vezes.

## RN04 — Preços e quantidades sempre maiores que zero

Preço de produto, preço unitário de item e quantidade de item devem ser maiores que zero.

- **Onde é aplicada:** `CHECK (preco_produto > 0)`, `CHECK (quantidade > 0)` e `CHECK (preco_unitario > 0)`.
- **Por quê:** preço zero ou negativo e quantidade zero não fazem sentido numa venda.

## RN05 — Valor de um pedido

O valor de um pedido é a soma de `quantidade × preco_unitario` de todos os seus itens.

- **Onde é aplicada:** nas consultas (ex.: `SUM(quantidade * preco_unitario)` agrupado por pedido).
- **Por quê:** o preço registrado no item é o preço da venda, e pode ser diferente do preço atual do produto.

## RN06 — Ticket médio

O ticket médio de um mês é a média dos valores dos pedidos daquele mês, considerando só os pedidos concluídos, com 2 casas decimais.

- **Onde é aplicada:** `queries/04_ticket_medio_por_mes.sql` (CTE + `AVG` + `ROUND`).
- **Por quê:** mede quanto o cliente gasta em média por compra, mês a mês.

## RN07 — Um pedido não tem o mesmo produto duas vezes

Cada combinação de pedido + produto aparece uma única vez em `itens_pedido`. Se o cliente comprar mais unidades do mesmo produto, aumenta a `quantidade`, não cria outra linha.

- **Onde é aplicada:** chave primária composta (`id_pedido`, `id_produto`) em `itens_pedido`.

## RN08 — Todo pedido pertence a um cliente; todo item pertence a um pedido e a um produto

Não existe pedido sem cliente, nem item sem pedido e sem produto.

- **Onde é aplicada:** chaves estrangeiras `pedidos.id_cliente`, `itens_pedido.id_pedido` e `itens_pedido.id_produto`.

## RN09 — Frete é por pedido, não por item

O frete é cobrado uma vez por pedido e fica na tabela `pedidos`.

- **Onde é aplicada:** coluna `pedidos.frete`.
- **Por quê:** o frete não depende de quantos itens o pedido tem.

## RN10 — Datas com valor padrão

A data de cadastro do cliente e a data do pedido são preenchidas automaticamente com a data atual quando não informadas.

- **Onde é aplicada:** `DEFAULT (GETDATE())` em `clientes.data_cadastro` e `pedidos.data_pedido`.

## RN11 — Estoque baixo

Um produto está com estoque baixo quando tem menos de 10 unidades.

- **Onde é aplicada:** `queries/07_estoque_baixo.sql` (`WHERE estoque < 10`).
- **Por quê:** é o ponto de atenção para reposição — o mais crítico (menor estoque) aparece primeiro.

## RN12 — Ordem de execução dos scripts

Os scripts de `database/` rodam na ordem numérica: `01` → `02` → `03` → `04` → `05` → `06`. As colunas complementares são criadas no `03_alter_tables.sql`, antes da carga inicial do `04_insert_data.sql`.

- **Onde é aplicada:** documentação (ver README) e execução manual no SSMS.
- **Por quê:** cada script só usa objetos criados pelos anteriores.

## Pendências conhecidas

- Confirmar as contagens no SSMS rodando `database/06_validate_database.sql` (esperado: 53 clientes, 55 produtos, 53 pedidos, 55 itens_pedido).
