-- Checar datas inválidas

SELECT
	NULLIF(vendas_data_pedido, 0) AS vendas_data_pedido
FROM bronze.crm_detalhes_vendas
WHERE vendas_data_pedido <= 0 
OR LENGTH(vendas_data_pedido) != 8 
OR vendas_data_pedido > 20500101
OR vendas_data_pedido < 19000101