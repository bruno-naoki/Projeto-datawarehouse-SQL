DO $$
BEGIN
	RAISE NOTICE 'Truncando tabela >> silver.crm_produto_info';
	TRUNCATE TABLE silver.crm_produto_info;
	RAISE NOTICE 'Inserindo dados na tabela >> silver.crm_produto_info';

		INSERT INTO silver.crm_produto_info (
			produto_id,
			categoria_id,
			produto_key,
			produto_nome,
			produto_custo,
			produto_linha,
			produto_data_inicio,
			produto_data_fim
		)
		
		SELECT 
			produto_id,
			REPLACE(SUBSTR(produto_key, 1, 5), '-', '_') AS categoria_id,
			SUBSTR(produto_key, 7, LENGTH(produto_key)) AS produto_key,
			produto_nome,
			COALESCE(produto_custo, 0),
			CASE WHEN UPPER(TRIM(produto_linha)) = 'M' THEN 'Trilha'
				 WHEN UPPER(TRIM(produto_linha)) = 'R' THEN 'Speed'
				 WHEN UPPER(TRIM(produto_linha)) = 'T' THEN 'Touring'
				 WHEN UPPER(TRIM(produto_linha)) = 'S' THEN 'Outros'
				 ELSE 'Nenhum'
			END AS produto_linha, -- Descrição de linha do produto
			CAST(produto_data_inicio AS DATE) AS produto_data_inicio,
			CAST(LEAD(produto_data_inicio) OVER (PARTITION BY produto_key ORDER BY produto_data_inicio) - 1 AS DATE) AS produto_data_fim
		FROM bronze.crm_produto_info -- Calcula a data final um dia antes da próxima data do novo preço de produto

END
$$;