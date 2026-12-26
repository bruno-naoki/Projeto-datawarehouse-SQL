/*
===============================================================================
Procedure: Carregar Camada Silver (Bronze -> Silver)
===============================================================================
Objetivo do Script:
    Executa o processo de ETL (Extract, Transform, Load) para popular as
    tabelas do schema 'silver' a partir do schema 'bronze'.

Acoes Executadas:
    - Limpa (TRUNCATE) as tabelas da camada Silver.
    - Insere dados transformados e higienizados da Bronze para a Silver.

Parametros:
    Nenhum.
    Esta stored procedure nao recebe parametros nem retorna valores.

Exemplo de Uso:
    CALL silver.carregar_silver();
===============================================================================
*/
CREATE OR REPLACE PROCEDURE silver.carregar_silver()
LANGUAGE plpgsql
AS $$
DECLARE
    inicio_etapa TIMESTAMP;
    final_etapa  TIMESTAMP;
    inicio_batch TIMESTAMP;
    final_batch  TIMESTAMP;
BEGIN
    inicio_batch := clock_timestamp();
    RAISE NOTICE '=============================';
    RAISE NOTICE 'Carregando camada Silver';
    RAISE NOTICE '=============================';

    RAISE NOTICE '=============================';
    RAISE NOTICE 'Carregando tabelas CRM';
    RAISE NOTICE '=============================';

    -- 1. silver.crm_cliente_info
    inicio_etapa := clock_timestamp();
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
        cliente_data_criacao
    )
    SELECT
        cliente_id,
        cliente_key,
        TRIM(cliente_nome) AS cliente_nome,
        TRIM(cliente_sobrenome) AS cliente_sobrenome,
        CASE
            WHEN UPPER(TRIM(cliente_estado_civil)) = 'S' THEN 'Solteiro(a)'
            WHEN UPPER(TRIM(cliente_estado_civil)) = 'M' THEN 'Casado(a)'
            ELSE 'Não registrado'
        END AS cliente_estado_civil,
        CASE
            WHEN UPPER(TRIM(cliente_genero)) = 'F' THEN 'Feminino'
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
    ) t
    WHERE flag = 1;

    final_etapa := clock_timestamp();
    RAISE NOTICE 'Etapa concluida em % s', ROUND(EXTRACT(EPOCH FROM (final_etapa - inicio_etapa))::numeric, 2);

    -- 2. silver.crm_produto_info
    inicio_etapa := clock_timestamp();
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
        CASE
            WHEN UPPER(TRIM(produto_linha)) = 'M' THEN 'Trilha'
            WHEN UPPER(TRIM(produto_linha)) = 'R' THEN 'Speed'
            WHEN UPPER(TRIM(produto_linha)) = 'T' THEN 'Touring'
            WHEN UPPER(TRIM(produto_linha)) = 'S' THEN 'Outros'
            ELSE 'Nenhum'
        END AS produto_linha,
        CAST(produto_data_inicio AS DATE) AS produto_data_inicio,
        CAST(LEAD(produto_data_inicio) OVER (PARTITION BY produto_key ORDER BY produto_data_inicio) - 1 AS DATE) AS produto_data_fim
    FROM bronze.crm_produto_info;

    final_etapa := clock_timestamp();
    RAISE NOTICE 'Etapa concluida em % s', ROUND(EXTRACT(EPOCH FROM (final_etapa - inicio_etapa))::numeric, 2);

    -- 3. silver.crm_detalhes_vendas
    inicio_etapa := clock_timestamp();
    RAISE NOTICE 'Truncando tabela >> silver.crm_detalhes_vendas';
    TRUNCATE TABLE silver.crm_detalhes_vendas;
    RAISE NOTICE 'Inserindo dados na tabela >> silver.crm_detalhes_vendas';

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
        CASE
            WHEN vendas_data_pedido = 0 OR LENGTH(vendas_data_pedido::VARCHAR) != 8 THEN NULL
            ELSE TO_DATE(vendas_data_pedido::VARCHAR, 'YYYYMMDD')
        END AS vendas_data_pedido,
        CASE
            WHEN vendas_data_envio = 0 OR LENGTH(vendas_data_envio::VARCHAR) != 8 THEN NULL
            ELSE TO_DATE(vendas_data_envio::VARCHAR, 'YYYYMMDD')
        END AS vendas_data_envio,
        CASE
            WHEN vendas_data_vencimento = 0 OR LENGTH(vendas_data_vencimento::VARCHAR) != 8 THEN NULL
            ELSE TO_DATE(vendas_data_vencimento::VARCHAR, 'YYYYMMDD')
        END AS vendas_data_vencimento,
        CASE
            WHEN vendas_valor IS NULL OR vendas_valor <= 0 OR vendas_valor != vendas_quantidade * ABS(vendas_preco)
            THEN vendas_quantidade * ABS(vendas_preco)
            ELSE vendas_valor
        END AS vendas_valor,
        vendas_quantidade,
        CASE
            WHEN vendas_preco IS NULL OR vendas_preco <= 0
            THEN vendas_valor / NULLIF(vendas_quantidade, 0)
            ELSE vendas_preco
        END AS vendas_preco
    FROM bronze.crm_detalhes_vendas;

    final_etapa := clock_timestamp();
    RAISE NOTICE 'Etapa concluida em % s', ROUND(EXTRACT(EPOCH FROM (final_etapa - inicio_etapa))::numeric, 2);

    RAISE NOTICE '=============================';
    RAISE NOTICE 'Carregando tabelas ERP';
    RAISE NOTICE '=============================';

    -- 4. silver.erp_cliente_az12
    inicio_etapa := clock_timestamp();
    RAISE NOTICE 'Truncando tabela >> silver.erp_cliente_az12';
    TRUNCATE TABLE silver.erp_cliente_az12;
    RAISE NOTICE 'Inserindo dados na tabela >> silver.erp_cliente_az12';

    INSERT INTO silver.erp_cliente_az12 (
        cid,
        data_de_nascimento,
        genero
    )
    SELECT
        CASE
            WHEN cid LIKE 'NAS%' THEN SUBSTR(cid, 4, LENGTH(cid))
            ELSE cid
        END AS cid,
        CASE
            WHEN data_de_nascimento > CURRENT_DATE THEN NULL
            ELSE data_de_nascimento
        END AS data_de_nascimento,
        CASE
            WHEN UPPER(TRIM(genero)) IN ('F', 'FEMALE') THEN 'Feminino'
            WHEN UPPER(TRIM(genero)) IN ('M', 'MALE') THEN 'Masculino'
            ELSE 'Outros'
        END AS genero
    FROM bronze.erp_cliente_az12;

    final_etapa := clock_timestamp();
    RAISE NOTICE 'Etapa concluida em % s', ROUND(EXTRACT(EPOCH FROM (final_etapa - inicio_etapa))::numeric, 2);

    -- 5. silver.erp_localizacao_a101
    inicio_etapa := clock_timestamp();
    RAISE NOTICE 'Truncando tabela >> silver.erp_localizacao_a101';
    TRUNCATE TABLE silver.erp_localizacao_a101;
    RAISE NOTICE 'Inserindo dados na tabela >> silver.erp_localizacao_a101';

    INSERT INTO silver.erp_localizacao_a101 (
        cid,
        pais
    )
    SELECT
        REPLACE(cid, '-', '') AS cid,
        CASE
            WHEN TRIM(pais) = 'DE' THEN 'Germany'
            WHEN TRIM(pais) IN ('US', 'USA') THEN 'United States'
            WHEN TRIM(pais) = '' OR pais IS NULL THEN 'Nenhum'
            ELSE TRIM(pais)
        END AS pais
    FROM bronze.erp_localizacao_a101;

    final_etapa := clock_timestamp();
    RAISE NOTICE 'Etapa concluida em % s', ROUND(EXTRACT(EPOCH FROM (final_etapa - inicio_etapa))::numeric, 2);

    -- 6. silver.erp_produto_categoria_g1v2
    inicio_etapa := clock_timestamp();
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
        CASE
        WHEN TRIM(categoria) = 'Bikes' THEN 'Bicicletas'
        WHEN TRIM(categoria) = 'Components' THEN 'Componentes'
        WHEN TRIM(categoria) = 'Clothing' THEN 'Vestuário'
        WHEN TRIM(categoria) = 'Accessories' THEN 'Acessórios'
        ELSE 'Outros'
    END AS categoria,
        subcategoria,
        manutencao
    FROM bronze.erp_produto_categoria_g1v2;

    final_etapa := clock_timestamp();
    RAISE NOTICE 'Etapa concluida em % s', ROUND(EXTRACT(EPOCH FROM (final_etapa - inicio_etapa))::numeric, 2);

    final_batch := clock_timestamp();
    RAISE NOTICE '=============================';
    RAISE NOTICE 'Carga Silver concluida em % s', ROUND(EXTRACT(EPOCH FROM (final_batch - inicio_batch))::numeric, 2);
    RAISE NOTICE '=============================';
END
$$;

CALL silver.carregar_silver();