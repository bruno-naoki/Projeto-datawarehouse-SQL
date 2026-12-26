# Dicionário de Dados — Camada Gold

Este dicionário documenta as tabelas/views da camada **Gold** do Data Warehouse (Data Mart com Esquema Estrela / *Star Schema*).

---

## 1. `gold.dim_clientes`
**Objetivo:** Armazena informações cadastrais e demográficas dos clientes.

| Nome da Coluna         | Tipo de Dado | Descrição                                                                                                     |
|:-----------------------| :--- |:--------------------------------------------------------------------------------------------------------------|
| `clt_key`              | `INT` | Chave substituta (*surrogate key*) que identifica de forma única cada registro de cliente na tabela dimensão. |
| `cliente_id`           | `INT` | Identificador numérico único atribuído a cada cliente.                                                        |
| `cliente_numero`       | `VARCHAR(50)` | Identificador alfanumérico que representa o cliente, usado para rastreamento e referência.                    |
| `nome`                 | `VARCHAR(50)` | Primeiro nome do cliente, conforme registrado no sistema.                                                     |
| `sobrenome`            | `VARCHAR(50)` | Sobrenome ou nome de família do cliente.                                                                      |
| `pais`                 | `VARCHAR(50)` | País de residência do cliente (ex.: `'Australia'`).                                                           |
| `estado_civil`         | `VARCHAR(50)` | Estado civil do cliente (ex.:`'Casado(a)'`, `'Solteiro(a)'`).                                                 |
| `genero`               | `VARCHAR(50)` | Gênero do cliente (ex.: `'Masculino'`, `'Feminino'`, `'Outros'`).                                             |
| `data_de_nascimento`   | `DATE` | Data de nascimento do cliente, formatada como `YYYY-MM-DD` (ex.: `1971-10-06`).                               |
| `cliente_data_criacao` | `DATE` | Data em que o registro do cliente foi criado no sistema.                                                      |

---

## 2. `gold.dim_produtos`
**Objetivo:** Fornece informações sobre os produtos e seus atributos.

| Nome da Coluna        | Tipo de Dado | Descrição                                                                                               |
|:----------------------| :--- |:--------------------------------------------------------------------------------------------------------|
| `prdt_key`            | `INT` | Chave substituta (*surrogate key*) que identifica de forma única cada registro de produto na dimensão.  |
| `produto_id`          | `INT` | Identificador único atribuído ao produto para rastreamento interno e referência.                        |
| `produto_numero`      | `VARCHAR(50)` | Código alfanumérico estruturado que representa o produto, usado para categorização ou estoque.          |
| `produto_nome`        | `VARCHAR(50)` | Nome descritivo do produto, incluindo detalhes como tipo, cor e tamanho.                                |
| `categoria_id`        | `VARCHAR(50)` | Identificador único da categoria do produto, vinculando-o à sua classificação de alto nível.            |
| `categoria`           | `VARCHAR(50)` | Classificação mais ampla do produto (ex.: `Bicicletas`, `Componentes`) para agrupar itens relacionados. |
| `subcategoria`        | `VARCHAR(50)` | Classificação mais detalhada do produto dentro da categoria, como o tipo específico de produto.         |
| `manutencao`          | `VARCHAR(50)` | Indica se o produto requer manutenção (ex.: `'Yes'`, `'No'`).                                           |
| `produto_custo`       | `INT` | Custo ou preço base do produto, medido em unidades monetárias.                                          |
| `produto_linha`       | `VARCHAR(50)` | Linha ou série específica à qual o produto pertence (ex.: `Speed`, `Trilha`).                           |
| `produto_data_inicio` | `DATE` | Data em que o produto passou a estar disponível para venda ou uso.                                      |
| `produto_data_fim`    | `DATE` | Data em que o produto passou pela atualizção de preco.                                                  |


---

## 3. `gold.fact_vendas`
**Objetivo:** Armazena os dados transacionais de vendas para fins analíticos.

| Nome da Coluna           | Tipo de Dado | Descrição                                                                                         |
|:-------------------------| :--- |:--------------------------------------------------------------------------------------------------|
| `vendas_pedidos_num`     | `VARCHAR(50)` | Identificador alfanumérico único de cada pedido de venda (ex.: `'SO54496'`).                      |
| `prdt_key`               | `INT` | Chave substituta que relaciona o pedido à tabela dimensão de produtos (`gold.dim_produtos`).      |
| `vendas_data_pedido`     | `INT` | Chave substituta que relaciona o pedido à tabela dimensão de clientes (`gold.dim_clientes`).      |
| `vendas_data_pedido`     | `DATE` | Data em que o pedido foi realizado.                                                               |
| `vendas_data_envio`      | `DATE` | Data em que o pedido foi enviado ao cliente.                                                      |
| `vendas_data_vencimento` | `DATE` | Data de vencimento do pagamento do pedido.                                                        |
| `vendas_valor`           | `INT` | Valor monetário total da venda para o item da linha, em unidades monetárias inteiras (ex.: `25`). |
| `vendas_quantidade`      | `INT` | Quantidade de unidades do produto pedidas no item da linha (ex.: `1`).                            |
| `vendas_preco`           | `INT` | Preço por unidade do produto no item da linha, em unidades monetárias inteiras (ex.: `25`).       |