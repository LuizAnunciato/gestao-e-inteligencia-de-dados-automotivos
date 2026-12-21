-- Criação do banco de dados gestao_inteligencia_dados_automotivos
CREATE DATABASE gestao_inteligencia_dados_automotivos;

-- Selecionando o banco de dados criado
USE gestao_inteligencia_dados_automotivos;

-- Criação da tabela Clientes
CREATE TABLE Clientes (
    id_client INT PRIMARY KEY, 
    age SMALLINT NOT NULL, 
    monthly_income DECIMAL(10,2) NOT NULL,
    city VARCHAR(100) NOT NULL, 
    state CHAR(2) NOT NULL, 
    gender VARCHAR(30) NOT NULL, 
    education_level VARCHAR(100) NOT NULL
);

-- Criação da tabela Automoveis
CREATE TABLE Automoveis (
    auto_id VARCHAR(30) PRIMARY KEY, 
    auto_brand VARCHAR(100) NOT NULL, 
    auto_model VARCHAR(100) NOT NULL, 
    auto_year SMALLINT NOT NULL, 
    auto_value DECIMAL(12,2) NOT NULL, 
    id_client INT NOT NULL,
    CONSTRAINT fk_auto_client
	    FOREIGN KEY (id_client)
        REFERENCES Clientes (id_client)
);

-- Exibindo a estrutura das tabelas
DESCRIBE Clientes;
DESCRIBE Automoveis;