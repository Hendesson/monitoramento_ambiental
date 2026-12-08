SELECT 10 + 12 AS RESULTADOS 

SELECT 10 + 12 * 3 AS RESULTADOS 

SELECT (10 + 12) * 3 AS RESULTADOS 


SELECT * FROM produtos;

SELECT preco * 5
FROM produtos
WHERE cod_produtos = 5

SELECT round(preco / 100, 4 ) AS "Preco da luva"
FROM produtos 
WHERE cod_produtos = 2;


SELECT SUM(preco * qtde_estoque)
FROM produtos
WHERE cod_produtos = 3;