-- ============================================================
-- Sistema de Supermercado - Modelo Físico do Banco de Dados
-- ============================================================

CREATE DATABASE db_supermercado;
USE db_supermercado;

-- ============================================================
-- Criação das tabelas
-- ============================================================

CREATE TABLE tbl_fornecedor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_fornecedor VARCHAR(45) NOT NULL,
    cnpj VARCHAR(18) NOT NULL UNIQUE
);

CREATE TABLE tbl_unidade_mercado (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_unidade VARCHAR(45) NOT NULL,
    cnpj_unidade VARCHAR(18) NOT NULL UNIQUE
);

CREATE TABLE tbl_cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    nome VARCHAR(45) NOT NULL,
    data_nascimento DATE,
    pontos_fidelidade INT DEFAULT 0
);

CREATE TABLE tbl_forma_pagamento (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(45) NOT NULL
);

CREATE TABLE tbl_produto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_produto VARCHAR(45) NOT NULL,
    preco FLOAT NOT NULL,
    categoria VARCHAR(45),
    qtd_estoque INT DEFAULT 0,
    codigo_barras BIGINT UNIQUE
);

CREATE TABLE tbl_estoque (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_item VARCHAR(45) NOT NULL,
    qtd_item INT DEFAULT 0,
    categoria_item VARCHAR(45),
    fornecedor_id INT NOT NULL,
    produto_id INT NOT NULL,
    CONSTRAINT fk_estoque_fornecedor FOREIGN KEY (fornecedor_id) REFERENCES tbl_fornecedor(id),
    CONSTRAINT fk_estoque_produto FOREIGN KEY (produto_id) REFERENCES tbl_produto(id)
);

CREATE TABLE tbl_colaboradores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome_colaborador VARCHAR(45) NOT NULL,
    cpf_colaborador VARCHAR(11) NOT NULL UNIQUE,
    cargo VARCHAR(45),
    departamento VARCHAR(45),
    salario FLOAT,
    data_admissao DATE,
    unidade_mercado_id INT NOT NULL,
    CONSTRAINT fk_colaborador_unidade FOREIGN KEY (unidade_mercado_id) REFERENCES tbl_unidade_mercado(id)
);

CREATE TABLE tbl_venda (
    id INT AUTO_INCREMENT PRIMARY KEY,
    datetime_venda DATETIME DEFAULT CURRENT_TIMESTAMP,
    valor_total DECIMAL(10,2) NOT NULL,
    cliente_id INT NOT NULL,
    forma_pagamento_id INT NOT NULL,
    unidade_mercado_id INT NOT NULL,
    colaboradores_id INT NOT NULL,
    CONSTRAINT fk_venda_cliente FOREIGN KEY (cliente_id) REFERENCES tbl_cliente(id),
    CONSTRAINT fk_venda_forma_pagamento FOREIGN KEY (forma_pagamento_id) REFERENCES tbl_forma_pagamento(id),
    CONSTRAINT fk_venda_unidade FOREIGN KEY (unidade_mercado_id) REFERENCES tbl_unidade_mercado(id),
    CONSTRAINT fk_venda_colaborador FOREIGN KEY (colaboradores_id) REFERENCES tbl_colaboradores(id)
);

CREATE TABLE tbl_venda_produto (
    id INT AUTO_INCREMENT PRIMARY KEY,
    valor_unitario FLOAT NOT NULL,
    quantidade INT NOT NULL DEFAULT 1,
    produto_id INT NOT NULL,
    venda_id INT NOT NULL,
    CONSTRAINT fk_vendaproduto_produto FOREIGN KEY (produto_id) REFERENCES tbl_produto(id),
    CONSTRAINT fk_vendaproduto_venda FOREIGN KEY (venda_id) REFERENCES tbl_venda(id)
);

