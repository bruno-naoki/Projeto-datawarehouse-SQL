DROP TABLE IF EXISTS silver.crm_cliente_info;
CREATE TABLE silver.crm_cliente_info (
	cliente_id INTEGER, 
	cliente_key VARCHAR(50), 
	cliente_nome VARCHAR(50), 
	cliente_sobrenome VARCHAR(50), 
	cliente_estado_civil VARCHAR(50), 
	cliente_genero VARCHAR(50),
	cliente_data_criacao DATE,
	dwh_criado_em TIMESTAMPTZ DEFAULT NOW()
);
DROP TABLE IF EXISTS silver.crm_produto_info;
CREATE TABLE silver.crm_produto_info (
	produto_id INTEGER,
	categoria_id VARCHAR(50),
	produto_key VARCHAR(50),
	produto_nome VARCHAR(50),
	produto_custo INTEGER,
	produto_linha VARCHAR(50),
	produto_data_inicio DATE,
	produto_data_fim DATE,
	dwh_criado_em TIMESTAMPTZ DEFAULT NOW()
);

DROP TABLE IF EXISTS silver.crm_detalhes_vendas;
CREATE TABLE silver.crm_detalhes_vendas (
	vendas_pedido_num VARCHAR(50),
	vendas_produto_key VARCHAR(50),
	vendas_cliente_id INTEGER,
	vendas_data_pedido DATE,
	vendas_data_envio DATE,
	vendas_data_vencimento DATE,
	vendas_valor INTEGER,
	vendas_quantidade INTEGER,
	vendas_preco INTEGER,
	dwh_criado_em TIMESTAMPTZ DEFAULT NOW()
);

DROP TABLE IF EXISTS silver.erp_localizacao_a101;
CREATE TABLE silver.erp_localizacao_a101 (
	cid VARCHAR(50),
	pais VARCHAR(50),
	dwh_criado_em TIMESTAMPTZ DEFAULT NOW()
);

DROP TABLE IF EXISTS silver.erp_cliente_az12;
CREATE TABLE silver.erp_cliente_az12 (
	cid VARCHAR(50),
	data_de_nascimento DATE,
	genero VARCHAR(50),
	dwh_criado_em TIMESTAMPTZ DEFAULT NOW()
);

DROP TABLE IF EXISTS silver.erp_produto_categoria_g1v2;
CREATE TABLE silver.erp_produto_categoria_g1v2 (
	id VARCHAR(50), 
	categoria VARCHAR(50), 
	subcategoria VARCHAR(50), 
	manutencao VARCHAR(50),
	dwh_criado_em TIMESTAMPTZ DEFAULT NOW()
);