--VIEWS 

CREATE OR REPLACE VIEW VENDAS AS

	SELECT CL.nome_cliente AS Cliente, PR.nome_produto AS Produto, 
	PE.qtde AS quantidade, PE.cod_pedido AS Pedido, 
	PR.preco * PE.qtde AS Fatura 
	FROM pedidos PE 
	INNER JOIN clientes CL 
		ON PE.cod_client = CL.cod_cliente
	INNER JOIN produtos PR 
		ON PE.cod_produto = PR.cod_produtos;

SELECT * FROM vendas;

SELECT cliente, pedido 
FROM vendas; 

SELECT cliente, SUM(fatura)
FROM vendas
GROUP BY cliente;

ALTER VIEW vendas RENAME TO faturas;

DROP VIEW faturas; 
