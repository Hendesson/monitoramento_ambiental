INSERT INTO cliente (
				idcliente, nome, cpf, rg, data_nascimento, genero, profissao, nacionalidade,
				logradouro, numero, complemento, bairro, municipio, uf )
				
VALUES (
		1, 'Manoel', '88828383821', '32323', '2001-01-30','M','Estudante','Brasileira', 
		'Rua Joaquim Nabuco' ,'23','Casa','Cidade Nova', 'Porto Uniao','SC');


INSERT INTO cliente (
				idcliente, nome, cpf, rg, data_nascimento, genero, profissao, nacionalidade,
				logradouro, numero, complemento, bairro, municipio, uf )
				
VALUES (
		2, 'Geraldo', '12343299291', '56565', '1987-01-04','M','Engenheiro','Brasileiro', 
		'Ruas das limas','200','Ap.','Centro', 'Poto Uniao','SC');
		



--EXERCICIO

INSERT INTO cliente (idcliente, nome, cpf, rg, data_nascimento, genero, profissao, nacionalidade, 
					logradouro, numero, complemento, bairro, municipio, uf)
					
VALUES 	(1, 'Manoel', '88828383821', '32323', '2001-10-10', 'M', 'Estudante', 'Brasileira',
 'Rua Joaquim Nabuco', '23', 'Casa', 'Cidade Nova', 'Porto União', 'SC'),

(2, 'Geraldo', '12343299291', '56565', '1987-01-04', 'M', 'Engenheiro', 'Brasileira',
 'Rua das Limas', '200', 'Ap.', 'Centro', 'P. União', 'SC'),

(3, 'Carlos', '87732323227', '55463', '1967-10-01', 'M', 'Pedreiro', 'Brasileira',
 'Rua das Laranjeiras', '300', 'Apart.', 'Cto.', 'Canoinhas', 'SC'),

(4, 'Adriana', '12321222122', '98777', '1989-09-10', 'F', 'Jornalista', 'Brasileira',
 'Rua das Limas', '240', 'Casa', 'São Pedro', 'Porto Vitória', 'PR'),

(5, 'Amanda', '99982838828', '28382', '1991-03-04', 'F', 'Jorn.', 'Italiana',
 'Av. Central', '100', NULL, 'São Pedro', 'General Carneiro', 'PR'),

(6, 'Ângelo', '99982828181', '12323', '2000-01-01', 'M', 'Professor', 'Brasileiro',
 'Av. Beira Mar', '300', NULL, 'Ctr.', 'São Paulo', 'SP'),

(7, 'Anderson', NULL, NULL, NULL, 'M', 'Prof.', 'Italiano',
 'Av. Brasil', '100', 'Apartamento', 'Santa Rosa', 'Rio de Janeiro', 'SP'),

(8, 'Camila', '9998282828', NULL, '2001-10-10', 'F', 'Professora', 'Norte americana',
 'Rua Central', '4333', NULL, 'Centro', 'Uberlândia', 'MG'),

(9, 'Cristiano', NULL, NULL, NULL, 'M', 'Estudante', 'Alemã',
 'Rua do Centro', '877', 'Casa', 'Centro', 'Porto Alegre', 'RS'),

(10, 'Fabrício', '8828282828', '32323', NULL, 'M', 'Estudante', 'Brasileiro',
 NULL, NULL, NULL, NULL, 'PU', 'SC'),

(11, 'Fernanda', NULL, NULL, NULL, 'F', NULL, 'Brasileira',
 NULL, NULL, NULL, NULL, 'Porto União', 'SC'),

(12, 'Gilmar', '88881818181', '888', '2000-02-10', 'M', 'Estud.', NULL,
 'Rua das Laranjeiras', '200', NULL, 'C. Nova', 'Canoinhas', 'SC'),

(13, 'Diego', '1010191919', '111939', NULL, 'M', 'Professor', 'Alemão',
 'Rua Central', '455', 'Casa', 'Cidade N.', 'São Paulo', 'SP'),

(14, 'Jeferson', NULL, NULL, '1983-07-01', 'M', NULL, 'Brasileiro',
 NULL, NULL, NULL, NULL, 'União da Vitória', 'PR'),

(15, 'Jessica', NULL, NULL, NULL, 'F', 'Estudante', NULL,
 NULL, NULL, NULL, NULL, 'União da Vitória', 'PR');


SELECT * FROM cliente;

SELECT nome, data_nascimento 
FROM cliente;

SELECT nome, data_nascimento AS "Data de nascimento"
FROM cliente;

SELECT 'CPF: '|| cpf ||'RG : ' || rg AS "CPF e RG"
FROM cliente;

SELECT * FROM cliente LIMIT 3;

SELECT nome, data_nascimento 
FROM cliente
WHERE data_nascimento > '2000-01-01';


SELECT nome
FROM cliente
WHERE nome like 'C%';

SELECT nome
FROM cliente
WHERE nome like '%c%';

SELECT nome, data_nascimento 
FROM cliente
WHERE data_nascimento between '1990-01-01' and '1998-01-01';

SELECT nome,rg 
FROM cliente
WHERE rg is null;

SELECT nome
FROM cliente
order by nome;


--Exercicios 

--- 1. O nome, o gênero e a profissão de todos os clientes, ordenado pelo nome em ordem decrescente

SELECT nome, genero, profissao 
FROM cliente
ORDER BY nome DESC;

--  2. Os clientes que tenham a letra “R” no nome

SELECT nome
FROM cliente
WHERE nome like '%r%';

--3. Os clientes que o nome inicia com a letra “C”

SELECT nome
FROM cliente
WHERE nome like '%r%';

--4. Os clientes que o nome termina com a letra “A”

SELECT nome
FROM cliente
WHERE nome like '%r%';
--5. Os clientes que moram no bairro “Centro”

--6. Os clientes que moram em complementos que iniciam com a letra “A”
SELECT nome
FROM cliente
WHERE nome like '%r%';

--7. Somente os clientes do sexo feminino

SELECT nome, genero AS sexo
FROM cliente
WHERE genero = 'F'; 



--8. Os clientes que não informaram o CPF

SELECT nome, cpf 
FROM cliente
WHERE cpf IS NULL; 

--9. O nome e a profissão dos clientes, ordenado em ordem crescente pelo nome da profissão
SELECT nome, profissao 
FROM cliente
ORDER BY profissao 


--10. Os clientes de nacionalidade “Brasileira”

SELECT nome,nacionalidade
FROM cliente 
WHERE nacionalidade = 'Brasileira';


--11. Os clientes que informaram o número da residência
SELECT nome, numero 
FROM cliente
WHERE numero IS NOT NULL;


--12. Os clientes que moram em Santa Catarina
SELECT nome, uf
FROM cliente
WHERE uf = 'SC';

--13. Os clientes que nasceram entre 01/01/2000 e 01/01/2002
SELECT nome, data_nascimento 
FROM cliente
WHERE data_nascimento BETWEEN '2000-01-01' AND '2002-01-01';

--14. O nome do cliente e o logradouro, número, complemento, bairro, município e UF concatenado de todos os clientes
SELECT 'CLIENTE : ' || nome || 'Logradouro: ' || logradouro || 'Numero:' || numero || 'Bairro: ' || 'UF: ' || uf AS "TODOS OS CLIENTES"
FROM cliente;


