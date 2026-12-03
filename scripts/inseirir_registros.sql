INSERT INTO clientes (cod_cliente, nome_cliente, sobrenome_cliente)
VALUES (1, 'Fabio', 'Silveira');
INSERT INTO clientes (cod_cliente, nome_cliente, sobrenome_cliente)
VALUES (2, 'Valeria', 'Alves');

SELECT * FROM clientes

INSERT INTO produtos(cod_produtos, nome_produto, descricao, preco,qtde_estoque)
VALUES (1,'Alcool Gel', 'Garrafa de alcool em gel de 1 litro', 12.90, 20),
(2, 'Luvas de Latex', 'Caixa de luvas de latex', 32.50, 25),
(3, 'Pasta de dente', 'tubo de pasta de dente',3.60, 12),
(4,'Sabonete','Sabonete Antibacteriano',3.50, 5),
(5,'Enxaguante bucal', 'Antisseptico bucal 500mg',17.00, 28);


INSERT INTO pedidos (cod_client,cod_produto,qtde)
VALUES
(1,2,3),
(2,3,2),
(1,3,2);

SELECT * FROM pedidos;


