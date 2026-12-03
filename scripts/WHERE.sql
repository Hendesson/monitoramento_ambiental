SELECT *
FROM clientes;

SELECT *
FROM clientes
WHERE cod_cliente = 1;

SELECT *
FROM produtos;

SELECT nome_produto, qtde_estoque
FROM produtos
WHERE qtde_estoque < 10;

SELECT nome_produto, preco
FROM produtos
WHERE preco > 15;

SELECT nome_produto, preco
FROM produtos
WHERE preco <= 15;

SELECT cod_produto, qtde
FROM pedidos 
WHERE cod_client = 1;





