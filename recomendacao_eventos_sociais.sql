CREATE TABLE mensagem (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    conteudo VARCHAR(255) NOT NULL,
    data DATE,
    destinatarioid INTEGER,
    remetenteid INTEGER,
    eventoid INTEGER,
    FOREIGN KEY (eventoid) REFERENCES evento(eventoid),
    FOREIGN KEY (remetenteid) REFERENCES cliente(id),
    FOREIGN KEY (destinatarioid) REFERENCES cliente(id)
    );

CREATE TABLE cliente (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    endereco VARCHAR(255) NOT NULL,
    informacao_demografica VARCHAR(100) NOT NULL,
    mensagemid INTEGER NOT NULL,
    eventoid INTEGER NOT NULL,
    categoria_favorita VARCHAR(100),
    FOREIGN KEY (mensagemid) REFERENCES mensagem(id),
    FOREIGN KEY (eventoid) REFERENCES evento(eventoid),
    FOREIGN KEY (categoria_favorita) REFERENCES categoria(nome)
    );


CREATE TABLE evento (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    eventoid INTEGER NOT NULL,
    data DATE NOT NULL,
    local VARCHAR(100) NOT NULL,
    lista_de_categorias VARCHAR(100) NOT NULL,
    clienteid INTEGER NOT NULL,
    FOREIGN KEY (clienteid) REFERENCES cliente(id)
    );

CREATE TABLE categoria (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(100) NOT NULL,
    eventoid INTEGER NOT NULL,
    FOREIGN KEY (eventoid) REFERENCES evento(eventoid)
    );
CREATE TABLE status (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    status INTEGER NOT NULL,
    clienteid INTEGER NOT NULL,
    eventoid INTEGER NOT NULL,
    FOREIGN KEY (eventoid) REFERENCES evento(eventoid),
    FOREIGN KEY (clienteid) REFERENCES cliente(id)
);
-- Na table status, o campo 'status' indica:
-- 0: Recusado
-- 1: Confirmado
------------------------------------------------------------
--- INSERTS:
INSERT INTO categoria (nome, eventoid) VALUES
--    nome,         eventoid
    ('jogos',       1),
    ('filmes',      2),
    ('ar-livre',    3),
    ('familia',     4),
    ('esportes',    5),
    ('series',      6);

INSERT INTO evento (eventoid, data, local, lista_de_categorias, clienteid) VALUES
--    data,         local,                lista_de_categorias,  clienteid
    (1, '2024-09-10', 'Clube de Jogos',      'jogos',              7),
    (1, '2024-12-01', 'Fliperama',           'jogos',              8),
    (2, '2025-02-14', 'Cinemark',            'filmes',             3),
    (2, '2025-04-22', 'Cineplex',            'filmes',             4),
    (3, '2024-08-20', 'Parque Central',      'ar-livre',           5),
    (3, '2024-10-05', 'Praia',               'ar-livre',           6),
    (4, '2025-01-20', 'Aqualokos',           'familia',            9),
    (4, '2024-11-12', 'Disney Land',         'familia',            10),
    (5, '2024-07-15', 'Arena do Grêmio',     'esportes',           1),
    (5, '2025-03-18', 'Ginasio Ipiranga',    'esportes',           2);

INSERT INTO cliente (endereco, informacao_demografica, mensagemid, eventoid, categoria_favorita) VALUES
--    endereco,    informacao_demografica,  mensagemid, eventoid, categoria_favorita
    ('Rua A, 123', '25 anos, solteiro',     1,          5,        'esportes'),
    ('Rua B, 256', '44 anos, casado',       2,          5,        'esportes'),
    ('Rua C, 789', '18 anos, solteiro',     3,          2,        'filmes'),
    ('Rua D, 101', '54 anos, casado',       4,          2,        'filmes'),
    ('Rua E, 112', '30 anos, solteiro',     5,          3,        'ar-livre'),
    ('Rua F, 131', '49 anos, casado',       6,          3,        'ar-livre'),
    ('Rua G, 415', '29 anos, solteiro',     7,          1,        'jogos'),
    ('Rua H, 161', '50 anos, casado',       8,          1,        'jogos'),
    ('Rua I, 718', '34 anos, solteiro',     9,          4,        'familia'),
    ('Rua J, 192', '35 anos, casado',       10,         4,       'familia');

