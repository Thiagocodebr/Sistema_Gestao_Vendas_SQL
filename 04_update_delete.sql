-- #################################################################
-- # SCRIPT 04: MANIPULAÇÃO DE DADOS (DML - UPDATE e DELETE)
-- # Objetivo: Alterar dados existentes (UPDATE) e remover dados (DELETE).
-- #################################################################

-- 1. UPDATE: Atualizar o status de um pedido
-- CENÁRIO: O Pedido ID 2 (que estava 'Em Preparo') foi finalizado.
UPDATE 
    PEDIDO
SET 
    Status = 'Entregue', 
    Data_Entrega_Retirada = NOW() -- Define a data e hora atual como data de entrega
WHERE 
    ID_Pedido = 2;

-- Verificação após a atualização
SELECT ID_Pedido, Status, Data_Entrega_Retirada FROM PEDIDO WHERE ID_Pedido = 2;


-- 2. UPDATE: Corrigir o preço de custo de uma matéria-prima
-- CENÁRIO: O preço do 'Leite Integral' subiu para R$ 4.80.
UPDATE 
    MATERIA_PRIMA
SET 
    Preco_Custo = 4.80
WHERE 
    Nome = 'Leite Integral';

-- Verificação após a atualização
SELECT Nome, Preco_Custo FROM MATERIA_PRIMA WHERE Nome = 'Leite Integral';


-- 3. DELETE: Remover um cliente
-- Atenção: Para remover um cliente (ou qualquer registro pai) que já tem dados relacionados (pedidos),
-- o SGBD impede a exclusão para manter a integridade referencial.
-- Portanto, vamos criar um cliente de teste sem pedidos para demonstrar a exclusão.

-- 3a. Inserir Cliente de Teste
INSERT INTO CLIENTE (Nome, CPF, Telefone, Rua, Numero, Bairro) VALUES
('Cliente de Teste', '111.111.111-11', '(11) 90000-0000', 'Rua Teste', '10', 'Bairro Teste');

-- 3b. Excluir Cliente de Teste
-- CENÁRIO: O Cliente de Teste nunca fez pedidos e pode ser removido.
DELETE FROM 
    CLIENTE
WHERE 
    CPF = '111.111.111-11';

-- Verificação se o cliente foi removido (deve retornar 0 linhas)
SELECT * FROM CLIENTE WHERE CPF = '111.111.111-11';


-- 4. DELETE: Remover um produto do estoque (se não houver mais pedidos dele)
-- CENÁRIO: O 'Pão de Mel' não será mais vendido, mas como ele está em um pedido (ID_Pedido=2),
-- a exclusão direta falharia devido à chave estrangeira na tabela ITEM_PEDIDO.

-- Para exemplificar a remoção, vamos supor que o Pão de Mel (ID_Produto=2) não está mais em pedidos (apenas para fins didáticos, na prática você usaria um flag 'ativo=false').
-- Já que ele está no pedido 2, vamos removê-lo do pedido 2 primeiro (apenas para fins de teste de DELETE):
DELETE FROM ITEM_PEDIDO 
WHERE ID_Produto = 2 AND ID_Pedido = 2;

-- Agora que não há mais referências dele em ITEM_PEDIDO, podemos excluir o produto:
DELETE FROM PRODUTO 
WHERE ID_Produto = 2;

-- Verificação se o produto foi removido (deve retornar 0 linhas)
SELECT * FROM PRODUTO WHERE ID_Produto = 2;