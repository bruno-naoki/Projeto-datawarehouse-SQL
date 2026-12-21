# Padrões de nomenclatura

### Padrões de nomenclatura

Este documento descreve as convenções de nomenclatura utilizadas para *schemas*, tabelas, *views*, colunas e outros objetos no Data Warehouse.

### Princípios Gerais

- **Convenções de Nomenclatura:** Utilize `snake_case`, com letras minúsculas e *underscores* (`_`) para separar as palavras.
- **Idioma:** Utilize o inglês para dim e sistemas . Português para identificações de coluna para todos os nomes.
- **Evite Palavras Reservadas:** Não utilize palavras reservadas do SQL como nomes de objetos.

### Regras da camada Bronze

Todos os nomes devem começar com o nome do sistema de origem, e os nomes das tabelas devem corresponder exatamente aos seus nomes originais, sem renomeação.

`<sourcesystem>_<entity>`

- `<sourcesystem>`: Nome do sistema de origem (ex.: `crm`, `erp`).
- `<entity>`: Nome exato da tabela no sistema de origem.
- **Exemplo:** `crm_cliente_info` → Informações de clientes provenientes do sistema CRM.

### Regras da camada Silver

Todos os nomes devem começar com o nome do sistema de origem, e os nomes das tabelas devem corresponder exatamente aos seus nomes originais, sem renomeação.

`<sourcesystem>_<entity>`

- `<sourcesystem>`: Nome do sistema de origem (ex.: `crm`, `erp`).
- `<entity>`: Nome exato da tabela no sistema de origem.
- **Exemplo:** `crm_cliente_info` → Informações de clientes provenientes do sistema CRM.

### Regras da camada Gold

Todos os nomes devem usar identificadores significativos e alinhados ao negócio para as tabelas, começando com o prefixo de categoria.

`<category>_<entity>`

- `<category>`: Descreve o papel da tabela, como `dim` (dimensão) ou `fact` (tabela fato).
- `<entity>`: Nome descritivo da tabela, alinhado ao domínio de negócio (ex.: `customers`, `products`, `sales`).

**Exemplos:**

- `dim_clientes` → Tabela dimensão para dados de clientes.
- `fact_vendas` → Tabela fato contendo transações de vendas.

### Glossário de Padrões de Categoria

| Padrão | Significado | Exemplo(s) |
| --- | --- | --- |
| `dim_` | Tabela dimensão | `dim_clientes`, `dim_produtos` |
| `fact_` | Tabela fato | `fact_vendas` |
| `report_` | Tabela de relatório | `report_clientes`, `report_vendas_mes` |
|  |  |  |

### Padrões de Nomenclatura de Colunas

**Chaves Substitutas (Surrogate Keys)**
Todas as chaves primárias em tabelas dimensão devem usar o sufixo `_key`.

`<table_name>_key`

- `<table_name>`: Refere-se ao nome da tabela ou entidade à qual a chave pertence.
- `_key`: Sufixo que indica que esta coluna é uma chave substituta (*surrogate key*).
- **Exemplo:** `clientes_key` → Chave substituta na tabela `dim_clientes`.

**Colunas Técnicas**

Todas as colunas técnicas devem começar com o prefixo `dwh_`, seguido por um nome descritivo que indique a finalidade da coluna.

`dwh_<column_name>`

- `dwh`: Prefixo exclusivo para metadados gerados pelo sistema.
- `<column_name>`: Nome descritivo que indica a finalidade da coluna.
- **Exemplo:** `dwh_carregar_data` → Coluna gerada pelo sistema usada para armazenar a data em que o registro foi carregado.

### Stored Procedure

Todas as *stored procedures* usadas para carga de dados devem seguir o padrão de nomenclatura:

`carregar_<layer>`

- `<layer>`: Representa a camada que está sendo carregada, como `bronze`, `silver` ou `gold`.

**Exemplos:**

- `carregar_bronze` → *Stored procedure* para carregar dados na camada Bronze.
- `carregar_silver` → *Stored procedure* para carregar dados na camada Silver.