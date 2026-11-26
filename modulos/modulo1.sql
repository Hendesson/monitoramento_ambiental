-- SELECT: escolher colunas 
SELECT id_alerta, nome_uc, area_ha, data 
FROM desmatamento.deter_ucs 
LIMIT 10; 

--- desmatamento é o schema (uma espécie de pasta) e deter_ucs é a tabela.
-- LIMIT 10 traz só 10 linhas. Use sempre que estiver explorando.
-- SELECT * traz todas as colunas. Evite em tabelas com geometria, porque geom é pesada para exibir.

--apelidos 
SELECT d.id_alerta AS id, d.area_ha AS area 
FROM desmatamento.deter_ucs d; 
--d é um apelido para a tabela, e AS id renomeia a coluna no resultado. 

--WHERE: FILTRAR LINHAS 
SELECT id_alerta, nome_uc, classname, local,  area_ha 
FROM desmatamento.deter_ucs 
WHERE area_ha > 10
	AND local = 'Interior'
	AND classname = 'DESMATAMENTO_CR'
ORDER BY area_ha DESC
LIMIT 20; 

-- Cuidados com NULL
-- Quantas linhas têm legalidade diferente de 'Ilegal'?
SELECT count(*) FROM desmatamento.deter_ucs WHERE legalidade <> 'Ilegal'; 


-- Agora contando os nulos
SELECT count(*) FROM desmatamento.deter_ucs
WHERE legalidade <> 'Ilegal' OR legalidade IS NULL; 

-- Forma curta e equivalente
SELECT count(*) FROM desmatamento.deter_ucs WHERE coalesce(legalidade, '') <> 'Ilegal';

--ORDER BY e LIMIT
SELECT nome_uc, area_ha, data 
FROM desmatamento.deter_ucs
ORDER BY area_ha DESC -- DESC: do maior para o menor; ASC (padrão): do menor para o maior
LIMIT 5; 

--Tipos e conversão com :: 
SELECT '2024'::int +1;
SELECT 10::text;
SELECT true::int; 
SELECT area_ha::int FROM desmatamento.deter_ucs LIMIT 5; 

--datas




