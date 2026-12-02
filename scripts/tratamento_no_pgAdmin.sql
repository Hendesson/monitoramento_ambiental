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
ORDER BY area_ha DESC --do maior para o menor 
LIMIT 5;


--TIPOS DE CONVERSAO 
SELECT '2024'::int + 1;   --2025
SELECT 10::text; --10
SELECT true::int; --1
SELECT area_ha::int FROM desmatamento.deter_ucs LIMIT 5; --arredonda para inteiro 


-- DATAS 
SELECT to_date('25/03/2024', 'DD/MM/YYYY'); --2024-03-25
SELECT DATE '2024-03-25'; -- forma direta 

-- EXTRAIR PARTES 
SELECT extract(year FROM DATE '2024-03-25');
SELECT extract(month FROM DATE '2024-03-25');
SELECT to_char(DATE '2024-03-25', 'YYYY-MM');

--DIFERENCA EM DIAS 
SELECT CURRENT_DATE - DATE '2024-03-25';

--SOMAR DIAS OU MESES
SELECT CURRENT_DATE - 30;
SELECT CURRENT_DATE - INTERVAL '6 months'; 


-- ANO PRODES 

SELECT data,
		extract(year FROM data)
		+ CASE WHEN extract(month FROM data) >= 8 THEN 1 ELSE 0 END AS ano_prodes
FROM desmatamento.deter_ucs
LIMIT 10;

-- ALERTA MAIS RECENTE 

SELECT nome_uc, max(data) AS ultim_alerta, CURRENT_DATE - max(data) AS dias
FROM desmatamento.deter_ucs
GROUP BY nome_uc
ORDER BY dias; 

-- CASE 
SELECT id_alerta, area_ha,
		CASE
			WHEN area_ha >= 100 THEN 'Grande'
			WHEN area_ha >= 10 THEN 'Medio'
			ELSE 'Pequeno'
		END AS porte 
FROM desmatamento.deter_ucs  
LIMIT 20;

--10 ALERTAS MAIS ANTIGOS DE MIERACAO 
-- 1
SELECT id_alerta, nome_uc, data, area_ha FROM desmatamento.deter_ucs
WHERE classname = 'MINERACAO' AND local = 'Interior'
ORDER BY data ASC LIMIT 10;

-- 2
SELECT id_alerta, area_ha,
       CASE WHEN area_ha >= 6.25 THEN '≥ 6,25 ha' ELSE '< 6,25 ha' END AS porte
FROM desmatamento.deter_ucs;

-- 3
SELECT ano_prodes, count(*) FROM desmatamento.deter_ucs GROUP BY ano_prodes ORDER BY 1;
