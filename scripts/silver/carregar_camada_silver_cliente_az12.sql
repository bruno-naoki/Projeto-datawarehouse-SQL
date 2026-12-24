DO $$
BEGIN
	RAISE NOTICE 'Truncando tabela >> silver.erp_cliente_az12';
	TRUNCATE TABLE silver.erp_cliente_az12;
	RAISE NOTICE 'Inserindo dados na tabela >> silver.erp_cliente_az12';

		INSERT INTO silver.erp_cliente_az12 (
			 cid,
			 data_de_nascimento,
			 genero
		)
		
		SELECT
			CASE WHEN cid LIKE 'NAS%' THEN SUBSTR(cid, 4, LENGTH(cid))
				 ELSE cid
			END cid,
			CASE WHEN data_de_nascimento > CURRENT_DATE THEN NULL
				 ELSE data_de_nascimento
			END AS data_de_nascimento, -- Colocando datas futuras para NULL
			CASE WHEN UPPER(TRIM(genero)) IN ('F', 'FEMALE') THEN 'Feminino'
				 WHEN UPPER(TRIM(genero)) IN ('M', 'Male') THEN 'Masculino'
				 ELSE 'Outros'
			END AS genero -- Padronizando generos e tratando outros valores
		FROM bronze.erp_cliente_az12

END
$$;

/*
WHERE CASE WHEN cid LIKE 'NAS%' THEN SUBSTR(cid, 4, LENGTH(cid))
		 ELSE cid
END NOT IN (SELECT DISTINCT cliente_key FROM silver.crm_cliente_info)
*/