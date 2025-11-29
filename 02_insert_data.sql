-- #################################################################
-- # SCRIPT 02: POVOAMENTO DE DADOS (DML - INSERT)
-- #################################################################

-- 1. Inserir FORNECEDORES (Tabela Forte)
USE sistema_gestao_vendas;
--INSERT INTO FORNECEDOR (Nome_Fantasia, CNPJ, Telefone, Email) VALUES
--('Doces & Cia', '00.111.222/0001-00', '(11) 98765-4321', 'contato@docesecia.com'),
--('Fazenda Leite Bom', '01.234.567/0001-01', '(19) 12345-6789', 'vendas@leitebom.com');

-- 2. Inserir MATÉRIAS_PRIMAS (Depende de FORNECEDOR)
USE sistema_gestao_vendas;
--INSERT INTO MATERIA_PRIMA (Nome, Estoque_Atual, Unidade_Estoque, Preco_Custo, ID_Fornecedor) VALUES
--('Farinha de Trigo', 500.00, 'kg', 3.50, 1),     -- Fornecedor 1
--('Açúcar Refinado', 300.00, 'kg', 2.80, 1),      -- Fornecedor 1
--('Leite Integral', 80.00, 'L', 4.50, 2),        -- Fornecedor 2
--('Ovos Grandes', 1200.00, 'unidade', 0.60, 2);   -- Fornecedor 2

-- 3. Inserir PRODUTOS (Tabela Forte)
USE sistema_gestao_vendas;
INSERT INTO PRODUTO (Nome, Descricao, Preco, Quantidade_Estoque, Categoria, Peso) VALUES
('Bolo de Cenoura', 'Bolo caseiro com cobertura de chocolate.', 35.00, 25, 'Bolos', 1.200),
('Pão de Mel', 'Pão de mel com recheio de doce de leite.', 8.50, 50, 'Doces', 0.150),
('Pudim de Leite', 'Pudim cremoso com calda de caramelo.', 20.00, 15, 'Sobremesas', 0.900);

-- 4. Inserir COMPOSIÇÃO (Receita - Depende de PRODUTO e MATÉRIA_PRIMA)
-- Receita do Bolo de Cenoura (ID_Produto=1)
USE sistema_gestao_vendas;
--INSERT INTO COMPOSICAO (ID_Produto, ID_Materia_Prima, Quantidade_Uso, Unidade_Medida) VALUES
--(1, 1, 0.50, 'kg'), -- 0.5kg de Farinha (ID_Materia_Prima=1)
--(1, 4, 6.00, 'unidade'); -- 6 Ovos (ID_Materia_Prima=4)

-- Receita do Pudim de Leite (ID_Produto=3)
USE sistema_gestao_vendas;
INSERT INTO COMPOSICAO (ID_Produto, ID_Materia_Prima, Quantidade_Uso, Unidade_Medida) VALUES
(3, 3, 0.75, 'L'), -- 0.75L de Leite (ID_Materia_Prima=3)
(3, 4, 3.00, 'unidade'); -- 3 Ovos (ID_Materia_Prima=4)

-- 5. Inserir CLIENTES (Tabela Forte)
USE sistema_gestao_vendas;
--INSERT INTO CLIENTE (Nome, CPF, Telefone, Rua, Numero, Bairro) VALUES
--('Ana Silva', '123.456.789-01', '(11) 99999-0000', 'Rua das Flores', '100', 'Centro'),
--('Bruno Costa', '987.654.321-02', '(11) 88888-1111', 'Av. Principal', '500A', 'Jardim');

-- 6. Inserir PEDIDOS (Depende de CLIENTE)
USE sistema_gestao_vendas;
INSERT INTO PEDIDO (ID_Cliente, Data_Criacao, Data_Entrega_Retirada, Valor_Total, Status, Tipo_Pagamento) VALUES
(1, '2025-11-25 10:00:00', '2025-11-26 14:00:00', 35.00, 'Finalizado', 'Cartão'), -- ID_Pedido=1
(2, '2025-11-25 12:30:00', '2025-11-25 18:00:00', 80.50, 'Em Preparo', 'Pix'); -- ID_Pedido=2

-- 7. Inserir ITENS_PEDIDO (Depende de PEDIDO e PRODUTO)
-- Detalhes do Pedido 1 (ID_Pedido=1): 1 Bolo de Cenoura (ID_Produto=1)
USE sistema_gestao_vendas; 
--INSERT INTO ITEM_PEDIDO (ID_Pedido, ID_Produto, Quantidade, Preco_Unitario) VALUES
--(1, 1, 1, 35.00);

-- Detalhes do Pedido 2 (ID_Pedido=2): 2 Pão de Mel (ID_Produto=2) e 3 Pudim (ID_Produto=3)
USE sistema_gestao_vendas;
--INSERT INTO ITEM_PEDIDO (ID_Pedido, ID_Produto, Quantidade, Preco_Unitario) VALUES
--(2, 2, 2, 8.50),
--(2, 3, 3, 20.00);