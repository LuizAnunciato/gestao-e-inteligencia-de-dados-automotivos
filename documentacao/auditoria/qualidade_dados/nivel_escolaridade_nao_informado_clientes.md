# Auditoria de Qualidade dos Dados

Este documento reúne problemas de qualidade dos dados identificados durante a análise e o tratamento da tabela `Clientes` do projeto Gestão e Inteligência de Dados Automotivos.

## Auditoria 05 — Nível de escolaridade não informado

### 1. Identificação

| Informação | Resultado |
|---|---|
| Tabela de origem | `Clientes` |
| Campo analisado | `education_level` |
| Registros identificados | 15.129 |
| Tipo de inconsistência | Dados ausentes |
| Tratamento realizado | Substituição de `NA` por `Não informado` na coluna tratada |

### 2. Descrição do problema

Durante a análise da tabela `Clientes`, foram identificados 15.129 registros nos quais o campo `education_level` apresentava o valor `NA`.

Essa ocorrência caracteriza um problema de qualidade dos dados, especificamente relacionado à ausência de informações sobre o nível de escolaridade dos clientes.

Os registros identificados não apresentavam informações disponíveis na base original, impossibilitando determinar seus respectivos níveis de escolaridade a partir dos dados fornecidos.

### 3. Método de identificação

A identificação foi realizada durante o processo de auditoria e tratamento dos dados no Microsoft Excel, por meio da análise do campo `education_level`.

Foi utilizada uma coluna auxiliar denominada `education_level_tratado`, responsável por verificar valores vazios, ocorrências de `NA`, conteúdo não textual e compatibilidade com o limite de 100 caracteres definido para o campo `VARCHAR(100)`.

Após a aplicação das verificações, foram identificados 15.129 registros com o valor original `NA`, padronizados como `Não informado` na coluna tratada.

### 4. Registros identificados

Devido à quantidade elevada de registros identificados, não foi incluída uma tabela individual com todos os clientes nesta documentação.

A ocorrência foi contabilizada por meio dos filtros aplicados à coluna `education_level_tratado` no Microsoft Excel, permitindo identificar os 15.129 registros com ausência de informação.

### 5. Tratamento adotado

O tratamento foi realizado no Microsoft Excel por meio da criação da coluna auxiliar `education_level_tratado`, preservando os valores originais da base.

Nos 15.129 registros identificados, o valor original `NA` foi padronizado como `Não informado` na coluna `education_level_tratado`.

A coluna tratada será utilizada como fonte para a importação dos dados no banco de dados MySQL.

### 6. Conclusão

A auditoria identificou 15.129 registros com ausência de informação no campo `education_level` da tabela `Clientes`.

O problema foi tratado por meio da padronização dos valores ausentes para `Não informado`, sem alteração dos dados originais e sem inclusão de informações não disponíveis na fonte.

Dessa forma, os registros poderão ser mantidos no processo de importação, utilizando os valores da coluna tratada para representar a ausência de informação sobre o nível de escolaridade dos clientes.

A ocorrência foi registrada na aba `auditoria` da planilha utilizada como fonte de análise.