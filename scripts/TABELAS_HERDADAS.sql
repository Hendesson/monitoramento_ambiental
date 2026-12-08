CREATE TABLE publicacao (
	id serial constraint pk_id_pub primary key, 
	nome varchar(50),
	datapub date,
	idioma varchar(25)
);


CREATE TABLE livros (
	isbn13 char(13) unique,
	tipo_capa varchar(20),
	edicao smallint
) inherits(publicacao); 

CREATE TABLE revistas (
	issn char (8),
	numero smallint,
	unique(issn, numero)
) inherits (publicacao);


INSERT INTO publicacao (nome,datapub,idioma)
VALUES
('Le Monde','20220411','Frances');

SELECT * FROM publicacao;
SELECT * FROM livros;
SELECT * FROM revistas;

INSERT INTO livros(nome,datapub,idioma,isbn13,tipo_capa,edicao)
VALUES ('50 ideias de Quimica','20220202','Portugues','9786555356519','Brochura',2);


INSERT INTO revistas(nome,datapub,idioma,issn,numero)
VALUES ('Saber eletronica','19971201', 'Protugues','01016717',299);

ALTER TABLE publicacao 
ADD COLUMN npaginas smallint;

UPDATE publicacao
SET npaginas = 500
WHERE id = 3;





