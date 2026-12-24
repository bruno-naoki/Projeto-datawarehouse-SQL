-- Verificar Datas inválidas para o projeto

SELECT DISTINCT
	data_de_nascimento
FROM bronze.erp_cliente_az12
WHERE data_de_nascimento < '1924-01-01' OR data_de_nascimento > NOW()