INSERT INTO status (status, clienteid, eventoid) VALUES
-- status, clienteid, eventoid
    (1,     1,        1),
    (0,     2,        2),
    (1,     3,        3),
    (1,     4,        4),
    (0,     5,        5),
    (1,     6,        6),
    (0,     7,        7),
    (1,     8,        8),
    (1,     9,        9),
    (0,     10,       10);


INSERT INTO mensagem (conteudo, data, destinatarioid, remetenteid, eventoid) VALUES
--   conteudo,                                          data,         destinatarioid, remetenteid, eventoid
    ('Eae mano! Tu vai no jogo do Grêmio esse fds?',    '2024-07-15', 1,              2,           5),
    ('Eae! Vou sim, bora torcer juntos!',               '2024-07-15', 2,              1,           5),
    ('Cara, o filme novo ta muito bom, bora assistir!', '2025-02-14', 3,              4,           2),
    ('Com certeza! Vamos marcar!',                      '2025-02-14', 4,              3,           2),
    ('Vamos fazer um piquenique no parque no sabado?',  '2024-08-20', 5,              6,           3),
    ('Adorei a ideia! Tô dentro!',                      '2024-08-20', 6,              5,           3),
    ('Topa uma noite de jogos no clube sexta?',         '2024-09-10', 7,              8,           1),
    ('Claro! Vai ser divertido!',                       '2024-09-10', 8,              7,           1),
    ('Levar a familia pro Aqualokos no domingo?',       '2025-01-20', 9,              10,          4),
    ('Perfeito! A criançada vai amar!',                 '2025-01-20', 10,             9,           4);
-- SELECTS:

-- 1) Liste todos os eventos cadastrados, ordenados pela data (mais próximo primeiro) e suas respectivas categorias
SELECT e.id, e.data, e.local, c.nome AS categoria
FROM evento e
JOIN categoria c ON e.lista_de_categorias = c.nome
ORDER BY e.data ASC;

-- 2) Liste os eventos que ao menos uma pessoa marcou como “Eu vou”

SELECT e.id, e.data, e.local, c.nome AS categoria
FROM evento e
JOIN status s ON e.id = s.eventoid
JOIN categoria c ON e.lista_de_categorias = c.nome
WHERE s.status = 1

-- 3) Determine quais categorias de eventos têm o maior número de usuários interessados.
-- Esse insight permite que a empresa entenda as preferências gerais dos usuários para otimizar
-- a criação e a promoção de eventos

SELECT c.nome AS categoria, COUNT(cl.id) AS interessados
FROM categoria c
LEFT JOIN cliente cl ON c.nome = cl.categoria_favorita
GROUP BY c.nome
ORDER BY interessados DESC;

-- 4) Selecione as categorias que não possuem interesse dos clientes nem eventos

SELECT c.nome AS categorias_sem_interesse_ou_eventos
FROM categoria c
LEFT JOIN cliente cl ON c.nome = cl.categoria_favorita
LEFT JOIN evento e ON c.nome = e.lista_de_categorias
WHERE cl.id IS NULL AND e.id IS NULL;

-- 5) Liste as mensagens trocadas por clientes que vão em um evento, no formato: Nome do Evento, Autor da
-- Mensagem, Destinatário, Data, Conteúdo da Mensagem. Atente para o fato que uma troca de mensagens foi
-- inserida: ao menos duas linhas precisam ser mostradas, com a mensagem de cada autor.
SELECT e.local AS nome_do_evento,
       m.remetenteid AS autor_da_mensagem,
       m.destinatarioid AS destinatario,
       m.data AS data_da_mensagem,
       m.conteudo AS conteudo_da_mensagem
FROM mensagem m
JOIN evento e ON m.eventoid = e.eventoid
WHERE m.eventoid IN (
    SELECT s.eventoid
    FROM status s
    WHERE s.status = 1
);

-- 6) Analise o engajamento em eventos por faixa etária, identificando quais grupos demográficos (ex., jovens
-- adultos, adultos, idosos) são mais propensos a se inscrever e participar dos eventos

-- 7) Crie uma pergunta/insight não listado aqui. Faça a consulta para respondê-la