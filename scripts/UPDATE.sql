SELECT * FROM produtos;

UPDATE produtos
SET preco = 3.50
WHERE cod_produtos = 11; 

UPDATE produtos
SET preco = 4.50
WHERE nome_produto = 'Sabonete'; 

UPDATE produtos
SET preco = preco + 10
WHERE qtde_estoque <10;

UPDATE produtos 
SET preco = preco * 1.10;
