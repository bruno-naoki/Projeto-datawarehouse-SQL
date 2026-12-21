DROP TABLE IF EXISTS bronze.crm_cliente_info;
CREATE TABLE bronze.crm_cliente_info (
	cliente_id INTEGER, 
	cliente_key VARCHAR(50), 
	cliente_nome VARCHAR(50), 
	cliente_sobrenome VARCHAR(50), 
	cliente_estado_civil VARCHAR(50), 
	cliente_genero VARCHAR(50),
	cliente_data_criacao DATE
);
DROP TABLE IF EXISTS bronze.crm_produto_info;
CREATE TABLE bronze.crm_produto_info (
	produto_id INTEGER,
	produto_key VARCHAR(50),
	produto_nome VARCHAR(50),
	produto_custo INTEGER,
	produto_linha VARCHAR(50),
	produto_data_inicio DATE,
	produto_data_fim DATE
);

DROP TABLE IF EXISTS bronze.crm_detalhes_vendas;
CREATE TABLE bronze.crm_detalhes_vendas (
	vendas_pedido_num VARCHAR(50),
	vendas_produto_key VARCHAR(50),
	vendas_cliente_id INTEGER,
	vendas_data_pedido INTEGER,
	vendas_data_envio INTEGER,
	vendas_data_vencimento INTEGER,
	vendas_valor INTEGER,
	vendas_quantidade INTEGER,
	vendas_preco INTEGER
);

DROP TABLE IF EXISTS bronze.erp_localizacao_a101;
CREATE TABLE bronze.erp_localizacao_a101 (
	cid VARCHAR(50),
	pais VARCHAR(50)
);

DROP TABLE IF EXISTS bronze.erp_cliente_az12;
CREATE TABLE bronze.erp_cliente_az12 (
	cid VARCHAR(50),
	data_de_nascimento DATE,
	genero VARCHAR(50)
);

DROP TABLE IF EXISTS bronze.erp_produto_categoria_g1v2;
CREATE TABLE bronze.erp_produto_categoria_g1v2 (
	id VARCHAR(50), 
	categoria VARCHAR(50), 
	subcategoria VARCHAR(50), 
	manutencao VARCHAR(50)
);