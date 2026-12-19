# Auditoria de Qualidade dos Dados

Este documento reúne problemas de qualidade dos dados identificados durante a análise e o tratamento da tabela `Clientes` do projeto Gestão e Inteligência de Dados Automotivos.

## Auditoria 04 — Gênero não informado

### 1. Identificação

| Informação | Resultado |
|---|---|
| Tabela de origem | `Clientes` |
| Campo analisado | `gender` |
| Registros identificados | 3.949 |
| Tipo de inconsistência | Dados ausentes |
| Tratamento realizado | Substituição de `NA` por `Não informado` na coluna tratada |

### 2. Descrição do problema

Durante a análise da tabela `Clientes`, foram identificados 3.949 registros nos quais o campo `gender` apresentava o valor `NA`.

Essa ocorrência caracteriza um problema de qualidade dos dados, especificamente relacionado à ausência de informações sobre o gênero dos clientes.

Os registros identificados não apresentavam informações disponíveis na base original, impossibilitando determinar suas respectivas categorias de gênero a partir dos dados fornecidos.

### 3. Método de identificação

A identificação foi realizada durante o processo de auditoria e tratamento dos dados no Microsoft Excel, por meio da análise do campo `gender`.

Foi utilizada uma coluna auxiliar denominada `gender_tratado`, responsável por verificar valores vazios, ocorrências de `NA`, conteúdo não textual, compatibilidade com o limite de 30 caracteres definido para o campo `VARCHAR(30)` e categorias não reconhecidas.

Também foi realizada a padronização das categorias válidas, utilizando `Male` e `Female`.

Após a aplicação das verificações, foram identificados 3.949 registros com o valor original `NA`, padronizados como `Não informado` na coluna tratada.

### 4. Registros identificados

Devido à quantidade elevada de registros identificados, não foi incluída uma tabela individual com todos os clientes nesta documentação.

A ocorrência foi contabilizada por meio dos filtros aplicados à coluna `gender_tratado` no Microsoft Excel, permitindo identificar a quantidade de registros com ausência de informação.

### 5. Tratamento adotado

O tratamento foi realizado no Microsoft Excel por meio da criação da coluna auxiliar `gender_tratado`, preservando os valores originais da base.

Nos 3.949 registros identificados, o valor original `NA` foi padronizado como `Não informado` na coluna `gender_tratado`.

As categorias reconhecidas foram padronizadas como `Male` e `Female`, mantendo um padrão consistente de apresentação dos dados.

Os demais registros tiveram seus valores preservados após as verificações realizadas, mantendo os dados originais na coluna `gender`.

A coluna tratada será utilizada como fonte para a importação dos dados no banco de dados MySQL.

### 6. Conclusão

A auditoria identificou 3.949 registros com ausência de informação no campo `gender` da tabela `Clientes`.

O problema foi tratado por meio da padronização dos valores ausentes para `Não informado`, sem alteração dos dados originais e sem inclusão de informações não disponíveis na fonte.

Dessa forma, os registros poderão ser mantidos no processo de importação, utilizando os valores da coluna tratada para representar a ausência de informação sobre o gênero dos clientes.

A ocorrência foi registrada na aba `auditoria` da planilha utilizada como fonte de análise.