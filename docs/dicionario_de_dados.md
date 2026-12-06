# Dicionário de Dados — AveroDB

## 1. Visão geral

Este documento apresenta a estrutura das tabelas do banco de dados AveroDB, descrevendo suas colunas, tipos de dados, restrições e respectivas finalidades.

O banco foi desenvolvido em Microsoft SQL Server para simular as operações de uma loja de produtos eletrônicos.

---

## 2. Tabela: clientes

Armazena as informações cadastrais dos clientes da loja.

| Coluna | Tipo de dado | Restrições | Descrição |
|---|---|---|---|
| id_cliente | INT | PK, IDENTITY, NOT NULL | Identificador único do cliente. |
| nome | VARCHAR(100) | NOT NULL | Nome completo do cliente. |
| email | VARCHAR(150) | UNIQUE, NOT NULL | E-mail utilizado pelo cliente. |
| data_cadastro | DATE | NOT NULL, DEFAULT GETDATE() | Data de cadastro do cliente. |
| cpf | CHAR(11) | UNIQUE, NOT NULL | CPF do cliente, armazenado com 11 caracteres. |
| telefone | VARCHAR(20) | NOT NULL | Telefone para contato. |
| endereco | VARCHAR(100) | NOT NULL | Endereço residencial do cliente. |

## 3. Tabela: produtos

Armazena os produtos comercializados pela loja.

| Coluna | Tipo de dado | Restrições | Descrição |
|---|---|---|---|
| id_produto | INT | PK, IDENTITY, NOT NULL | Identificador único do produto. |
| nome_produto | VARCHAR(100) | NOT NULL | Nome do produto. |
| categoria | VARCHAR(100) | NOT NULL | Categoria à qual o produto pertence. |
| preco_produto | DECIMAL(10,2) | NOT NULL, CHECK > 0 | Preço de comercialização do produto. |
| estoque | INT | NOT NULL | Quantidade disponível em estoque. |
| marca | VARCHAR(50) | NOT NULL | Marca do produto. |

## 4. Tabela: pedidos

Registra os pedidos realizados pelos clientes.

| Coluna | Tipo de dado | Restrições | Descrição |
|---|---|---|---|
| id_pedido | INT | PK, IDENTITY, NOT NULL | Identificador único do pedido. |
| id_cliente | INT | FK, NOT NULL | Identifica o cliente responsável pelo pedido. |
| data_pedido | DATE | NOT NULL, DEFAULT GETDATE() | Data em que o pedido foi realizado. |
| status | VARCHAR(100) | NOT NULL | Situação atual do pedido. |
| forma_pagamento | VARCHAR(20) | NOT NULL | Forma de pagamento utilizada. |
| frete | DECIMAL(10,2) | NOT NULL | Valor do frete do pedido. |

## 5. Tabela: itens_pedido

Tabela associativa responsável por relacionar os produtos aos pedidos.

| Coluna | Tipo de dado | Restrições | Descrição |
|---|---|---|---|
| id_pedido | INT | PK composta, FK, NOT NULL | Identifica o pedido relacionado. |
| id_produto | INT | PK composta, FK, NOT NULL | Identifica o produto relacionado. |
| quantidade | INT | NOT NULL, CHECK > 0 | Quantidade do produto no pedido. |
| preco_unitario | DECIMAL(10,2) | NOT NULL, CHECK > 0 | Preço unitário registrado no momento da venda. |

A chave primária da tabela é composta por `id_pedido` e `id_produto`.

---

## 6. Relacionamentos entre as tabelas

- `clientes` → `pedidos`: relacionamento um para muitos (1:N).
- `pedidos` → `itens_pedido`: relacionamento um para muitos (1:N).
- `produtos` → `itens_pedido`: relacionamento um para muitos (1:N).

A tabela `itens_pedido` resolve o relacionamento muitos para muitos (N:N) entre pedidos e produtos.

## 7. Restrições de integridade

O banco utiliza diferentes restrições para garantir a consistência dos dados:

| Restrição | Finalidade |
|---|---|
| PRIMARY KEY | Identifica exclusivamente cada registro. |
| FOREIGN KEY | Garante o relacionamento entre tabelas. |
| NOT NULL | Impede valores nulos em campos obrigatórios. |
| UNIQUE | Impede valores duplicados nas colunas especificadas. |
| CHECK | Valida condições específicas para os dados. |
| DEFAULT | Define um valor padrão quando nenhum é informado. |
| IDENTITY | Gera identificadores automaticamente. |

## 8. Considerações finais

A estrutura da AveroDB foi desenvolvida utilizando conceitos de modelagem relacional e integridade de dados.

A organização das tabelas permite registrar clientes, produtos, pedidos e itens comercializados, fornecendo uma base para consultas SQL e análises de negócio.