CREATE DATABASE IF NOT EXISTS sistema_gestao_vendas;

-- 1. TABELA CLIENTE (MANTIDA COMENTADA para evitar erro de duplicidade)
-- USE sistema_gestao_vendas;
-- CREATE TABLE CLIENTE (
--     ID_CLIENTE INT PRIMARY KEY AUTO_INCREMENT,
--     Nome VARCHAR(100) NOT NULL,
--     CPF VARCHAR(14) UNIQUE NOT NULL,
--     Telefone VARCHAR(15),
--     Rua VARCHAR(100),
--     Numero VARCHAR(10),
--     Bairro VARCHAR(50)
-- );

-- 2. TABELA FORNECEDOR
USE sistema_gestao_vendas; -- FORÇA O CONTEXTO AQUI
--CREATE TABLE FORNECEDOR (
    --ID_Fornecedor INT PRIMARY KEY AUTO_INCREMENT,
    --Nome_Fantasia VARCHAR(100) NOT NULL,
    --CNPJ VARCHAR(18) UNIQUE NOT NULL,
    --Telefone VARCHAR(15),
    --Email VARCHAR(100)
--);

-- 3. TABELA PRODUTO
USE sistema_gestao_vendas; -- FORÇA O CONTEXTO AQUI
--CREATE TABLE PRODUTO (
    --ID_Produto INT PRIMARY KEY AUTO_INCREMENT,
    --Nome VARCHAR(100) NOT NULL,
    --Descricao VARCHAR(255),
    --Preco DECIMAL(10, 2) NOT NULL,
    --Quantidade_Estoque INT NOT NULL,
    --Categoria VARCHAR(50),
    --Peso DECIMAL(10, 3)
--);

-- 4. TABELA MATÉRIA_PRIMA
USE sistema_gestao_vendas; -- FORÇA O CONTEXTO AQUI
--CREATE TABLE MATERIA_PRIMA (
    --ID_Materia_Prima INT PRIMARY KEY AUTO_INCREMENT,
    --Nome VARCHAR(100) NOT NULL,
    --Estoque_Atual DECIMAL(10, 2) NOT NULL,
    --Unidade_Estoque VARCHAR(10) NOT NULL,
    --Preco_Custo DECIMAL(10, 2),
    --ID_Fornecedor INT,
    --FOREIGN KEY (ID_Fornecedor) REFERENCES FORNECEDOR(ID_Fornecedor)
--);

-- 5. TABELA PEDIDO
USE sistema_gestao_vendas; -- FORÇA O CONTEXTO AQUI
--CREATE TABLE PEDIDO (
    --ID_Pedido INT PRIMARY KEY AUTO_INCREMENT,
    --ID_Cliente INT NOT NULL,
    --Data_Criacao DATETIME NOT NULL,
    --Data_Entrega_Retirada DATETIME,
    --Valor_Total DECIMAL(10, 2) NOT NULL,
    --Status VARCHAR(50) NOT NULL,
    --Tipo_Pagamento VARCHAR(50),
    --Observacoes VARCHAR(255),
    --FOREIGN KEY (ID_Cliente) REFERENCES CLIENTE(ID_CLIENTE)
--);

-- 6. TABELA COMPOSIÇÃO
USE sistema_gestao_vendas; -- FORÇA O CONTEXTO AQUI
--CREATE TABLE COMPOSICAO (
    --ID_Produto INT NOT NULL,
    --ID_Materia_Prima INT NOT NULL,
    --Quantidade_Uso DECIMAL(10, 2) NOT NULL,
    --Unidade_Medida VARCHAR(10) NOT NULL,
    --PRIMARY KEY (ID_Produto, ID_Materia_Prima),
    --FOREIGN KEY (ID_Produto) REFERENCES PRODUTO(ID_Produto),
    --FOREIGN KEY (ID_Materia_Prima) REFERENCES MATERIA_PRIMA(ID_Materia_Prima)
--);

-- 7. TABELA ITEM_PEDIDO
USE sistema_gestao_vendas; -- FORÇA O CONTEXTO AQUI
--CREATE TABLE ITEM_PEDIDO (
    --ID_Pedido INT NOT NULL,
    --ID_Produto INT NOT NULL,
    --Quantidade INT NOT NULL,
    --Preco_Unitario DECIMAL(10, 2) NOT NULL,
    --PRIMARY KEY (ID_Pedido, ID_Produto),
    --FOREIGN KEY (ID_Pedido) REFERENCES PEDIDO(ID_Pedido),
    --FOREIGN KEY (ID_Produto) REFERENCES PRODUTO(ID_Produto)
--);