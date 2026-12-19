# Auditoria de Qualidade dos Dados

Este documento reúne problemas de qualidade dos dados identificados durante a análise e o tratamento da tabela `Clientes` do projeto Gestão e Inteligência de Dados Automotivos.

## Auditoria 03 — Cidades não informadas

### 1. Identificação

| Informação | Resultado |
|---|---|
| Tabela de origem | `Clientes` |
| Campo analisado | `city` |
| Registros identificados | 29 |
| Tipo de inconsistência | Dados ausentes |
| Tratamento realizado | Substituição de `NA` por `Não informado` na coluna tratada |

### 2. Descrição do problema

Durante a análise da tabela `Clientes`, foram identificados 29 registros nos quais o campo `city` apresentava o valor `NA`.

Essa ocorrência caracteriza um problema de qualidade dos dados, especificamente relacionado à ausência de informações sobre a cidade de residência dos clientes.

Os registros identificados apresentavam o campo `city` sem informação disponível na base original, impossibilitando determinar suas respectivas cidades a partir dos dados fornecidos.

### 3. Método de identificação

A identificação foi realizada durante o processo de auditoria e tratamento dos dados no Microsoft Excel, por meio da análise do campo `city`.

Foi utilizada uma coluna auxiliar denominada `city_tratada`, responsável por verificar valores vazios, ocorrências de `NA`, conteúdo não textual e compatibilidade com o limite de 100 caracteres definido para o campo `VARCHAR(100)`.

Após a aplicação das verificações, foram identificados 29 registros com o valor original `NA`, padronizados como `Não informado` na coluna tratada.

### 4. Registros identificados

A tabela abaixo apresenta os 29 clientes identificados, incluindo os valores originais e o respectivo resultado após o tratamento.

| id_client | city | state | city_tratada |
|---:|---|---|---|
| 1093 | NA | SP | Não informado |
| 1279 | NA | TO | Não informado |
| 2606 | NA | PE | Não informado |
| 3334 | NA | RJ | Não informado |
| 5031 | NA | MG | Não informado |
| 5726 | NA | BA | Não informado |
| 6224 | NA | GO | Não informado |
| 7001 | NA | RS | Não informado |
| 7931 | NA | MG | Não informado |
| 7938 | NA | CE | Não informado |
| 10154 | NA | CE | Não informado |
| 13272 | NA | RS | Não informado |
| 13569 | NA | SC | Não informado |
| 13626 | NA | SP | Não informado |
| 14198 | NA | SP | Não informado |
| 14635 | NA | SP | Não informado |
| 14954 | NA | SP | Não informado |
| 16656 | NA | MG | Não informado |
| 18136 | NA | SP | Não informado |
| 19679 | NA | PR | Não informado |
| 19831 | NA | SC | Não informado |
| 21622 | NA | SP | Não informado |
| 21704 | NA | MG | Não informado |
| 22574 | NA | CE | Não informado |
| 24669 | NA | RJ | Não informado |
| 27145 | NA | SP | Não informado |
| 29526 | NA | SP | Não informado |
| 30200 | NA | RS | Não informado |
| 30823 | NA | RS | Não informado |

### 5. Tratamento adotado

O tratamento foi realizado no Microsoft Excel por meio da criação da coluna auxiliar `city_tratada`, preservando os valores originais da base.

Nos 29 registros identificados, o valor original `NA` foi padronizado como `Não informado` na coluna `city_tratada`.

Os demais registros tiveram seus valores preservados após as verificações realizadas, mantendo os dados originais na coluna `city`.

A coluna tratada será utilizada como fonte para a importação dos dados no banco de dados MySQL.

### 6. Conclusão

A auditoria identificou 29 registros com ausência de informação no campo `city` da tabela `Clientes`.

O problema foi tratado por meio da padronização dos valores ausentes para `Não informado`, sem alteração dos dados originais e sem inclusão de informações não disponíveis na fonte.

Dessa forma, os 29 registros poderão ser mantidos no processo de importação, utilizando os valores da coluna tratada para representar a ausência de informação sobre a cidade dos clientes.

A ocorrência foi registrada na aba `auditoria` da planilha utilizada como fonte de análise.