SELECT string_agg(column_name, ', ' ORDER BY ordinal_position) AS colunas
FROM information_schema.columns
WHERE table_schema = 'silver'
  AND table_name   = 'crm_cliente_info';