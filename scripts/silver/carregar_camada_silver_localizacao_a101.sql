DO $$
BEGIN
	RAISE NOTICE 'Truncando tabela >> silver.erp_localizacao_a101';
	TRUNCATE TABLE silver.erp_localizacao_a101;
	RAISE NOTICE 'Inserindo dados na tabela >> silver.erp_localizacao_a101';

		INSERT INTO silver.erp_localizacao_a101 (
			cid,
			pais
		)
		
		SELECT
			REPLACE(cid, '-', '') AS cid,
			CASE WHEN TRIM(pais) = 'DE' THEN 'Germany'
				 WHEN TRIM(pais) IN ('US', 'USA') THEN 'United States'
				 WHEN TRIM (pais) = '' OR pais IS NULL THEN 'Nenhum'
				 ELSE TRIM(pais)
			END AS pais
		FROM bronze.erp_localizacao_a101

END
$$;
