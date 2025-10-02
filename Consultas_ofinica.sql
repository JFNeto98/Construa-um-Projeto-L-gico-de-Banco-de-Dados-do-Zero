-- ===============================
-- 1. Recuperação simples
-- Lista todos os clientes cadastrados
-- ===============================
SELECT idCliente, TipoCliente, CPF_CNPJ, Contato
FROM Cliente;

-- ===============================
-- 2. Filtro com WHERE
-- Buscar veículos de uma marca específica (ex: Ford)
-- ===============================
SELECT idVeiculo, Marca, Modelo, Placa
FROM Veiculo
WHERE Marca = 'Fiat';

-- ===============================
-- 3. Expressão derivada (atributo calculado)
-- Calcular tempo de execução de cada ordem de serviço
-- ===============================
SELECT idOrdemServico,DataEmissao,DataConclusao,
       DATEDIFF(DataConclusao, DataEmissao) AS DiasExecucao,
       Valor
FROM OrdemServico;

-- ===============================
-- 4. Ordenação com ORDER BY
-- Listar ordens de serviço em aberto, ordenadas pelo valor decrescente
-- ===============================
SELECT idOrdemServico, Status, Valor
FROM OrdemServico
WHERE Status = 'Aberta'
ORDER BY Valor DESC;

-- ===============================
-- 5. Agrupamento com HAVING
-- Ver clientes que gastaram mais de R$ 5.000 em ordens de serviço
-- ===============================
SELECT Cliente_idCliente, SUM(Valor) AS TotalGasto
FROM OrdemServico
GROUP BY Cliente_idCliente
HAVING SUM(Valor) > 1400;



-- ===============================
-- 6. JOIN entre tabelas
-- Listar ordens de serviço com dados do cliente
-- ===============================
SELECT o.idOrdemServico, o.Status, o.Valor,
       c.TipoCliente, c.CPF_CNPJ, c.Contato
FROM OrdemServico o
JOIN Cliente c ON o.Cliente_idCliente = c.idCliente;


