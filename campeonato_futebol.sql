CREATE TABLE equipe (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(100) NOT NULL,
    capacidade INTEGER NOT NULL,
    partidaid INTEGER NOT NULL,
    FOREIGN KEY (partidaid) REFERENCES partida(id)
    );

CREATE TABLE partida (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    data DATE NOT NULL,
    local VARCHAR(100) NOT NULL,
    equipe_participante VARCHAR(100) NOT NULL,
    cartoes INTEGER NOT NULL,
    gols INTEGER NOT NULL
    );

CREATE TABLE jogador (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(100) NOT NULL,
    bid INTEGER NOT NULL,
    endereco VARCHAR(200) NOT NULL,
    equipeid INTEGER NOT NULL,
    FOREIGN KEY (equipeid) REFERENCES equipe(id)
    );