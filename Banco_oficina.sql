CREATE DATABASE OficinaMecanica;
USE OficinaMecanica;

-- =========================
-- CLIENTE
-- =========================
CREATE TABLE Cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    TipoCliente VARCHAR(45),        -- PF ou PJ
    CPF_CNPJ VARCHAR(45) UNIQUE,
    Endereco VARCHAR(100),
    Contato VARCHAR(45)
);

-- =========================
-- VEÍCULO
-- =========================
CREATE TABLE Veiculo (
    idVeiculo INT AUTO_INCREMENT PRIMARY KEY,
    Marca VARCHAR(45),
    Modelo VARCHAR(45),
    Placa VARCHAR(20) UNIQUE,
    Cliente_idCliente INT,
    FOREIGN KEY (Cliente_idCliente) REFERENCES Cliente(idCliente)
);

-- =========================
-- SERVIÇO (Ordem de Serviço)
-- =========================
CREATE TABLE OrdemServico (
    idOrdemServico INT AUTO_INCREMENT PRIMARY KEY,
    Status VARCHAR(45),
    DataEmissao DATE,
    DataConclusao DATE,
    Valor FLOAT,
    Descricao VARCHAR(100),
    Cliente_idCliente INT,
    FOREIGN KEY (Cliente_idCliente) REFERENCES Cliente(idCliente)
);

-- =========================
-- SERVIÇO DETALHADO
-- =========================
CREATE TABLE Servico (
    idServico INT AUTO_INCREMENT PRIMARY KEY,
    TipoServico VARCHAR(45),
    Descricao VARCHAR(100),
    OrdemServico_id INT,
    FOREIGN KEY (OrdemServico_id) REFERENCES OrdemServico(idOrdemServico)
);

-- =========================
-- MECÂNICO
-- =========================
CREATE TABLE Mecanico (
    idMecanico INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100),
    Endereco VARCHAR(100),
    Contato VARCHAR(45)
);

-- Relacionamento N:N -> OrdemServico x Mecanico
CREATE TABLE OrdemServico_has_Mecanico (
    OrdemServico_id INT,
    Cliente_id INT,
    Mecanico_id INT,
    PRIMARY KEY (OrdemServico_id, Cliente_id, Mecanico_id),
    FOREIGN KEY (OrdemServico_id) REFERENCES OrdemServico(idOrdemServico),
    FOREIGN KEY (Cliente_id) REFERENCES Cliente(idCliente),
    FOREIGN KEY (Mecanico_id) REFERENCES Mecanico(idMecanico)
);

-- =========================
-- MÃO DE OBRA
-- =========================
CREATE TABLE MaoDeObra (
    idMaoDeObra INT AUTO_INCREMENT PRIMARY KEY,
    Valor FLOAT,
    Descricao VARCHAR(100),
    Servico_id INT,
    FOREIGN KEY (Servico_id) REFERENCES Servico(idServico)
);

-- =========================
-- PRODUTO / PEÇAS
-- =========================
CREATE TABLE Produto (
    idProduto INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(45),
    Valor FLOAT,
    OrdemServico_id INT,
    FOREIGN KEY (OrdemServico_id) REFERENCES OrdemServico(idOrdemServico)
);

-- =========================
-- ESTOQUE
-- =========================
CREATE TABLE Estoque (
    idEstoque INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(45),
    Marca VARCHAR(45)
);

-- Relacionamento N:N -> Produto x Estoque
CREATE TABLE Produto_has_Estoque (
    Produto_id INT,
    Estoque_id INT,
    Quantidade INT,
    PRIMARY KEY (Produto_id, Estoque_id),
    FOREIGN KEY (Produto_id) REFERENCES Produto(idProduto),
    FOREIGN KEY (Estoque_id) REFERENCES Estoque(idEstoque)
);

-- =========================
-- CONSERTO
-- =========================
CREATE TABLE Conserto (
    idConserto INT AUTO_INCREMENT PRIMARY KEY,
    TipoReparo VARCHAR(45),
    Descricao VARCHAR(100),
    Servico_id INT,
    FOREIGN KEY (Servico_id) REFERENCES Servico(idServico)
);

-- =========================
-- REVISÃO
-- =========================
CREATE TABLE Revisao (
    idRevisao INT AUTO_INCREMENT PRIMARY KEY,
    TipoRevisao VARCHAR(45),
    Descricao VARCHAR(100),
    Servico_id INT,
    FOREIGN KEY (Servico_id) REFERENCES Servico(idServico)
);
