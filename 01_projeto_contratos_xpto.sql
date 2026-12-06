-- Curso: Ciencia da Computacao
-- Aluno: Leandro Macedo Guedes
-- Data: 03/12/2026

-- ============================================================================
-- 1 e 2) CRIAÇÃO DO BANCO DE DADOS E ESTRUTURA FÍSICA (DDL)
-- ============================================================================

IF DB_ID('CONTRATOS_XPTO') IS NULL
    CREATE DATABASE CONTRATOS_XPTO;
GO

USE CONTRATOS_XPTO;
GO

CREATE TABLE DEPARTAMENTO_EMPRESA (
    id_departamento INT IDENTITY(1,1) PRIMARY KEY,
    nome_departamento VARCHAR(100) NOT NULL UNIQUE,
    centro_custo VARCHAR(30) NOT NULL
);

CREATE TABLE TIPO_CONTRATO (
    id_tipo_contrato INT IDENTITY(1,1) PRIMARY KEY,
    descricao_tipo VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE FORNECEDOR (
    id_fornecedor INT IDENTITY(1,1) PRIMARY KEY,
    razao_social VARCHAR(150) NOT NULL,
    cnpj VARCHAR(18) NOT NULL UNIQUE,
    ramo_atividade VARCHAR(100) NOT NULL,
    cidade VARCHAR(80),
    pais VARCHAR(60)
);

CREATE TABLE CONTRATO (
    id_contrato INT IDENTITY(1,1) PRIMARY KEY,
    numero_contrato VARCHAR(40) NOT NULL UNIQUE,
    id_tipo_contrato INT NOT NULL,
    forma_pagamento VARCHAR(80) NOT NULL,
    data_inicio DATE NOT NULL,
    data_fim DATE NULL,
    CONSTRAINT FK_CONTRATO_TIPO FOREIGN KEY (id_tipo_contrato)
        REFERENCES TIPO_CONTRATO(id_tipo_contrato)
);

CREATE TABLE CONTRATO_FORNECEDOR (
    id_contrato INT NOT NULL,
    id_fornecedor INT NOT NULL,
    data_vinculo DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    CONSTRAINT PK_CONTRATO_FORNECEDOR PRIMARY KEY (id_contrato, id_fornecedor),
    CONSTRAINT FK_CF_CONTRATO FOREIGN KEY (id_contrato)
        REFERENCES CONTRATO(id_contrato),
    CONSTRAINT FK_CF_FORNECEDOR FOREIGN KEY (id_fornecedor)
        REFERENCES FORNECEDOR(id_fornecedor)
);

CREATE TABLE ITEM_PRODUTO_SERVICO (
    id_item INT IDENTITY(1,1) PRIMARY KEY,
    id_fornecedor INT NOT NULL,
    codigo_item VARCHAR(30) NOT NULL UNIQUE,
    descricao VARCHAR(150) NOT NULL,
    tipo_item VARCHAR(10) NOT NULL CHECK (tipo_item IN ('PRODUTO', 'SERVICO')),
    unidade_medida VARCHAR(20) NOT NULL,
    valor_unitario DECIMAL(12,2) NOT NULL CHECK (valor_unitario >= 0),
    CONSTRAINT FK_ITEM_FORNECEDOR FOREIGN KEY (id_fornecedor)
        REFERENCES FORNECEDOR(id_fornecedor)
);

CREATE TABLE ITEM_CONTRATO (
    id_item_contrato INT IDENTITY(1,1) PRIMARY KEY,
    id_contrato INT NOT NULL,
    id_item INT NOT NULL,
    quantidade DECIMAL(12,2) NOT NULL CHECK (quantidade > 0),
    valor_total DECIMAL(14,2) NOT NULL CHECK (valor_total >= 0),
    CONSTRAINT FK_IC_CONTRATO FOREIGN KEY (id_contrato)
        REFERENCES CONTRATO(id_contrato),
    CONSTRAINT FK_IC_ITEM FOREIGN KEY (id_item)
        REFERENCES ITEM_PRODUTO_SERVICO(id_item)
);

CREATE TABLE CONSUMO_MATERIAL (
    id_consumo INT IDENTITY(1,1) PRIMARY KEY,
    id_departamento INT NOT NULL,
    id_item INT NOT NULL,
    id_contrato INT NOT NULL,
    quantidade_consumida DECIMAL(12,2) NOT NULL CHECK (quantidade_consumida > 0),
    data_consumo DATE NOT NULL DEFAULT CAST(GETDATE() AS DATE),
    CONSTRAINT FK_CM_DEPTO FOREIGN KEY (id_departamento)
        REFERENCES DEPARTAMENTO_EMPRESA(id_departamento),
    CONSTRAINT FK_CM_ITEM FOREIGN KEY (id_item)
        REFERENCES ITEM_PRODUTO_SERVICO(id_item),
    CONSTRAINT FK_CM_CONTRATO FOREIGN KEY (id_contrato)
        REFERENCES CONTRATO(id_contrato)
);

CREATE TABLE BOLETO_COBRANCA (
    id_boleto INT IDENTITY(1,1) PRIMARY KEY,
    id_contrato INT NOT NULL,
    id_fornecedor INT NOT NULL,
    numero_boleto VARCHAR(50) NOT NULL UNIQUE,
    valor_boleto DECIMAL(14,2) NOT NULL CHECK (valor_boleto > 0),
    data_vencimento DATE NOT NULL,
    status_boleto VARCHAR(30) NOT NULL DEFAULT 'registrado',
    autorizacao_bancaria_enviada BIT NOT NULL DEFAULT 0,
    CONSTRAINT FK_BOL_CONTRATO FOREIGN KEY (id_contrato)
        REFERENCES CONTRATO(id_contrato),
    CONSTRAINT FK_BOL_FORNECEDOR FOREIGN KEY (id_fornecedor)
        REFERENCES FORNECEDOR(id_fornecedor)
);
GO

-- ============================================================================
-- 3) INSERÇÃO DE DADOS (PELO MENOS 2 LINHAS POR TABELA)
-- ============================================================================

