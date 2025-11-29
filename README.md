# 🍰 Sistema de Gestão de Vendas (CRUD SQL)

## 📌 Visão Geral do Projeto

Este projeto consiste na criação e manipulação de um banco de dados relacional simples para um **Sistema de Gestão de Vendas**, focado em uma pequena confeitaria ou loja de produtos artesanais.

O projeto demonstra as operações **CRUD (Create, Read, Update, Delete)** utilizando scripts SQL (DDL e DML) na plataforma MySQL/MariaDB.

---

## ⚙️ Tecnologias Utilizadas

* **Banco de Dados:** MySQL / MariaDB
* **Ambiente de Execução:** VS Code (com extensão de conexão SQL)
* **Linguagem:** SQL (Structured Query Language)

---

## 💾 Estrutura do Banco de Dados

O banco de dados `sistema_gestao_vendas` é composto por 7 tabelas que gerenciam clientes, pedidos, produtos e matéria-prima.



| Tabela | Função | Relação Chave Estrangeira (FK) |
| :--- | :--- | :--- |
| **CLIENTE** | Dados dos clientes. | - |
| **FORNECEDOR** | Dados dos fornecedores de matéria-prima. | - |
| **PRODUTO** | Itens acabados para venda (Bolos, Pudins, etc.). | - |
| **MATERIA_PRIMA** | Ingredientes e insumos. | FK: `ID_Fornecedor` |
| **PEDIDO** | Registros de vendas. | FK: `ID_Cliente` |
| **COMPOSICAO** | 'Receita': Liga Produtos a Matérias-Primas. | PK Composta, FKs para `PRODUTO` e `MATERIA_PRIMA` |
| **ITEM_PEDIDO** | Detalhes de cada produto dentro de um pedido. | PK Composta, FKs para `PEDIDO` e `PRODUTO` |

---

## 📦 Arquivos do Projeto

O projeto é organizado em 4 scripts SQL, seguindo a ordem de execução:

1.  **`01_create_tables.sql` (DDL)**:
    * Cria o banco de dados (`CREATE DATABASE`).
    * Define as 7 tabelas com suas colunas, tipos de dados e chaves (`PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`).
2.  **`02_insert_data.sql` (DML - INSERT)**:
    * Insere dados de teste em todas as tabelas (populamento).
3.  **`03_select_queries.sql` (DML - SELECT)**:
    * Contém consultas para análise, incluindo `JOINs` múltiplos (ex: Detalhe do Pedido, Receita do Produto) e agregações (`SUM`, `GROUP BY`).
4.  **`04_update_delete.sql` (DML - UPDATE/DELETE)**:
    * Demonstra a atualização de dados (`UPDATE`) e a exclusão de registros (`DELETE`), respeitando as regras de integridade referencial.

---

## ▶️ Como Rodar o Projeto

1.  **Conexão com o Banco de Dados:** Certifique-se de que o MySQL ou MariaDB está instalado e que você tem uma conexão ativa configurada no seu ambiente (ex: Extensão SQL no VS Code).
2.  **Criação da Estrutura:** Execute o script `01_create_tables.sql`.
3.  **População:** Execute o script `02_insert_data.sql`. (Nota: Devido ao ambiente do VS Code, este script requer a execução seletiva ou o uso de `USE database;` antes de cada bloco `INSERT` para evitar erros de contexto).
4.  **Testes:** Execute o `03_select_queries.sql` e o `04_update_delete.sql` para validar as operações e ver os resultados.