CREATE VIEW gold.dim_clientes AS
SELECT
	ROW_NUMBER() OVER (PARTITION BY cliente_id ) AS clt_key,
	ci.cliente_id,
	ci.cliente_key AS cliente_numero,
	ci.cliente_nome AS nome, 
	ci.cliente_sobrenome AS sobrenome,
	la.pais AS pais,
	ci.cliente_estado_civil AS estado_civil,
	CASE WHEN ci.cliente_genero != 'Outros' THEN ci.cliente_genero -- crm é referência de origem
		 ELSE COALESCE(ca.genero, 'Outros')
	END AS genero,
	ca.data_de_nascimento AS data_de_nascimento,
	ci.cliente_data_criacao
FROM silver.crm_cliente_info ci
LEFT JOIN silver.erp_cliente_az12 ca
ON ci.cliente_key = ca.cid
LEFT JOIN silver.erp_localizacao_a101 la
ON ci.cliente_key = la.cid