CREATE TABLE tbl_telefone_cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero_telefone VARCHAR(15) NOT NULL,
    cliente_id INT NOT NULL,
    CONSTRAINT fk_telefone_cliente FOREIGN KEY (cliente_id) REFERENCES tbl_cliente(id)
);

CREATE TABLE tbl_email_cliente (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL,
    cliente_id INT NOT NULL,
    CONSTRAINT fk_email_cliente FOREIGN KEY (cliente_id) REFERENCES tbl_cliente(id)
);

CREATE TABLE tbl_endereco (
    id INT AUTO_INCREMENT PRIMARY KEY,
    rua VARCHAR(45),
    numero_rua INT,
    bairro VARCHAR(45),
    cep VARCHAR(10),
    cidade VARCHAR(45),
    estado VARCHAR(45),
    cliente_id INT NOT NULL,
    CONSTRAINT fk_endereco_cliente FOREIGN KEY (cliente_id) REFERENCES tbl_cliente(id)
);

CREATE TABLE tbl_endereco_unidade (
    id INT AUTO_INCREMENT PRIMARY KEY,
    rua_unidade VARCHAR(45),
    numero_rua_unidade INT,
    bairro_unidade VARCHAR(45),
    cep_unidade VARCHAR(10),
    cidade_unidade VARCHAR(45),
    unidade_mercado_id INT NOT NULL,
    CONSTRAINT fk_endereco_unidade FOREIGN KEY (unidade_mercado_id) REFERENCES tbl_unidade_mercado(id)
);

CREATE TABLE tbl_telefone_fornecedor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    telefone_fornecedor VARCHAR(45) NOT NULL,
    fornecedor_id INT NOT NULL,
    CONSTRAINT fk_telefone_fornecedor FOREIGN KEY (fornecedor_id) REFERENCES tbl_fornecedor(id)
);

-- ============================================================
-- Inserção de dados de exemplo
-- ============================================================

INSERT INTO tbl_forma_pagamento (tipo) VALUES
('dinheiro'),
('debito'),
('credito'),
('pix');

INSERT INTO tbl_fornecedor (nome_fornecedor, cnpj) VALUES
('Distribuidora Alimentos SP', '11.222.333/0001-44'),
('Bebidas do Brasil LTDA', '22.333.444/0001-55'),
('Laticínios Sudeste', '33.444.555/0001-66');

INSERT INTO tbl_unidade_mercado (nome_unidade, cnpj_unidade) VALUES
('Unidade Centro', '44.555.666/0001-77'),
('Unidade Vila Mariana', '55.666.777/0001-88');

INSERT INTO tbl_cliente (cpf, nome, data_nascimento, pontos_fidelidade) VALUES
('12345678901', 'Lucas Oliveira', '2006-03-15', 150),
('98765432100', 'Ana Paula Silva', '1990-07-22', 320),
('11122233344', 'Carlos Souza', '1985-11-10', 80);

INSERT INTO tbl_produto (nome_produto, preco, categoria, qtd_estoque, codigo_barras) VALUES
('Arroz 5kg', 25.90, 'Grãos', 100, 7891234560001),
('Feijão 1kg', 8.50, 'Grãos', 80, 7891234560002),
('Leite Integral 1L', 4.99, 'Laticínios', 200, 7891234560003),
('Refrigerante 2L', 7.90, 'Bebidas', 150, 7891234560004),
('Frango Inteiro kg', 12.90, 'Carnes', 60, 7891234560005);

INSERT INTO tbl_estoque (nome_item, qtd_item, categoria_item, fornecedor_id, produto_id) VALUES
('Arroz 5kg', 100, 'Grãos', 1, 1),
('Feijão 1kg', 80, 'Grãos', 1, 2),
('Leite Integral 1L', 200, 'Laticínios', 3, 3),
('Refrigerante 2L', 150, 'Bebidas', 2, 4),
('Frango Inteiro kg', 60, 'Carnes', 1, 5);

