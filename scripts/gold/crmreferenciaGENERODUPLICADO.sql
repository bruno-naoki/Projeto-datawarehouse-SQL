SELECT
	ci.cliente_genero,
	ca.genero
	CASE WHEN ci.cliente_genero != 'Outros' THEN ci.cliente_genero -- crm é referência de origem
		 ELSE COALESCE(ca.genero, 'Outros')
	END AS genero_novo
FROM silver.crm_cliente_info ci
LEFT JOIN silver.erp_cliente_az12 ca
ON ci.cliente_key = ca.cid
LEFT JOIN silver.erp_localizacao_a101 la
ON ci.cliente_key = la.cid
ORDER BY 1,2