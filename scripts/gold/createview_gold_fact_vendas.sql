CREATE VIEW gold.fact_vendas AS 
SELECT
	dv.vendas_pedido_num,
	pr.prdt_key,
	cu.clt_key,
	dv.vendas_data_pedido,
	dv.vendas_data_envio,
	dv.vendas_data_vencimento,
	dv.vendas_valor,
	dv.vendas_quantidade,
	dv.vendas_preco
FROM silver.crm_detalhes_vendas dv
LEFT JOIN gold.dim_produtos pr
ON dv.vendas_produto_key = pr.produto_numero
LEFT JOIN gold.dim_clientes cu
ON dv.vendas_cliente_id = cu.cliente_id
	