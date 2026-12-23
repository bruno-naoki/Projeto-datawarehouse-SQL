--Checar espaços indesejados
--Limpeza : sem espaços no inicio e no final

SELECT cliente_genero
FROM bronze.crm_cliente_info
WHERE cliente_genero != TRIM(cliente_genero)