INSERT INTO tbl_colaboradores (nome_colaborador, cpf_colaborador, cargo, departamento, salario, data_admissao, unidade_mercado_id) VALUES
('Fernanda Lima', '55566677788', 'Caixa', 'Atendimento', 2200.00, '2022-03-01', 1),
('Roberto Mendes', '99988877766', 'Repositor', 'Estoque', 1800.00, '2021-06-15', 1),
('Juliana Costa', '44433322211', 'Caixa', 'Atendimento', 2200.00, '2023-01-10', 2);

INSERT INTO tbl_endereco (rua, numero_rua, bairro, cep, cidade, estado, cliente_id) VALUES
('Rua das Flores', 123, 'Centro', '01310-100', 'São Paulo', 'SP', 1),
('Av. Paulista', 456, 'Bela Vista', '01311-200', 'São Paulo', 'SP', 2),
('Rua Augusta', 789, 'Consolação', '01305-100', 'São Paulo', 'SP', 3);

INSERT INTO tbl_endereco_unidade (rua_unidade, numero_rua_unidade, bairro_unidade, cep_unidade, cidade_unidade, unidade_mercado_id) VALUES
('Rua Direita', 100, 'Centro', '01002-000', 'São Paulo', 1),
('Rua Domingos de Moraes', 200, 'Vila Mariana', '04010-000', 'São Paulo', 2);

INSERT INTO tbl_telefone_cliente (numero_telefone, cliente_id) VALUES
('11987654321', 1),
('11976543210', 2),
('11965432109', 3);

INSERT INTO tbl_telefone_fornecedor (telefone_fornecedor, fornecedor_id) VALUES
('1133334444', 1),
('1144445555', 2),
('1155556666', 3);

INSERT INTO tbl_email_cliente (email, cliente_id) VALUES
('lucas@email.com', 1),
('anapaula@email.com', 2),
('carlos@email.com', 3);

INSERT INTO tbl_venda (datetime_venda, valor_total, cliente_id, forma_pagamento_id, unidade_mercado_id, colaboradores_id) VALUES
('2024-04-21 09:30:00', 43.39, 1, 3, 1, 1),
('2024-04-21 11:15:00', 25.90, 2, 4, 1, 1),
('2024-04-22 14:00:00', 21.49, 3, 1, 2, 3);

INSERT INTO tbl_venda_produto (valor_unitario, quantidade, produto_id, venda_id) VALUES
(25.90, 1, 1, 1), -- arroz na venda 1
(8.50, 1, 2, 1),  -- feijão na venda 1
(4.99, 2, 3, 1),  -- 2 leites na venda 1
(25.90, 1, 1, 2), -- arroz na venda 2
(7.90, 1, 4, 3),  -- refrigerante na venda 3
(12.90, 1, 5, 3); -- frango na venda 3

-- ============================================================
-- Consultas de exemplo
-- ============================================================

-- Vendas com dados do cliente e forma de pagamento
SELECT
    tbl_cliente.nome,
    tbl_cliente.cpf,
    tbl_venda.datetime_venda,
    tbl_venda.valor_total,
    tbl_forma_pagamento.tipo
FROM tbl_venda
INNER JOIN tbl_cliente ON tbl_venda.cliente_id = tbl_cliente.id
INNER JOIN tbl_forma_pagamento ON tbl_venda.forma_pagamento_id = tbl_forma_pagamento.id;

-- Itens vendidos por venda, com cliente e produto
SELECT
    tbl_cliente.nome,
    tbl_venda.datetime_venda,
    tbl_produto.nome_produto,
    tbl_venda_produto.quantidade,
    tbl_venda_produto.valor_unitario
FROM tbl_venda
INNER JOIN tbl_cliente ON tbl_venda.cliente_id = tbl_cliente.id
INNER JOIN tbl_venda_produto ON tbl_venda.id = tbl_venda_produto.venda_id
INNER JOIN tbl_produto ON tbl_venda_produto.produto_id = tbl_produto.id;
