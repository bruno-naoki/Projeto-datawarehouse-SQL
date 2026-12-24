
/*
===============================================================================
Procedure: Carregar Camada Bronze (Origem CSV -> Bronze)
===============================================================================
Objetivo do Script:
    Carrega os dados de arquivos CSV externos para as tabelas do schema
    'bronze' no PostgreSQL.

Acoes Executadas:
    - Trunca (TRUNCATE) as tabelas da camada Bronze antes da carga.
    - Carrega os dados dos arquivos CSV usando COPY no PostgreSQL.

Parametros:
    Nenhum.
    Esta procedure nao recebe parametros nem retorna valores.

Exemplo de Uso:
    CALL bronze.carregar_bronze();
===============================================================================
*/


CREATE OR REPLACE PROCEDURE bronze.carregar_bronze()
LANGUAGE plpgsql
AS $$
DECLARE
	inicio_etapa TIMESTAMP;
	final_etapa TIMESTAMP;
	inicio_batch TIMESTAMP;
	final_batch TIMESTAMP;
BEGIN
	BEGIN

		inicio_batch := clock_timestamp
		RAISE NOTICE '=============================';
		RAISE NOTICE 'Carregando camada Bronze';
		RAISE NOTICE '=============================';

		RAISE NOTICE '=============================';
		RAISE NOTICE 'Carregando tabelas CRM';
		RAISE NOTICE '=============================';

		inicio_etapa := clock_timestamp();
		RAISE NOTICE '>> Trucamento tabela : bronze.crm_cliente_info';
		TRUNCATE TABLE bronze.crm_cliente_info;
		

		RAISE NOTICE '>> Inserindo dados em : bronze.crm_cliente_info';
		COPY bronze.crm_cliente_info
		FROM 'C:\sql-data-warehouse-project\datasets\fonte_crm\cliente_info.csv'
		WITH (
			HEADER true,
			DELIMITER ',',
			FORMAT csv
		);
		final_etapa := clock_timestamp();
		RAISE NOTICE '=============================';
		RAISE NOTICE 'Etapa concluida em % s';
			ROUND(EXTRACT(EPOCH FROM (final_etapa - inicio_etapa))::numeric, 2);
		RAISE NOTICE '=============================';
		

		inicio_etapa := clock_timestamp();
		RAISE NOTICE '>> Trucamento tabela : bronze.crm_produto_info';
		TRUNCATE TABLE bronze.crm_produto_info;

		RAISE NOTICE '>> Inserindo dados em : bronze.crm_produto_info';
		COPY bronze.crm_produto_info
		FROM 'C:\sql-data-warehouse-project\datasets\fonte_crm\produto_info.csv'
		WITH (
			HEADER true,
			DELIMITER ',',
			FORMAT csv
		);
		final_etapa := clock_timestamp();
		RAISE NOTICE '=============================';
		RAISE NOTICE 'Etapa concluida em % s';
			ROUND(EXTRACT(EPOCH FROM (final_etapa - inicio_etapa))::numeric, 2);
		RAISE NOTICE '=============================';


		inicio_etapa := clock_timestamp();
		RAISE NOTICE '>> Trucamento tabela : bronze.crm_detalhes_vendas';
		TRUNCATE TABLE bronze.crm_detalhes_vendas;

		RAISE NOTICE '>> Inserindo dados em : bronze.crm_detalhes_vendas';
		COPY bronze.crm_detalhes_vendas
		FROM 'C:\sql-data-warehouse-project\datasets\fonte_crm\detalhes_vendas.csv'
		WITH (
			HEADER true,
			DELIMITER ',',
			FORMAT csv
		);
		final_etapa := clock_timestamp();
		RAISE NOTICE '=============================';
		RAISE NOTICE 'Etapa concluida em % s';
			ROUND(EXTRACT(EPOCH FROM (final_etapa - inicio_etapa))::numeric, 2);
		RAISE NOTICE '=============================';
		

		RAISE NOTICE '=============================';
		RAISE NOTICE 'Carregando tabelas ERP';
		RAISE NOTICE '=============================';

		inicio_etapa := clock_timestamp();
		RAISE NOTICE '>> Trucamento tabela : bronze.erp_cliente_az12';
		TRUNCATE TABLE bronze.erp_cliente_az12;

		RAISE NOTICE '>> Inserindo dados em : bronze.erp_cliente_az12';
		COPY bronze.erp_cliente_az12
		FROM 'C:\sql-data-warehouse-project\datasets\fonte_erp\erp_cliente_az12.csv'
		WITH (
			HEADER true,
			DELIMITER ',',
			FORMAT csv
		);
		final_etapa := clock_timestamp();
		RAISE NOTICE '=============================';
		RAISE NOTICE 'Etapa concluida em % s';
			ROUND(EXTRACT(EPOCH FROM (final_etapa - inicio_etapa))::numeric, 2);
		RAISE NOTICE '=============================';
		

		inicio_etapa := clock_timestamp();
		RAISE NOTICE '>> Trucamento tabela : bronze.erp_localizacao_a101';
		TRUNCATE TABLE bronze.erp_localizacao_a101;

		RAISE NOTICE '>> Inserindo dados em : bronze.erp_localizacao_a101';
		COPY bronze.erp_localizacao_a101
		FROM 'C:\sql-data-warehouse-project\datasets\fonte_erp\erp_localizacao_a101.csv'
		WITH (
			HEADER true,
			DELIMITER ',',
			FORMAT csv
		);
		final_etapa := clock_timestamp();
		RAISE NOTICE '=============================';
		RAISE NOTICE 'Etapa concluida em % s';
			ROUND(EXTRACT(EPOCH FROM (final_etapa - inicio_etapa))::numeric, 2);
		RAISE NOTICE '=============================';
		

		inicio_etapa := clock_timestamp();
		RAISE NOTICE '>> Trucamento tabela : bronze.erp_produto_categoria_g1v2';
		TRUNCATE TABLE bronze.erp_produto_categoria_g1v2;

		RAISE NOTICE '>> Inserindo dados em : bronze.erp_produto_categoria_g1v2';
		COPY bronze.erp_produto_categoria_g1v2
		FROM 'C:\sql-data-warehouse-project\datasets\fonte_erp\erp_produto_categoria_g1v2.csv'
		WITH (
			HEADER true,
			DELIMITER ',',
			FORMAT csv
		);
		final_etapa := clock_timestamp();
		RAISE NOTICE '=============================';
		RAISE NOTICE 'Etapa concluida em % s';
			ROUND(EXTRACT(EPOCH FROM (final_etapa - inicio_etapa))::numeric, 2);
		RAISE NOTICE '=============================';
		

		final_batch := clock_timestamp();
		RAISE NOTICE '=============================';
		RAISE NOTICE 'Camada Bronze concluida!';
		RAISE NOTICE 'Duração total: % s';
			ROUND(EXTRACT(EPOCH FROM (final_batch - inicio_batch))::numeric, 2);
		RAISE NOTICE '=============================';

		
	EXCEPTION WHEN OTHERS THEN
		RAISE NOTICE '=============================';
		RAISE NOTICE 'ERRO durante o carregamento da camada Bronze';
		RAISE NOTICE 'Error Mensagem: %', SQLERRM;
		RAISE NOTICE 'Error Code: %', SQLSTATE;
		RAISE NOTICE '=============================';
	END;
END;
$$;

CALL bronze.carregar_bronze();