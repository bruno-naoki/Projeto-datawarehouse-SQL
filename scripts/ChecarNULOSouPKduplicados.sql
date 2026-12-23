--Checar valores NULOS ou PK duplicado
-- Limpeza esperada: sem resultados

SELECT
	cliente_id,
	COUNT(*)
FROM bronze.crm_cliente_info
GROUP BY cliente_id
HAVING COUNT(*) >1 OR cliente_id IS NULL