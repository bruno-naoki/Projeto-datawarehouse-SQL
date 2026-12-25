DO $$
BEGIN
	RAISE NOTICE 'Truncando tabela >> silver.crm_cliente_info';
	TRUNCATE TABLE silver.crm_cliente_info;
	RAISE NOTICE 'Inserindo dados na tabela >> silver.crm_cliente_info';

		INSERT INTO silver.crm_cliente_info (
			cliente_id,
			cliente_key,
			cliente_nome,
			cliente_sobrenome,
			cliente_estado_civil,
			cliente_genero,
			cliente_data_criacao)
		
		SELECT
			cliente_id,
			cliente_key,
			TRIM(cliente_nome) AS cliente_nome,
			TRIM(cliente_sobrenome) AS cliente_sobrenome,
			CASE WHEN UPPER(TRIM(cliente_estado_civil)) = 'S' THEN 'Solteiro(a)'
				 WHEN UPPER(TRIM(cliente_estado_civil)) = 'M' THEN 'Casado(a)'
				 ELSE 'Não registrado'
			END AS cliente_estado_civil,
			CASE WHEN UPPER(TRIM(cliente_genero)) = 'F' THEN 'Feminino'
				 WHEN UPPER(TRIM(cliente_genero)) = 'M' THEN 'Masculino'
				 ELSE 'Não registrado'
			END AS cliente_genero,
			cliente_data_criacao
		FROM (
			SELECT 
				*,
				ROW_NUMBER() OVER (PARTITION BY cliente_id ORDER BY cliente_data_criacao DESC) AS flag
			FROM bronze.crm_cliente_info
			WHERE cliente_id IS NOT NULL
		)t WHERE flag = 1;

END
$$;