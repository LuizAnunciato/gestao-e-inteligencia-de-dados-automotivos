# Auditoria de Qualidade dos Dados

Este documento reúne problemas de qualidade dos dados identificados durante a análise e o tratamento da tabela Automoveis do projeto Gestão e Inteligência de Dados Automotivos.

## Auditoria 02 — Marca e modelo não informados

### 1. Identificação

| Informação | Resultado |
|---|---|
| Tabela de origem | `Automoveis` |
| Campos analisados | `auto_brand` e `auto_model` |
| Registros identificados | 5 |
| Tipo de inconsistência | Dados ausentes |
| Tratamento realizado | Substituição de `NA` por `Não informado` nas colunas tratadas |

### 2. Descrição do problema

Durante a análise da tabela `Automoveis`, foram identificados 5 registros nos quais os campos `auto_brand` e `auto_model` apresentavam simultaneamente o valor `NA`.

Essa ocorrência caracteriza um problema de qualidade dos dados, especificamente relacionado à ausência de informações sobre a marca e o modelo dos automóveis.

Os demais campos desses registros apresentavam valores preenchidos, incluindo o identificador do automóvel, ano, valor e identificador do cliente.

### 3. Método de identificação

A identificação foi realizada durante o processo de auditoria e tratamento dos dados no Microsoft Excel, por meio da análise dos campos `auto_brand` e `auto_model`.

Foram identificados os registros em que ambos os campos apresentavam o valor `NA`, totalizando 5 automóveis.

### 4. Registros identificados

A tabela abaixo apresenta os 5 automóveis identificados, incluindo os valores originais e os respectivos valores após o tratamento.

| auto_id | auto_brand | auto_model | id_client | auto_brand_tratado | auto_model_tratado |
|---|---|---|---:|---|---|
| `1995NA1960` | NA | NA | 4505 | Não informado | Não informado |
| `2001NA12074` | NA | NA | 7133 | Não informado | Não informado |
| `2007NA12991` | NA | NA | 8769 | Não informado | Não informado |
| `2013NA10233` | NA | NA | 9035 | Não informado | Não informado |
| `2014NA1897` | NA | NA | 9534 | Não informado | Não informado |

### 5. Tratamento adotado

O tratamento foi realizado no Microsoft Excel por meio da criação das colunas auxiliares `auto_brand_tratado` e `auto_model_tratado`, preservando os valores originais da base.

Nos cinco registros identificados, o valor `NA` foi substituído por `Não informado` nas respectivas colunas tratadas.

Os demais campos foram mantidos, pois apresentavam valores válidos durante as verificações realizadas. Além disso, os cinco registros apresentaram correspondência com a tabela `Clientes` na verificação de integridade referencial.

As colunas tratadas serão utilizadas como fonte para a importação dos dados no banco de dados MySQL.

### 6. Conclusão

A auditoria identificou 5 registros com ausência simultânea de informações nos campos `auto_brand` e `auto_model` da tabela `Automoveis`.

O problema foi tratado por meio da padronização dos valores ausentes para `Não informado`, sem alteração dos dados originais e sem inclusão de informações não disponíveis na fonte.

Dessa forma, os cinco registros poderão ser mantidos no processo de importação, utilizando os valores das colunas tratadas para representar a ausência de informação sobre marca e modelo.

A ocorrência foi registrada na aba `auditoria` da planilha utilizada como fonte de análise.