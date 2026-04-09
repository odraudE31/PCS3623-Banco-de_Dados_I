-- Parte 2 - Modelagem do Banco de Dados
-- Sistema de Gestao de Cotistas de Fundos de Investimento
-- Dialeto: PostgreSQL

BEGIN;

DROP TABLE IF EXISTS participacao CASCADE;
DROP TABLE IF EXISTS cota_historico CASCADE;
DROP TABLE IF EXISTS fundo CASCADE;
DROP TABLE IF EXISTS cotista CASCADE;
DROP TABLE IF EXISTS administradora CASCADE;

CREATE TABLE administradora (
    id_administradora INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    cnpj CHAR(14) NOT NULL UNIQUE,
    pais VARCHAR(60) NOT NULL,
    data_fundacao DATE NOT NULL
);

CREATE TABLE cotista (
    id_cotista INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    email VARCHAR(160) NOT NULL UNIQUE,
    perfil_risco VARCHAR(20) NOT NULL,
    data_cadastro DATE NOT NULL,
    CONSTRAINT chk_perfil_risco CHECK (perfil_risco IN ('CONSERVADOR', 'MODERADO', 'ARROJADO'))
);

CREATE TABLE fundo (
    id_fundo INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(140) NOT NULL,
    cnpj CHAR(14) NOT NULL UNIQUE,
    classe VARCHAR(40) NOT NULL,
    taxa_adm NUMERIC(5,2) NOT NULL,
    patrimonio_liquido NUMERIC(16,2) NOT NULL,
    id_administradora INT NOT NULL,
    CONSTRAINT fk_fundo_administradora FOREIGN KEY (id_administradora)
        REFERENCES administradora(id_administradora)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT chk_taxa_adm CHECK (taxa_adm >= 0 AND taxa_adm <= 20),
    CONSTRAINT chk_patrimonio CHECK (patrimonio_liquido >= 0)
);

CREATE TABLE cota_historico (
    id_cota_historico INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_fundo INT NOT NULL,
    data_referencia DATE NOT NULL,
    valor_cota NUMERIC(12,4) NOT NULL,
    CONSTRAINT fk_cota_fundo FOREIGN KEY (id_fundo)
        REFERENCES fundo(id_fundo)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT uk_fundo_data UNIQUE (id_fundo, data_referencia),
    CONSTRAINT chk_valor_cota CHECK (valor_cota > 0)
);

