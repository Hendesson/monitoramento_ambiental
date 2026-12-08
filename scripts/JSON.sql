CREATE TABLE peds (
	id serial NOT NULL PRIMARY KEY,
	pedido json NOT NULL
	
);

INSERT INTO peds (pedido)
VALUES 
('{"comprador": "Fabio", "produtos":{"bebida": "Suco de Caju", "comida": "Pizza de Atum"}}'),
('{"comprador": "Monica", "produtos":{"bebida": "Agua", "comida": "beirute"}}'),
('{"comprador": "Lauro", "produtos":{"bebida": "Campari", "comida": "Espaguete"}}'),
('{"comprador": "Hnrique", "produtos":{"bebida": "Coca-Cola", "comida": "Feijoada"}}');

SELECT * FROM peds;

SELECT pedido -> 'comprador' AS Comprador
FROM peds;

SELECT pedido ->> 'comprador' AS Comprador
FROM peds;

SELECT pedido -> 'produtos' ->> 'bebida' AS "Bebidas vendidas "
FROM peds;

SELECT pedido -> 'comprador' AS Comprador
FROM peds
WHERE pedido -> 'produtos' ->> 'bebida' = 'Coca-Cola';







