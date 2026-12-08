SELECT CL.nome_cliente, PR.nome_produto, PE.qtde
FROM pedidos PE 
	INNER JOIN clientes CL
	ON PE.cod_client = CL.cod_cliente
	INNER JOIN produtos PR
	ON PE.cod_produto = PR.cod_produtos
ORDER BY CL.nome_cliente;

CREATE MATERIALIZED VIEW view_compras
AS 
SELECT CL.nome_cliente, PR.nome_produto, PE.qtde
FROM pedidos PE 
	INNER JOIN clientes CL
	ON PE.cod_client = CL.cod_cliente
	INNER JOIN produtos PR
	ON PE.cod_produto = PR.cod_produtos
ORDER BY CL.nome_cliente
WITH NO DATA;

SELECT * FROM view_compras;

REFRESH MATERIALIZED VIEW view_compras; 

SELECT * FROM view_compras;

ALTER MATERIALIZED VIEW view_compras
RENAME COLUMN nome_produto TO Produto; 


