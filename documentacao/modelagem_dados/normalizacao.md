## Primeira Forma Normal (1FN)

**Regra:** Cada atributo deve armazenar um único valor (atomicidade), sem listas ou grupos repetidos em uma mesma coluna.

A análise da Primeira Forma Normal (1FN) foi realizada nas tabelas `Clientes` e `Automoveis`, considerando a estrutura definida no modelo relacional.

A tabela `Clientes` possui sete atributos, sendo `id_client` a chave primária (`PRIMARY KEY`), definida como `INT`.

A tabela `Automoveis` possui seis atributos, sendo `auto_id` a chave primária (`PRIMARY KEY`), definida como `VARCHAR(30)`, e `id_client` a chave estrangeira (`FOREIGN KEY`), definida como `INT`, referenciando `Clientes.id_client`.

Foi verificado que os atributos de ambas as tabelas representam informações individuais, sem a utilização de listas ou conjuntos de valores em uma mesma coluna. Cada registro representa uma única entidade: um cliente ou um automóvel.

Dessa forma, a estrutura analisada atende aos requisitos da Primeira Forma Normal (1FN).

**Observação:** A atomicidade dos atributos e a ausência de grupos repetidos são os aspectos que asseguram a 1FN.

## Segunda Forma Normal (2FN)

**Regra:** Todos os atributos não-chave devem depender integralmente da chave primária, sem dependências parciais.

A análise da Segunda Forma Normal (2FN) foi realizada nas tabelas `Clientes` e `Automoveis`, considerando suas respectivas chaves primárias.

A tabela `Clientes` possui uma chave primária simples (`id_client`), assim como a tabela `Automoveis`, cuja chave primária é `auto_id`.

Como ambas possuem chaves primárias formadas por apenas um atributo, não há possibilidade de ocorrência de dependências parciais. Dessa forma, todos os atributos não-chave, incluindo a chave estrangeira `id_client` da tabela `Automoveis`, dependem integralmente de suas respectivas chaves primárias.

Portanto, considerando que as tabelas atendem à Primeira Forma Normal (1FN), ambas também atendem aos requisitos da Segunda Forma Normal (2FN).

## Terceira Forma Normal (3FN)

**Regra:** Todos os atributos não-chave devem depender diretamente da chave primária, sem depender de outros atributos não-chave. Ou seja, não devem existir dependências transitivas.

A análise da Terceira Forma Normal (3FN) foi realizada nas tabelas `Clientes` e `Automoveis`, considerando as dependências funcionais entre seus atributos.

Na tabela `Clientes`, não foram identificadas dependências transitivas entre os atributos não-chave.

Na tabela `Automoveis`, foi identificada uma possível dependência funcional entre `auto_model` e `auto_brand`, uma vez que, nos registros analisados, cada modelo informado está associado a uma única marca.

Essa relação indica uma possível dependência transitiva entre `auto_id`, `auto_model` e `auto_brand`. Entretanto, os dados disponíveis não permitem confirmar se essa associação constitui uma regra funcional do domínio ou apenas uma característica da base analisada.

Dessa forma, a possível dependência foi registrada como um ponto de atenção, sem alterações na estrutura atual do modelo relacional.
