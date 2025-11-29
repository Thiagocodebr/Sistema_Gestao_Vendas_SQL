-- #################################################################
-- # SCRIPT 03: CONSULTAS SQL (DML - SELECT)
-- # Objetivo: Extrair informações do banco de dados usando filtros, junções e agregações.
-- #################################################################

-- 1. Consulta Simples: Listar todos os clientes e seus telefones.
SELECT 
    Nome, 
    Telefone, 
    CPF
FROM 
    CLIENTE
ORDER BY 
    Nome;

-- 2. Consulta com Filtro (WHERE): Encontrar pedidos que ainda estão 'Em Preparo'.
SELECT 
    ID_Pedido, 
    Data_Criacao, 
    Valor_Total, 
    Status
FROM 
    PEDIDO
WHERE 
    Status = 'Em Preparo';

-- 3. Consulta com Agregação (SUM e GROUP BY): Calcular o valor total de itens por pedido.
SELECT 
    T1.ID_Pedido,
    SUM(T1.Quantidade * T1.Preco_Unitario) AS Subtotal_Calculado
FROM 
    ITEM_PEDIDO T1
GROUP BY 
    T1.ID_Pedido
ORDER BY 
    T1.ID_Pedido;


-- 4. Consulta com JUNÇÃO (JOIN): Listar o nome do Produto e o Nome do Fornecedor de suas Matérias-Primas.
SELECT
    MP.Nome AS Materia_Prima,
    F.Nome_Fantasia AS Fornecedor,
    MP.Preco_Custo
FROM
    MATERIA_PRIMA MP
INNER JOIN
    FORNECEDOR F ON MP.ID_Fornecedor = F.ID_Fornecedor
ORDER BY
    Fornecedor, Materia_Prima;


-- 5. Consulta Complexa (Multiplas JUNÇÕES): Detalhar um pedido específico (ID_Pedido = 2): Cliente, Produtos e Quantidades.
SELECT
    C.Nome AS Cliente,
    P.Data_Criacao AS Data_Pedido,
    PR.Nome AS Produto_Vendido,
    IP.Quantidade,
    IP.Preco_Unitario,
    (IP.Quantidade * IP.Preco_Unitario) AS Total_Item
FROM
    PEDIDO P
INNER JOIN
    CLIENTE C ON P.ID_Cliente = C.ID_CLIENTE
INNER JOIN
    ITEM_PEDIDO IP ON P.ID_Pedido = IP.ID_Pedido
INNER JOIN
    PRODUTO PR ON IP.ID_Produto = PR.ID_Produto
WHERE
    P.ID_Pedido = 2
ORDER BY
    PR.Nome;


-- 6. Consulta de Produção: Listar todos os ingredientes (Matéria-Prima) necessários para fazer um produto (ex: Bolo de Cenoura - ID_Produto = 1).
SELECT
    PR.Nome AS Produto_Final,
    MP.Nome AS Ingrediente,
    C.Quantidade_Uso,
    C.Unidade_Medida
FROM
    COMPOSICAO C
INNER JOIN
    PRODUTO PR ON C.ID_Produto = PR.ID_Produto
INNER JOIN
    MATERIA_PRIMA MP ON C.ID_Materia_Prima = MP.ID_Materia_Prima
WHERE
    PR.Nome = 'Bolo de Cenoura';