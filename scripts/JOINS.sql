-- JOINS
INNER JOIN -- RETORNA LINHAS QUANDO HOUVER CORREPONDENCIAS ENTRE LINHAS EM TABELAS 
OUTER JOIN -- RETORNA MESMO AUQNDO NA HA CORRESPONDENCIAS 

SELECT pedidos.cod_pedido, produtos.nome_produto, pedidos.qtde 
FROM pedidos 
INNER JOIN produtos 
ON pedidos.cod_produto = produtos.cod_produtos; 

SELECT PE.cod_pedido, PR.nome_produto, PE.qtde 
FROM pedidos AS PE
INNER JOIN produtos AS PR 
ON PE.cod_produto = PR.cod_produtos
WHERE qtde >=4;

SELECT PE.cod_pedido, PR.nome_produto, PE.qtde, CL.nome_cliente 
FROM pedidos AS PE 
INNER JOIN produtos AS PR 
ON PE.cod_produto = PR.cod_produtos
INNER JOIN clientes AS CL
ON PE.cod_client = CL.cod_cliente
WHERE nome_cliente = 'Fabio';