CREATE TABLE participacao (
    id_participacao INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_cotista INT NOT NULL,
    id_fundo INT NOT NULL,
    data_entrada DATE NOT NULL,
    qtd_cotas NUMERIC(16,4) NOT NULL,
    valor_medio NUMERIC(12,4) NOT NULL,
    CONSTRAINT fk_participacao_cotista FOREIGN KEY (id_cotista)
        REFERENCES cotista(id_cotista)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_participacao_fundo FOREIGN KEY (id_fundo)
        REFERENCES fundo(id_fundo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT uk_cotista_fundo UNIQUE (id_cotista, id_fundo),
    CONSTRAINT chk_qtd_cotas CHECK (qtd_cotas > 0),
    CONSTRAINT chk_valor_medio CHECK (valor_medio > 0)
);

-- 10 registros em administradora
INSERT INTO administradora (nome, cnpj, pais, data_fundacao) VALUES
('Atlas Asset Management', '10000000000001', 'Brasil', '2005-03-10'),
('Brisa Capital', '10000000000002', 'Brasil', '2008-07-18'),
('Cedro Investimentos', '10000000000003', 'Brasil', '2010-11-25'),
('Delta Funds', '10000000000004', 'Brasil', '2012-01-09'),
('Estrela Gestão', '10000000000005', 'Brasil', '2014-05-14'),
('Faro Asset', '10000000000006', 'Brasil', '2015-09-02'),
('Gaia Wealth', '10000000000007', 'Brasil', '2016-06-21'),
('Horizon Gestão', '10000000000008', 'Brasil', '2017-12-01'),
('Icone Capital', '10000000000009', 'Brasil', '2019-04-17'),
('Jade Administradora', '10000000000010', 'Brasil', '2020-08-30');

-- 10 registros em cotista
INSERT INTO cotista (nome, cpf, email, perfil_risco, data_cadastro) VALUES
('Ana Martins', '10000000001', 'ana.martins@email.com', 'CONSERVADOR', '2022-01-11'),
('Bruno Lima', '10000000002', 'bruno.lima@email.com', 'MODERADO', '2022-02-15'),
('Carla Souza', '10000000003', 'carla.souza@email.com', 'ARROJADO', '2022-03-20'),
('Daniel Rocha', '10000000004', 'daniel.rocha@email.com', 'MODERADO', '2022-04-05'),
('Elaine Freitas', '10000000005', 'elaine.freitas@email.com', 'CONSERVADOR', '2022-05-13'),
('Felipe Nunes', '10000000006', 'felipe.nunes@email.com', 'ARROJADO', '2022-06-02'),
('Giovana Reis', '10000000007', 'giovana.reis@email.com', 'MODERADO', '2022-07-19'),
('Henrique Barros', '10000000008', 'henrique.barros@email.com', 'CONSERVADOR', '2022-08-23'),
('Isabela Costa', '10000000009', 'isabela.costa@email.com', 'ARROJADO', '2022-09-12'),
('Joao Almeida', '10000000010', 'joao.almeida@email.com', 'MODERADO', '2022-10-03');

-- 10 registros em fundo
INSERT INTO fundo (nome, cnpj, classe, taxa_adm, patrimonio_liquido, id_administradora) VALUES
('Atlas Renda Fixa Plus', '20000000000001', 'RENDA_FIXA', 1.20, 150000000.00, 1),
('Brisa Multimercado Strategy', '20000000000002', 'MULTIMERCADO', 1.80, 98000000.00, 2),
('Cedro Acoes Brasil', '20000000000003', 'ACOES', 2.00, 210000000.00, 3),
('Delta Previdencia Longo Prazo', '20000000000004', 'PREVIDENCIA', 1.50, 87000000.00, 4),
('Estrela Cambial Dolar', '20000000000005', 'CAMBIAL', 1.70, 63000000.00, 5),
('Faro Credito Privado', '20000000000006', 'CREDITO_PRIVADO', 1.90, 112000000.00, 6),
('Gaia ESG Sustentavel', '20000000000007', 'ACOES', 1.60, 76000000.00, 7),
('Horizon Macro Global', '20000000000008', 'MULTIMERCADO', 2.20, 134000000.00, 8),
('Icone Infraestrutura', '20000000000009', 'ACOES', 1.75, 92000000.00, 9),
('Jade Liquidez Diaria', '20000000000010', 'RENDA_FIXA', 0.90, 188000000.00, 10);

-- 10 registros em cota_historico
INSERT INTO cota_historico (id_fundo, data_referencia, valor_cota) VALUES
(1, '2026-01-31', 1.2450),
(2, '2026-01-31', 1.3870),
(3, '2026-01-31', 1.9120),
(4, '2026-01-31', 1.1045),
(5, '2026-01-31', 0.9840),
(6, '2026-01-31', 1.5560),
(7, '2026-01-31', 1.3010),
(8, '2026-01-31', 1.7420),
(9, '2026-01-31', 1.4680),
(10, '2026-01-31', 1.0900);

-- 10 registros em participacao
INSERT INTO participacao (id_cotista, id_fundo, data_entrada, qtd_cotas, valor_medio) VALUES
(1, 1, '2025-02-10', 1200.5000, 1.2100),
(2, 2, '2025-03-12', 870.0000, 1.3500),
(3, 3, '2025-04-08', 640.7500, 1.8600),
(4, 4, '2025-04-22', 1500.0000, 1.0900),
(5, 5, '2025-05-15', 920.3000, 0.9700),
(6, 6, '2025-06-03', 710.0000, 1.5200),
(7, 7, '2025-06-19', 830.1200, 1.2700),
(8, 8, '2025-07-07', 560.0000, 1.7000),
(9, 9, '2025-08-11', 980.9000, 1.4300),
(10, 10, '2025-09-01', 2100.0000, 1.0700);

COMMIT;
