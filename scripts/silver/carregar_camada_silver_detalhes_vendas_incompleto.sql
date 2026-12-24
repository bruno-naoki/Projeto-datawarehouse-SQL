DO $$
BEGIN
	RAISE NOTICE 'Truncando tabela >> silver.crm_detalhes_vendas';
	TRUNCATE TABLE silver.crm_detalhes_vendas;
	RAISE NOTICE 'Inserindo dados na tabela >> silver.crm_detalhes_vendaso';

		INSERT INTO silver.crm_detalhes_vendas (
			vendas_pedido_num,
			vendas_produto_key,
			vendas_cliente_id,
			vendas_data_pedido,
			vendas_data_envio,
			vendas_data_vencimento,
			vendas_valor,
			vendas_quantidade,
			vendas_preco
			
		)
		
		SELECT
			vendas_pedido_num,
			vendas_produto_key,
			vendas_cliente_id,
			CASE WHEN vendas_data_pedido = 0 OR LENGTH(vendas_data_pedido::VARCHAR) != 8 THEN NULL
				 ELSE TO_DATE(vendas_data_pedido::VARCHAR, 'YYYYMMDD')
			END AS vendas_data_pedido,
			CASE WHEN vendas_data_envio = 0 OR LENGTH(vendas_data_envio::VARCHAR) != 8 THEN NULL
				 ELSE TO_DATE(vendas_data_envio::VARCHAR, 'YYYYMMDD')
			END AS vendas_data_envio,
			CASE WHEN vendas_data_vencimento = 0 OR LENGTH(vendas_data_vencimento::VARCHAR) != 8 THEN NULL
				 ELSE TO_DATE(vendas_data_vencimento::VARCHAR, 'YYYYMMDD')
			END AS vendas_data_vencimento,
			CASE WHEN vendas_valor IS NULL OR vendas_valor <= 0 OR vendas_valor != vendas_quantidade * ABS(vendas_preco)
			THEN vendas_quantidade * ABS(vendas_preco)
			END AS vendas_valor,
			vendas_quantidade,
			CASE WHEN vendas_preco IS NULL OR vendas_preco <= 0
				THEN vendas_valor / NULLIF(vendas_quantidade, 0)
				ELSE vendas_preco
			END AS venda_preco
		FROM bronze.crm_detalhes_vendas

END
$$;