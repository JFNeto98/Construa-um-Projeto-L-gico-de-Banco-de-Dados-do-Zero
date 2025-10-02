# 🛠️ Sistema de Oficina Mecânica

Este projeto apresenta a modelagem de um banco de dados para gestão de uma **oficina mecânica**, incluindo clientes, veículos, ordens de serviço, serviços prestados, mecânicos, estoque de peças e revisões/consertos.

---

## 📌 Objetivo
O sistema tem como objetivo organizar as informações de uma oficina, permitindo:
- Cadastro de clientes (PF e PJ);
- Registro de veículos vinculados aos clientes;
- Controle de **ordens de serviço (OS)** com status, valores e prazos;
- Associação de mecânicos às ordens;
- Registro de mão de obra, revisões e consertos;
- Controle de produtos/peças e estoque.

---

## 📊 Modelo Conceitual (EER)

Abaixo está o diagrama **Entidade-Relacionamento Estendido (EER)** que representa a estrutura do banco:

![Diagrama EER - Oficina Mecânica](./diagrama_oficina.png)

---

## 🏗️ Estrutura do Banco de Dados

As principais entidades e atributos são:

### 👥 Cliente
- `idCliente` (PK)
- `TipoCliente` (PF ou PJ)
- `CPF/CNPJ`
- `Endereco`
- `Contato`

### 🚗 Veículo
- `idVeiculo` (PK)
- `Marca`
- `Modelo`
- `Placa`
- `Cliente_idCliente` (FK)

### 📑 Ordem de Serviço
- `idOrdemServico` (PK)
- `Status`
- `DataEmissao`
- `DataConclusao`
- `Valor`
- `Descricao`
- `Cliente_idCliente` (FK)

### 🔧 Serviço
- `idServico` (PK)
- `TipoServico`
- `Descricao`
- `OrdemServico_id` (FK)

### 👨‍🔧 Mecânico
- `idMecanico` (PK)
- `Nome`
- `Endereco`
- `Contato`

### 💰 Mão de Obra
- `idMaoDeObra` (PK)
- `Valor`
- `Descricao`
- `Servico_id` (FK)

### 📦 Produto
- `idProduto` (PK)
- `Nome`
- `Valor`
- `OrdemServico_id` (FK)

### 🏬 Estoque
- `idEstoque` (PK)
- `Nome`
- `Marca`

### 🔗 Produto_has_Estoque
- `Produto_id` (FK)
- `Estoque_id` (FK)
- `Quantidade`

### 🛠️ Conserto
- `idConserto` (PK)
- `TipoReparo`
- `Descricao`
- `Servico_id` (FK)

### 🔍 Revisão
- `idRevisao` (PK)
- `TipoRevisao`
- `Descricao`
- `Servico_id` (FK)
