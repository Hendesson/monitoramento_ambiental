SELECT * FROM produtos;

SELECT nome_produto, preco
FROM produtos 
WHERE preco BETWEEN 10 AND 20;

SELECT nome_produto, preco
FROM produtos 
WHERE preco NOT BETWEEN 10 AND 20;

SELECT nome_produto, preco 
FROM produtos 
WHERE
	preco BETWEEN 3 AND 5 OR 
	preco BETWEEN 10 AND 20; 



SELECT nome_produto, preco, qtde_estoque
FROM produtos 
WHERE 
	qtde_estoque NOT BETWEEN 0 AND 10 AND 
	preco BETWEEN 20 AND 100; 