INSERT INTO DEPARTAMENTO_EMPRESA (nome_departamento, centro_custo) VALUES
('Patrimônio', 'CC-100'),
('Tecnologia da Informação', 'CC-200');

INSERT INTO TIPO_CONTRATO (descricao_tipo) VALUES
('Fornecimento de Material/Serviço'),
('Consultoria');

INSERT INTO FORNECEDOR (razao_social, cnpj, ramo_atividade, cidade, pais) VALUES
('Papel & Cia Suprimentos Ltda', '11.222.333/0001-44', 'Suprimentos de Informática', 'São Paulo', 'Brasil'),
('Tintas & Toners Express SA', '22.333.444/0001-55', 'Suprimentos de Impressão', 'Curitiba', 'Brasil'),
('InfraCloud Serviços Técnicos Ltda', '33.444.555/0001-66', 'Serviços de TI', 'Campinas', 'Brasil');

INSERT INTO CONTRATO (numero_contrato, id_tipo_contrato, forma_pagamento, data_inicio, data_fim) VALUES
('CT-2026-001', 1, 'Boleto Bancário 30 dias', '2026-01-10', '2026-12-31'),
('CT-2026-002', 2, 'Boleto Bancário 15 dias', '2026-02-01', '2026-11-30');

INSERT INTO CONTRATO_FORNECEDOR (id_contrato, id_fornecedor, data_vinculo) VALUES
(1, 1, '2026-01-10'),
(1, 2, '2026-01-10'),
(2, 3, '2026-02-01');

INSERT INTO ITEM_PRODUTO_SERVICO (id_fornecedor, codigo_item, descricao, tipo_item, unidade_medida, valor_unitario) VALUES
(1, 'MAT-001', 'Resma Papel A4 500 Folhas', 'PRODUTO', 'CX', 28.50),
(2, 'MAT-002', 'Cartucho Impressora Jato de Tinta Preto', 'PRODUTO', 'UN', 75.00),
(3, 'SRV-001', 'Suporte Técnico Especializado', 'SERVICO', 'HR', 180.00),
(3, 'SRV-002', 'Auditoria de Infraestrutura', 'SERVICO', 'HR', 240.00);

INSERT INTO ITEM_CONTRATO (id_contrato, id_item, quantidade, valor_total) VALUES
(1, 1, 100.00, 2850.00),
(1, 2, 40.00, 3000.00),
(2, 3, 50.00, 9000.00);

INSERT INTO CONSUMO_MATERIAL (id_departamento, id_item, id_contrato, quantidade_consumida, data_consumo) VALUES
(1, 1, 1, 20.00, '2026-03-15'),
(2, 2, 1, 10.00, '2026-04-10'),
(2, 1, 1, 15.00, '2026-05-05');

