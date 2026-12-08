-- Funcoes de agregacao 
COUNT 
MAX 
MIN 
AVG 
SUM 

SELECT COUNT (*) AS "Qtde CLIENTES"
FROM clientes;


SELECT * FROM clientes;

SELECT COUNT (nome_cliente)
FROM clientes;

SELECT nome_produto, preco
FROM produtos
WHERE preco = (SELECT MAX (preco) FROM produtos);

SELECT ROUND (AVG (preco),2) FROM produtos;

SELECT ROUND (AVG (preco),2) 
FROM produtos
WHERE nome_produto = 'Refrigerante';








