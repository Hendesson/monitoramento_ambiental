CREATE TABLE escalaTrabalho (
codFunc smallint,
escala char (3) []

);

INSERT INTO escalaTrabalho(codFunc,escala)
VALUES 
(1,'{"SEG","TER","QUA"}'),
(2,'{"QUI","SEX","SAB"}'),
(3,'{"SEG","QUA","SEX"}');

SELECT * FROM escalaTrabalho; 

SELECT codfunc, escala 
FROM escalaTrabalho 
WHERE codfunc = 2;

SELECT codfunc, escala [1]
FROM escalatrabalho;

SELECT codfunc
FROM escalatrabalho
WHERE 'QUA' = ANY(escala); 

UPDATE escalatrabalho 
SET escala = ARRAY['TER','QUI','SAB']
WHERE codFunc = 3;
