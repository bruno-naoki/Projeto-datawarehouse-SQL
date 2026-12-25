CREATE VIEW gold.dim_produtos AS 
SELECT
	ROW_NUMBER() OVER (PARTITION BY pi.produto_data_inicio, pi.produto_key) AS prdt_key,
	pi.produto_id,
	pi.produto_key AS produto_numero,
	pi.produto_nome,
	pi.categoria_id,
	pc.categoria,
	pc.subcategoria,
	pc.manutencao,
	pi.produto_custo,
	pi.produto_linha, 
	pi.produto_data_inicio,
	pi.produto_data_fim
FROM silver.crm_produto_info pi
LEFT JOIN silver.erp_produto_categoria_g1v2 pc
ON pi.categoria_id = pc.id
WHERE produto_data_fim IS NULL -- Filtrando produto pela ultima atualizacao 