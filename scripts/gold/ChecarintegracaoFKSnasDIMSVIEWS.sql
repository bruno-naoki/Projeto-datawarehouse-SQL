--Checando integridade de Foreign Keys (Dimensões)

SELECT *
FROM gold.fact_vendas f
LEFT JOIN gold.dim_clientes c
ON c.clt_key = f.clt_key
LEFT JOIN gold.dim_produtos p
ON p.prdt_key = f.prdt_key
WHERE p.prdt_key IS NULL
