CREATE TABLE cliente (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    CPF INTEGER NOT NULL,
    produtoid INTEGER NOT NULL,
    nome VARCHAR(100) NOT NULL,
    telefone INTEGER NOT NULL,
    endereco VARCHAR(100),
    FOREIGN KEY (produtoid) REFERENCES produtos(id)
    );

CREATE TABLE fornecedor (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    CNPJ INTEGER NOT NULL,
    produtoid INTEGER NOT NULL,
    nome VARCHAR(100) NOT NULL,
    telefone INTEGER NOT NULL,
    endereco VARCHAR(100),
    FOREIGN KEY (produtoid) REFERENCES produtos(id)
    );

CREATE TABLE produtos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    clienteid INTEGER NOT NULL,
    fornecedorid INTEGER NOT NULL,
    cadernoid INTEGER NOT NULL,
    nome VARCHAR(100) NOT NULL,
    valor FLOAT NOT NULL,
    prateleira INTEGER NOT NULL,
    qtd_estoque INTEGER NOT NULL,
    FOREIGN KEY (clienteid) REFERENCES cliente(id),
    FOREIGN KEY (fornecedorid) REFERENCES fornecedor(id),
    FOREIGN KEY (cadernoid) REFERENCES caderno(id)
    );

CREATE TABLE caderno (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    produtoid INTEGER NOT NULL,
    qtd_adiquirida INTEGER NOT NULL,
    nome_cliente VARCHAR(100) NOT NULL,
    valor_total_da_venda FLOAT NOT NULL,
    data_da_venda DATE NOT NULL,
    FOREIGN KEY (produtoid) REFERENCES produtos(id)
    );
