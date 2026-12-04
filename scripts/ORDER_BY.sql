INSERT INTO produtos(cod_produtos,nome_produto,descricao,preco,qtde_estoque)
VALUES
(6,'Detergente','Detergente liquido 600ml', 1.89,32),
(7,'Leite','Leite 1L', 4.60,70),
(8,'Refrigerante','Garrafa de refrigerante 600ml', 3.70,14),
(9,'Refrigerante','Garrafa de refrigerante 1L', 6.89,16),
(10,'Refrigerante','Lata de refrigerante de 350ml', 2.99,45);

INSERT INTO produtos(cod_produtos,nome_produto,preco,qtde_estoque)
VALUES 
(11,'Margarina', 3.20,8);

SELECT * FROM produtos
ORDER BY nome_produto;

SELECT * FROM produtos
ORDER BY qtde_estoque DESC;

SELECT nome_produto,preco FROM produtos
ORDER BY nome_produto;

SELECT nome_produto,preco FROM produtos
ORDER BY nome_produto, preco;

SELECT nome_produto, descricao FROM produtos
ORDER BY descricao;

SELECT nome_produto, descricao FROM produtos
ORDER BY descricao NULLS FIRST;

SELECT nome_produto, preco FROM produtos 
WHERE preco >10
ORDER BY preco;




