-- Importação de dados do arquivo CSV para a tabela Clientes
LOAD DATA LOCAL INFILE 'C:/Temp/clientes_banco_dados.csv'
INTO TABLE Clientes
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ';'
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    @id_client_tratado,
    @age_tratado,
    @monthly_income_tratado,
    @city_tratada,
    @state_tratado,
    @gender_tratado,
    @education_level_tratado
)
SET
    id_client = @id_client_tratado,
    age = @age_tratado,
    monthly_income = REPLACE(@monthly_income_tratado, ',', '.'),
    city = @city_tratada,
    state = @state_tratado,
    gender = @gender_tratado,
    education_level = @education_level_tratado;

-- Importação de dados do arquivo CSV para a tabela Automoveis
LOAD DATA LOCAL INFILE 'C:/Temp/automoveis_banco_dados.csv'
INTO TABLE Automoveis
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ';'
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(
    @auto_id_tratado,
    @auto_brand_tratado,
    @auto_model_tratado,
    @auto_year_tratado,
    @auto_value_tratado,
    @id_client_tratado
)
SET
    auto_id = @auto_id_tratado,
    auto_brand = @auto_brand_tratado,
    auto_model = @auto_model_tratado,
    auto_year = @auto_year_tratado,
    auto_value = REPLACE(@auto_value_tratado, ',', '.'),
    id_client = @id_client_tratado;

-- Contagem de registros importados
SELECT COUNT(*) FROM Clientes;
SELECT COUNT(*) FROM Automoveis;