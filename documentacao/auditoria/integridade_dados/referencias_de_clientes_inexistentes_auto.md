# Auditoria de Integridade Referencial

Este documento reúne as inconsistências de integridade referencial identificadas durante a análise das tabelas `Clientes` e `Automoveis` do projeto Gestão e Inteligência de Dados Automotivos.

## Auditoria 01 — Referências de clientes inexistentes

### 1. Identificação

| Informação | Resultado |
|---|---|
| Tabela de origem | `Automoveis` |
| Campo analisado | `id_client` |
| Tabela de referência | `Clientes` |
| Campo referenciado | `id_client` |
| Registros identificados | 14 |
| Tipo de inconsistência | Chave estrangeira sem correspondência |

### 2. Descrição do problema

Foram identificados 14 registros na tabela `Automoveis` cujo campo `id_client` apresenta identificadores que não possuem correspondência na tabela `Clientes`.

Essa situação caracteriza uma inconsistência de integridade referencial, pois os automóveis estão associados a clientes que não foram encontrados na tabela de referência.

### 3. Método de identificação

A verificação foi realizada no Microsoft Excel, utilizando a função `CONT.SE` para comparar os identificadores da coluna `id_client` da tabela `Automoveis` com os identificadores da tabela `Clientes`.

Os registros foram classificados como `OK` quando havia correspondência e `SEM CLIENTE` quando o identificador não foi encontrado.

### 4. Identificadores encontrados

Os 14 identificadores sem correspondência foram:

`1000`, `1019`, `6553`, `8159`, `9068`, `9345`, `14466`, `15119`, `15728`, `18892`, `22205`, `24665`, `27527` e `27970`.

### 5. Registros de automóveis identificados

A tabela abaixo apresenta os 14 automóveis associados aos identificadores de clientes que não foram encontrados na tabela `Clientes`.

| auto_id | auto_brand | auto_model | auto_year | auto_value | id_client |
|---|---|---|---:|---:|---:|
| `2006Pe3536` | Peugeot | 307 Feline/Griff/Premi. 2.0 Flex 5p Aut | 2006 | 25000 | 18892 |
| `2004Re4409` | Renault | Clio RL / Yahoo/ Authent. 1.0 8V 5p | 2004 | 16000 | 15728 |
| `2014VW21089` | VW - VolksWagen | Gol (novo) 1.0 Mi Total Flex 8V 2p | 2014 | 40000 | 9068 |
| `2009VW29911` | VW - VolksWagen | Gol (novo) 1.0 Mi Total Flex 8V 4p | 2009 | 10000 | 14466 |
| `2008VW30072` | VW - VolksWagen | Gol 1.6 Mi Power Total Flex 8V 4p | 2008 | 20000 | 27970 |
| `2011JA17092` | JAC | J3 1.4 16V 5p Mec. | 2011 | 8000 | 24665 |
| `2011JA17397` | JAC | J3 1.4 16V 5p Mec. | 2011 | 26000 | 27527 |
| `2012JA541` | JAC | J3 turin Sedan 1.4 16V 4p Mec. | 2012 | 25000 | 6553 |
| `2012JA6909` | JAC | J3 turin Sedan 1.4 16V 4p Mec. | 2012 | 23715 | 15119 |
| `2012JA6692` | JAC | J5 Sedan 1.5 16V 4p Mec. | 2012 | 32260 | 22205 |
| `2008Mi3792` | Mitsubishi | OUTLANDER 3.0/ GT 3.0 V6 Aut. | 2008 | 41000 | 8159 |
| `2010VW20003` | VW - VolksWagen | Polo Sedan 1.6 Mi Total Flex 8V 4p | 2010 | 26000 | 9345 |
| `2009GM26099` | GM - Chevrolet | Vectra GT 2.0 MPFI 8V FlexPower Mec. | 2009 | 27000 | 1000 |
| `2002Ci33151` | Citroën | Xsara Picasso GLX /Brasil/Etoile 2.0 Mec | 2002 | 16000 | 1019 |

### 6. Tratamento adotado

Os registros serão mantidos na base original e separados para análise durante o processo de importação. Caso não seja possível encontrar os clientes correspondentes, os 14 registros não serão inseridos na tabela Automoveis enquanto a inconsistência persistir. 

### 7. Conclusão

A auditoria confirmou a existência de 14 referências de clientes sem correspondência na tabela `Clientes`.

Esses registros deverão ser tratados antes da inserção na tabela `Automoveis` do banco de dados com a restrição de chave estrangeira ativa, garantindo a integridade referencial.

A ocorrência foi registrada na aba `auditoria` da planilha utilizada como fonte de análise.