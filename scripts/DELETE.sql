INSERT INTO produtos (cod_produtos, nome_produto, descricao, preco, qtde_estoque)
VALUES 
(8, 'Biscoito', 'Caixa de biscoito', 12.50, 5),
(6, 'biscoito', 'pqcote de biscoito', 3.45,16),
(14,'Manteiga','Pote de manteiga',8.70,5);


SELECT * FROM produtos;

DELETE FROM produtos 
WHERE cod_produtos = 12;

DELETE FROM produtos 
WHERE nome_produto = 'Manteiga';

DELETE FROM produtos 
WHERE qtde_estoque <= 5 ; 

SELECT * FROM pedidos;

TRUNCATE TABLE pedidos; 


DELETE FROM produtos 
WHERE preco <= 5 ; 

INSERT INTO pedidos(cod_client, cod_produto, qtde)
VALUES 
(1,2,3),
(2,3,2),
(1,3,4),
(2,6,3),
(2,5,2),
(3,8,5);

SELECT * FROM clientes;


INSERT INTO pedidos(cod_client, cod_produto, qtde)
VALUES 
(1,2,3),
(2,3,2),
(1,3,4),
(2,6,3),
(2,5,2),
(3,8,5);


SELECT * FROM clientes;


INSERT INTO clientes (cod_cliente, nome_cliente, sobrenome_cliente)
VALUES
(3, 'Carlos', 'Silva'),
(4, 'Carlos', 'pereira'),
(5, 'Carlos', 'alves'),
(6, 'Carlos', 'cabral'),
(8, 'Carlos', 'diniz');


