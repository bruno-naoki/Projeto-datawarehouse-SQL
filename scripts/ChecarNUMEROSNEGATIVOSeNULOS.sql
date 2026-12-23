--Checar por NULOS ou Números negativos
--Limpeza : sem NULOS e verificação de números negativos

SELECT produto_custo
FROM bronze.crm_produto_info
WHERE produto_custo < 0 OR produto_custo IS NULL