INSERT INTO BOLETO_COBRANCA (id_contrato, id_fornecedor, numero_boleto, valor_boleto, data_vencimento, status_boleto, autorizacao_bancaria_enviada) VALUES
(1, 1, 'BOL-9001', 2850.00, '2026-12-06', 'registrado', 0),
(2, 3, 'BOL-9002', 9000.00, '2026-12-20', 'registrado', 0);
GO

-- ============================================================================
-- 4) TRIGGER: VALIDA VÍNCULO ENTRE CONTRATO_FORNECEDOR E ITEM_CONTRATO
-- ============================================================================

CREATE OR ALTER TRIGGER TRG_VALIDA_FORNECEDOR_ITEM_CONTRATO
ON ITEM_CONTRATO
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        INNER JOIN ITEM_PRODUTO_SERVICO ips
            ON ips.id_item = i.id_item
        LEFT JOIN CONTRATO_FORNECEDOR cf
            ON cf.id_contrato = i.id_contrato
           AND cf.id_fornecedor = ips.id_fornecedor
        WHERE cf.id_fornecedor IS NULL
    )
    BEGIN
        RAISERROR (
            'O fornecedor do item não está vinculado ao contrato em CONTRATO_FORNECEDOR.',
            16,
            1
        );
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO

-- ============================================================================
-- 5) STORED PROCEDURE: ATUALIZA BOLETOS NA DATA DE VENCIMENTO
-- ============================================================================

CREATE OR ALTER PROCEDURE SP_ATUALIZAR_BOLETOS_VENCIDOS
    @DataReferencia DATE = NULL
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @DataBase DATE = ISNULL(@DataReferencia, CAST(GETDATE() AS DATE));

    UPDATE BOLETO_COBRANCA
    SET status_boleto = 'verificar pagamento',
        autorizacao_bancaria_enviada = 1
    WHERE data_vencimento <= @DataBase
      AND status_boleto <> 'verificar pagamento';
END;
GO

-- ============================================================================
-- 6) VIEWS GERENCIAIS (A, B e C)
-- ============================================================================

-- a) Itens produtos por fornecedor
CREATE OR ALTER VIEW VW_PRODUTOS_POR_FORNECEDOR
AS
SELECT
    f.id_fornecedor,
    f.razao_social AS fornecedor,
    f.cnpj,
    i.id_item,
    i.codigo_item,
    i.descricao AS produto,
    i.unidade_medida,
    i.valor_unitario
FROM FORNECEDOR f
INNER JOIN ITEM_PRODUTO_SERVICO i
    ON i.id_fornecedor = f.id_fornecedor
WHERE i.tipo_item = 'PRODUTO';
GO

-- b) Itens de serviço por fornecedor
CREATE OR ALTER VIEW VW_SERVICOS_POR_FORNECEDOR
AS
SELECT
    f.id_fornecedor,
    f.razao_social AS fornecedor,
    f.cnpj,
    i.id_item,
    i.codigo_item,
    i.descricao AS servico,
    i.unidade_medida,
    i.valor_unitario
FROM FORNECEDOR f
INNER JOIN ITEM_PRODUTO_SERVICO i
    ON i.id_fornecedor = f.id_fornecedor
WHERE i.tipo_item = 'SERVICO';
GO

-- c) Consumo de materiais por DEPARTAMENTO_EMPRESA
CREATE OR ALTER VIEW VW_CONSUMO_MATERIAIS_POR_DEPARTAMENTO
AS
SELECT
    d.id_departamento,
    d.nome_departamento,
    d.centro_custo,
    i.id_item,
    i.codigo_item,
    i.descricao AS material,
    SUM(cm.quantidade_consumida) AS total_consumido,
    i.unidade_medida,
    SUM(cm.quantidade_consumida * i.valor_unitario) AS custo_estimado
FROM CONSUMO_MATERIAL cm
INNER JOIN DEPARTAMENTO_EMPRESA d
    ON d.id_departamento = cm.id_departamento
INNER JOIN ITEM_PRODUTO_SERVICO i
    ON i.id_item = cm.id_item
WHERE i.tipo_item = 'PRODUTO'
GROUP BY
    d.id_departamento,
    d.nome_departamento,
    d.centro_custo,
    i.id_item,
    i.codigo_item,
    i.descricao,
    i.unidade_medida;
GO