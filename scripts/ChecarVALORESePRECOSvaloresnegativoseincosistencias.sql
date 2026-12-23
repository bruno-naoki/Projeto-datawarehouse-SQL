-- Checar Consistência de dados entre Vendas(valor, quantidade, preco)
-- Qualidade dos dados : Não pode ser NULL, não pode ser zero e não pode ser negativo
-- vendas_valor = vendas_preco * vendas_quantidade

SELECT DISTINCT
	vendas_valor AS vendas_valor_antigo,
	vendas_quantidade,
	vendas_preco AS venda_preco_antigo,
	CASE WHEN vendas_valor IS NULL OR vendas_valor <= 0 vendas_valor != vendas_quantidade * ABS(vendas_preco)
	THEN vendas_quantidade * ABS(vendas_preco)
	END AS vendas_valor,

	CASE WHEN vendas_preco IS NULL OR vendas_preco <= 0
		THEN vendas_valor / NULLIF(vendas_quantidade, 0)
		ELSE vendas_preco
	END AS venda_preco
	
FROM bronze.crm_detalhes_vendas
WHERE vendas_valor != vendas_preco * vendas_quantidade
OR vendas_valor IS NULL OR vendas_quantidade IS NULL OR vendas_preco IS NULL
ORDER BY vendas_valor, vendas_quantidade, vendas_preco