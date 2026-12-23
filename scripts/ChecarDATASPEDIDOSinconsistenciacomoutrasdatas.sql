-- Checar data de envio e vencimento antes da data de pedido

SELECT
	*
FROM bronze.crm_detalhes_vendas
WHERE vendas_data_pedido > vendas_data_envio OR vendas_data_pedido > vendas_data_vencimento