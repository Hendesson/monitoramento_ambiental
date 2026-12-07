SELECT nome_produto, preco 
FROM produtos
WHERE preco > 12;

SELECT nome_produto, preco 
FROM produtos
WHERE qtde_estoque <= 20;

SELECT nome_produto, qtde_estoque, preco
FROM produtos
WHERE qtde_estoque <= 20 AND preco >12;

SELECT nome_produto
FROM produtos
WHERE nome_produto != 'refrigerante' AND nome_produto != 'Refrigerante';







