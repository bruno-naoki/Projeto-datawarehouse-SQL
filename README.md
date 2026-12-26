# Projeto-datawarehouse-SQL
Construção guiada (DatawithBaara) de um datawarehouse moderno com PostgreSQL, processos ETL, modelagem de dados e de banco de dados e análises.
# Data Warehouse e Analytics

Este é um projeto guiado com instrução de  
* **YouTube:** [Data with Baraa](https://www.youtube.com/@DataWithBaraa)
* **GitHub:** [DataWithBaraa](https://github.com/DataWithBaraa).

Com objetivo de demonstrar a criação de um data warehouse projetado para um projeto de portfolio destacando práticas do setor de dados para aprendizado de conceitos, estrutura e manipulação de dados.


---

## Arquitetura de Dados

A arquitetura de dados deste projeto segue a **Arquitetura Medalhão**, dividida nas camadas **Bronze**, **Silver** e **Gold**:

![Arquitetura de dados](docs/Arquiteturadedados.png)

* **Camada Bronze:** Armazena dados brutos exatamente como vêm dos sistemas de origem (*as-is*). Os dados são inseridos de arquivos CSV para um banco de dados PostgreSQL.
* **Camada Silver:** Esta camada inclui processos de limpeza, padronização e normalização de dados para preparar os dados para análise.
* **Camada Gold:** Abriga dados prontos para o negócio, modelados em um *star schema* necessário para relatórios e *analytics*.

## Estrutura do Repositório

```text
Projeto-datawarehouse-SQL/
├── datasets/
├── docs/
│   ├── Arquitetura de dados.png
│   ├── DataMartModeloEsquemaEstrela.drawio.png
│   ├── dicionario_colunas_dados.md
│   ├── fluxodedados.drawio.png
│   ├── Goldexploracaoentidades.drawio.png
│   ├── Padrões de nomenclatura.md
│   └── RelacionamentoDeTabelas.drawio.png
├── scripts/
│   ├── bronze/
│   │   ├── carregar_camada_bronze.sql
│   │   └── ddl_camada_bronze.sql
│   ├── gold/
│   └── silver/
│    ├── ChecarDATASINVALIDASiniciofim.sql
│    ├── ChecarDATASINVALIDASsilvercliente.sql
│    ├── ChecarDATASPEDIDOSinconsistenciacomoutrasdatas.sql
│    ├── ChecarESPACOSindesejados.sql
│    ├── ChecarNULOSouPKduplicados.sql
│    ├── ChecarNUMEROSNEGATIVOSeNULOS.sql
│    ├── ChecarVALORSePRECOSvaloresnegativoseinconsistencias.sql
│    ├── criar tabelas.sql
│    ├── PegarCOLUNASNOMESdetabelas.sql
│    └── verificarPADRONIZAÇÃOeconsistenciadecolunas.sql
├── LICENSE
└── README.md
```
---

## Visão Geral do Projeto

Este projeto envolve:

* **Arquitetura de Dados:** Projetar um *data warehouse* moderno usando a Arquitetura Medalhão com as camadas Bronze, Silver e Gold.
* **Pipelines de ETL:** Extrair, transformar e carregar dados dos sistemas de origem para o *warehouse*.
* **Modelagem de Dados:** Desenvolver tabelas fato e dimensão otimizadas para consultas analíticas.
* **Analytics e Relatórios:** Criar relatórios baseados em SQL e *dashboards* para *insights* acionáveis.

---

## Detalhamento das Camadas

### Camada Bronze
* **Definição / Conteúdo:** Dados brutos e não processados, exatamente como vêm das fontes (*as-is*)
* **Objetivo:** Rastreabilidade e depuração (*debugging*)
* **Tipo de Objeto:** Tabelas
* **Método de Carga:** Carga completa (*Full Load* — *Truncate & Insert*)
* **Transformação de Dados:** Nenhuma (*as-is*)
* **Público-Alvo:** Engenheiros de Dados

### Camada Silver
* **Definição / Conteúdo:** Dados limpos e padronizados (camada intermediária)
* **Objetivo:** Preparar dados para análise
* **Tipo de Objeto:** Tabelas
* **Método de Carga:** Carga completa (*Full Load* — *Truncate & Insert*)
* **Transformação de Dados:** Limpeza de dados; padronização de dados; normalização de dados / colunas derivadas; enriquecimento de dados
* **Público-Alvo:** Engenheiros de Dados e Analistas de Dados

### Camada Gold
* **Definição / Conteúdo:** Dados prontos para o negócio
* **Objetivo:** Fornecer dados para consumo em relatórios e análises (*analytics*)
* **Tipo de Objeto:** *Views* (*Star Schema* e objetos agregados / tabelas achatadas)
* **Método de Carga:** Nenhum
* **Transformação de Dados:** Integração de dados; agregação de dados; lógica e regras de negócio; modelagem de dados
* **Público-Alvo:** Analistas de Dados e Usuários de Negócio

---

## Áreas de Destaque

Este repositório busca demonstrar experiência em:

* Desenvolvimento SQL
* Arquitetura de Dados
* Engenharia de Dados
* Desenvolvimento de Pipelines de ETL
* Modelagem de Dados
* Análise de Dados (*Data Analytics*)

## Construção do Data Warehouse (Engenharia de Dados)

### Objetivo
Desenvolver um *data warehouse* moderno usando PostgreSQL para consolidar dados de vendas, permitindo relatórios analíticos e tomadas de decisão informadas.

### Especificações
* **Fontes de Dados:** Importar dados de dois sistemas de origem (ERP e CRM) fornecidos como arquivos CSV.
* **Qualidade de Dados:** Limpar e resolver problemas de qualidade de dados antes da análise.
* **Integração:** Combinar ambas as fontes em um único modelo de dados amigável, projetado para consultas analíticas.
* **Escopo:** Focar apenas no conjunto de dados mais recente; a historização dos dados não é necessária.
* **Documentação:** Fornecer documentação clara do modelo de dados para apoiar tanto as partes interessadas do negócio (*stakeholders*) quanto as equipes de *analytics*.

---

## BI: Analytics e Relatórios (Análise de Dados)

### Objetivo
Desenvolver análises baseadas em SQL para entregar *insights* detalhados sobre:
* Comportamento do Cliente (*Customer Behavior*)
* Desempenho de Produtos (*Product Performance*)
* Tendências de Vendas (*Sales Trends*)

Esses *insights* capacitam os *stakeholders* com métricas-chave de negócio, permitindo a tomada de decisões estratégicas.

Para mais detalhes, consulte docs/requirements.md.
