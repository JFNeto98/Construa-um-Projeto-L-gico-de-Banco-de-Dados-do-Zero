USE OficinaMecanica;

-- =========================
-- CLIENTES
-- =========================
INSERT INTO Cliente (idCliente, TipoCliente, CPF_CNPJ, Endereco, Contato)
VALUES
(1, 'PF', '12345678901', 'Rua das Flores, 123 - SP', '11999999999'),
(2, 'PF', '98765432100', 'Av. Paulista, 456 - SP', '11988888888'),
(3, 'PJ', '11222333000144', 'Rua Central, 999 - RJ', '21977777777');

-- =========================
-- VEÍCULOS
-- =========================
INSERT INTO Veiculo (idVeiculo, Marca, Modelo, Placa, Cliente_idCliente)
VALUES
(1, 'Toyota', 'Corolla', 'ABC1D23', 1),
(2, 'Honda', 'Civic', 'XYZ9K88', 2),
(3, 'Fiat', 'Toro', 'JKL3F55', 3);

-- =========================
-- MECÂNICOS
-- =========================
INSERT INTO Mecanico (idMecanico, Nome, Endereco, Contato)
VALUES
(1, 'Carlos Andrade', 'Rua do Mecânico, 12 - SP', '11911111111'),
(2, 'Fernanda Costa', 'Av. Mecânica, 55 - RJ', '21922222222');

-- =========================
-- ORDEM DE SERVIÇO
-- =========================
INSERT INTO OrdemServico (idOrdemServico, Status, DataEmissao, Valor, Descricao, DataConclusao, Cliente_idCliente)
VALUES
(1, 'Aberta', '2025-10-01', 1500.00, 'Troca de embreagem', NULL, 1),
(2, 'Concluída', '2025-09-15', 800.00, 'Revisão completa', '2025-09-20', 2),
(3, 'Aberta', '2025-10-02', 450.00, 'Troca de óleo + filtros', NULL, 3);

-- =========================
-- SERVIÇOS
-- =========================
INSERT INTO Servico (idServico, TipoServico, Descricao, OrdemServico_id)
VALUES
(1, 'Conserto', 'Troca de embreagem Corolla', 1),
(2, 'Revisão', 'Revisão geral Civic', 2),
(3, 'Manutenção', 'Troca óleo + filtros Toro', 3);

-- =========================
-- MÃO DE OBRA
-- =========================
INSERT INTO MaoDeObra (idMaoDeObra, Valor, Descricao, Servico_id)
VALUES
(1, 1200.00, 'Mão de obra troca embreagem', 1),
(2, 500.00, 'Mão de obra revisão geral', 2),
(3, 200.00, 'Mão de obra troca óleo', 3);

-- =========================
-- PRODUTOS (PEÇAS)
-- =========================
INSERT INTO Produto (idProduto, Nome, Valor,  OrdemServico_id)
VALUES
(1, 'Kit Embreagem', 300.00, 1),
(2, 'Filtro de Óleo', 50.00, 3),
(3, 'Filtro de Ar', 80.00, 3),
(4, 'Óleo Sintético 5W30', 120.00, 3);

-- =========================
-- ESTOQUE
-- =========================
INSERT INTO Estoque (idEstoque, Nome, Marca)
VALUES
(1, 'Depósito SP', 'Multimarcas'),
(2, 'Depósito RJ', 'Multimarcas');

-- =========================
-- RELAÇÃO PRODUTO ↔ ESTOQUE
-- =========================
INSERT INTO Produto_has_Estoque (Produto_id, Estoque_id, Quantidade)
VALUES
(1, 1, 5),   -- Kit Embreagem disponível em SP
(2, 1, 20),  -- Filtros de óleo em SP
(3, 2, 15),  -- Filtros de ar em RJ
(4, 2, 30);  -- Óleo sintético em RJ

-- =========================
-- REVISÕES
-- =========================
INSERT INTO Revisao (idRevisao, TipoRevisao, Descricao,  Servico_id)
VALUES
(1, 'Revisão geral', 'Troca óleo, filtros, checagem freios e suspensão', 2);

-- =========================
-- CONSERTOS
-- =========================
INSERT INTO Conserto (idConserto, TipoReparo, Descricao, Servico_id)
VALUES
(1, 'Troca de embreagem', 'Substituição completa do kit de embreagem Corolla', 1);
