DO $$
BEGIN
	RAISE NOTICE 'Truncando tabela >> silver.erp_produto_categoria_g1v2';
	TRUNCATE TABLE silver.erp_produto_categoria_g1v2;
	RAISE NOTICE 'Inserindo dados na tabela >> silver.erp_produto_categoria_g1v2';

		INSERT INTO silver.erp_produto_categoria_g1v2 (
			id,
			categoria,
			subcategoria,
			manutencao
		)
		
		SELECT
			id,
			categoria,
			subcategoria,
			manutencao
		FROM bronze.erp_produto_categoria_g1v2

END
$$;


/*
-- Verificando espaços em branco
SELECT * FROM bronze.erp_produto_categoria_g1v2
WHERE categoria != TRIM(categoria) OR subcategoria != TRIM(subcategoria) OR  manutencao != TRIM(manutencao) 

*/