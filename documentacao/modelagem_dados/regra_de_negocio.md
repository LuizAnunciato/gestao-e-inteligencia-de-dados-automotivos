# Regras de Negócio

## 1. Objetivo

Este documento tem como objetivo registrar as regras de negócio que orientam a estrutura e o relacionamento entre as entidades do projeto Gestão e Inteligência de Dados Automotivos.

As regras estabelecidas servem como referência para a modelagem e implementação do banco de dados, definindo as condições que devem ser respeitadas para manter a consistência das informações.

## 2. Entidades

O projeto contempla duas entidades principais:

- **Clientes:** armazena informações cadastrais e características dos clientes.
- **Automoveis:** armazena informações referentes aos automóveis associados aos clientes.

## 3. Regras de Relacionamento

O relacionamento entre as entidades `Clientes` e `Automoveis` é do tipo 1\:N (um para muitos), estabelecido por meio da relação entre `Clientes.id_client` e `Automoveis.id_client`.

As regras definidas são:

**Regra 01 — Associação entre cliente e automóveis**

Um cliente deve possuir pelo menos um automóvel, podendo estar associado a vários automóveis.

**Regra 02 — Associação entre automóvel e cliente**

Cada automóvel deve estar obrigatoriamente associado a um único cliente e somente um cliente.

**Regra 03 — Integridade referencial**

O identificador do cliente registrado na tabela `Automoveis` deve corresponder a um identificador existente na tabela `Clientes`, garantindo a integridade do relacionamento entre as entidades.

## 4. Considerações

As regras de negócio estabelecidas orientam a construção do modelo relacional e do modelo físico do banco de dados, servindo como referência para a definição das chaves primárias, chaves estrangeiras e restrições de integridade.

A implementação dessas regras deve respeitar a estrutura definida para o projeto, mantendo as entidades `Clientes` e `Automoveis` e o relacionamento 1\:N entre elas.
