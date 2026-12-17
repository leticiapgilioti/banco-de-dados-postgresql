DER POSTGRE

-----------------------------------------------------------------------------------------
CLINICA VETERINARIA 

CREATE TABLE responsavel (
    id_responsavel  SERIAL PRIMARY KEY,
    nome            VARCHAR(100) NOT NULL,
    cpf             CHAR(11)     NOT NULL UNIQUE,
    telefone        VARCHAR(20)  NOT NULL,
    email           VARCHAR(100) UNIQUE,
    endereco        VARCHAR(200) NOT NULL
);

CREATE TABLE animal (
    id_animal        SERIAL PRIMARY KEY,
    nome             VARCHAR(60)  NOT NULL,
    data_nascimento  DATE         NOT NULL,
    sexo             CHAR(1)      NOT NULL CHECK (sexo IN ('M','F')),
    especie          VARCHAR(40)  NOT NULL,
    raca             VARCHAR(60),
    peso             NUMERIC(6,2) NOT NULL CHECK (peso > 0),
    cor              VARCHAR(40),
    id_responsavel   INT          NOT NULL,
    FOREIGN KEY (id_responsavel) REFERENCES responsavel (id_responsavel)
        ON DELETE RESTRICT
);

CREATE TABLE veterinario (
    id_veterinario  SERIAL PRIMARY KEY,
    nome            VARCHAR(100) NOT NULL,
    cpf             CHAR(11)     NOT NULL UNIQUE,
    crmv            VARCHAR(20)  NOT NULL UNIQUE,
    telefone        VARCHAR(20)  NOT NULL,
    especialidade   VARCHAR(60)
);

CREATE TABLE atendimento (
    id_atendimento  SERIAL PRIMARY KEY,
    data            DATE          NOT NULL,
    horario         TIME          NOT NULL,
    motivo          VARCHAR(200)  NOT NULL,
    diagnostico     VARCHAR(300),
    observacoes     TEXT,
    valor           NUMERIC(10,2) NOT NULL CHECK (valor >= 0),
    id_animal       INT NOT NULL,
    id_veterinario  INT NOT NULL,
    FOREIGN KEY (id_animal)      REFERENCES animal (id_animal)           ON DELETE RESTRICT,
    FOREIGN KEY (id_veterinario) REFERENCES veterinario (id_veterinario) ON DELETE RESTRICT,
    UNIQUE (id_veterinario, data, horario)  
);

CREATE TABLE medicamento (
    id_medicamento  SERIAL PRIMARY KEY,
    nome            VARCHAR(100) NOT NULL,
    fabricante      VARCHAR(100) NOT NULL
);


CREATE TABLE prescricao (
    id_atendimento   INT NOT NULL,
    id_medicamento   INT NOT NULL,
    dosagem          VARCHAR(50) NOT NULL,
    quantidade       INT         NOT NULL CHECK (quantidade > 0),
    frequencia       VARCHAR(50) NOT NULL,
    dias_tratamento  INT         NOT NULL CHECK (dias_tratamento > 0),
    PRIMARY KEY (id_atendimento, id_medicamento),
    FOREIGN KEY (id_atendimento) REFERENCES atendimento (id_atendimento) ON DELETE CASCADE,
    FOREIGN KEY (id_medicamento) REFERENCES medicamento (id_medicamento) ON DELETE RESTRICT
);


INSERT INTO responsavel (nome, cpf, telefone, email, endereco) VALUES
('Ana Souza',      '11111111111', '(17) 99111-1111', 'ana@email.com',    'Rua das Flores, 100 - Centro'),
('Bruno Lima',     '22222222222', '(17) 99222-2222', 'bruno@email.com',  'Av. Brasil, 250 - Jardim Paulista'),
('Carla Mendes',   '33333333333', '(17) 99333-3333', 'carla@email.com',  'Rua XV de Novembro, 45'),
('Diego Alves',    '44444444444', '(17) 99444-4444', 'diego@email.com',  'Rua Goiás, 780 - Vila Nova'),
('Elisa Ferreira', '55555555555', '(17) 99555-5555', 'elisa@email.com',  'Av. São Paulo, 1500');


INSERT INTO animal (nome, data_nascimento, sexo, especie, raca, peso, cor, id_responsavel) VALUES
('Thor',   '2019-03-10', 'M', 'Cachorro', 'Labrador',        32.50, 'Caramelo', 1),
('Mia',    '2021-07-22', 'F', 'Gato',     'Siamês',           4.20, 'Creme',    1),
('Bella',  '2018-11-05', 'F', 'Cachorro', 'Poodle',           7.80, 'Branca',   2),
('Rex',    '2020-01-15', 'M', 'Cachorro', 'Pastor Alemão',   35.00, 'Preto',    2),
('Luna',   '2022-05-30', 'F', 'Gato',     'SRD',              3.90, 'Cinza',    3),
('Pipoca', '2023-02-14', 'F', 'Coelho',   'Mini Lop',         1.80, 'Branca',   4),
('Nino',   '2017-09-09', 'M', 'Cachorro', 'Beagle',          14.30, 'Tricolor', 5);

INSERT INTO veterinario (nome, cpf, crmv, telefone, especialidade) VALUES
('Dr. Paulo Ribeiro',    '90000000001', 'CRMV-SP 10001', '(17) 98100-0001', 'Clínica Geral'),
('Dra. Marina Castro',   '90000000002', 'CRMV-SP 10002', '(17) 98100-0002', 'Dermatologia'),
('Dr. Henrique Duarte',  '90000000003', 'CRMV-SP 10003', '(17) 98100-0003', 'Ortopedia'),
('Dra. Juliana Prado',   '90000000004', 'CRMV-SP 10004', '(17) 98100-0004', 'Animais Exóticos'),
('Dr. Rafael Nunes',     '90000000005', 'CRMV-SP 10005', '(17) 98100-0005', 'Cardiologia');

INSERT INTO medicamento (nome, fabricante) VALUES
('Amoxicilina 250mg', 'VetPharma'),
('Prednisolona 5mg',  'Zoetis'),
('Meloxicam 1mg',     'Ourofino'),
('Ivermectina',       'Ceva'),
('Omeprazol 10mg',    'Biovet');

-
INSERT INTO atendimento (data, horario, motivo, diagnostico, observacoes, valor, id_animal, id_veterinario) VALUES
('2025-03-03', '09:00', 'Vacinação anual',        'Saudável',               'Vacina V10 aplicada',          120.00, 1, 1),
('2025-04-10', '10:30', 'Mancando da pata',       'Entorse leve',           'Repouso por 7 dias',           180.00, 1, 3),
('2025-05-20', '14:00', 'Coceira intensa',        'Dermatite alérgica',     'Evitar ração atual',           150.00, 1, 2),
('2025-03-05', '11:00', 'Vômito frequente',       'Gastrite',               'Dieta leve',                   140.00, 2, 1),
('2025-06-12', '15:30', 'Check-up',               'Saudável',               NULL,                            90.00, 2, 1),
('2025-04-02', '08:30', 'Queda de pelos',         'Sarna',                  'Banho medicamentoso',          160.00, 3, 2),
('2025-05-15', '09:30', 'Retorno dermatologia',   'Em melhora',             NULL,                            80.00, 3, 2),
('2025-04-18', '16:00', 'Tosse e cansaço',        'Cardiopatia inicial',    'Exames complementares',        250.00, 4, 5),
('2025-07-01', '10:00', 'Acompanhamento cardíaco','Estável',                'Manter medicação',             200.00, 4, 5),
('2025-05-05', '13:00', 'Falta de apetite',       'Infecção leve',          NULL,                           130.00, 5, 1),
('2025-06-20', '09:00', 'Corte de dentes',        'Má oclusão dentária',    'Procedimento realizado',       170.00, 6, 4),
('2025-07-08', '11:30', 'Dor ao andar',           'Artrose',                'Suplementação indicada',       220.00, 7, 3);


INSERT INTO prescricao (id_atendimento, id_medicamento, dosagem, quantidade, frequencia, dias_tratamento) VALUES
(2, 3, '1 comprimido',   7,  '1x ao dia',   7),
(3, 2, '1/2 comprimido', 20, '2x ao dia',   10),
(3, 4, '1 ml',           1,  'dose única',  1),
(4, 5, '1 comprimido',   10, '1x ao dia',   10),
(6, 4, '2 ml',           2,  'a cada 7 dias', 14),
(8, 1, '1 comprimido',   14, '2x ao dia',   7),
(10,1, '1 comprimido',   14, '2x ao dia',   7),
(12,3, '1 comprimido',   15, '1x ao dia',   15);


UPDATE responsavel SET telefone = '(17) 98888-0000', endereco = 'Rua Nova, 12 - Centro' WHERE id_responsavel = 3;
UPDATE animal      SET peso = 34.10 WHERE id_animal = 1;                     -- Thor engordou
UPDATE atendimento SET valor = valor * 1.10 WHERE data >= '2025-07-01';      -- reajuste de 10%
UPDATE veterinario SET especialidade = 'Clínica Geral e Cirurgia' WHERE id_veterinario = 1;


DELETE FROM prescricao WHERE id_atendimento = 6 AND id_medicamento = 4;      
DELETE FROM atendimento WHERE id_atendimento = 10;                           
DELETE FROM atendimento WHERE id_animal = 6;                                 
DELETE FROM animal WHERE id_animal = 6;                                     
DELETE FROM medicamento WHERE id_medicamento NOT IN
       (SELECT id_medicamento FROM prescricao);                             


SELECT * FROM responsavel  
SELECT * FROM animal       
SELECT * FROM veterinario 
SELECT * FROM atendimento 
SELECT * FROM medicamento
SELECT * FROM prescricao  



------------------------------------------------------------------------
BIBLIOTECA

create table usuario (
    id_usuario       SERIAL PRIMARY KEY,
    nome             VARCHAR(100) NOT NULL,
    cpf              CHAR(11)     NOT NULL UNIQUE,
    data_nascimento  DATE         NOT NULL,
    telefone         VARCHAR(20),
    email            VARCHAR(100) UNIQUE,
    endereco         VARCHAR(200)
);

create table editora (
    id_editora  SERIAL PRIMARY KEY,
    nome        VARCHAR(100) NOT NULL,
    cnpj        CHAR(14)     NOT NULL UNIQUE,
    telefone    VARCHAR(20),
    cidade      VARCHAR(80)
);

create table autor (
    id_autor         SERIAL PRIMARY KEY,
    nome             VARCHAR(100) NOT NULL,
    nacionalidade    VARCHAR(50),
    data_nascimento  DATE
);

create table obra (
    id_obra             SERIAL PRIMARY KEY,
    titulo              VARCHAR(150) NOT NULL,
    isbn                VARCHAR(17)  NOT NULL UNIQUE,
    ano_publicacao      INT CHECK (ano_publicacao BETWEEN 1400 AND 2100),
    edicao              INT CHECK (edicao > 0),
    numero_paginas      INT CHECK (numero_paginas > 0),
    idioma              VARCHAR(30) NOT NULL,
    id_editora          INT NOT NULL,
    FOREIGN KEY (id_editora) REFERENCES editora (id_editora) ON DELETE RESTRICT
);

-- tabela associativa (n:n obra x autor)
create table obra_autor (
    id_obra   INT NOT NULL,
    id_autor  INT NOT NULL,
    PRIMARY KEY (id_obra, id_autor),
    FOREIGN KEY (id_obra)  REFERENCES obra (id_obra)   ON DELETE CASCADE,
    FOREIGN KEY (id_autor) REFERENCES autor (id_autor) ON DELETE RESTRICT
);

create table exemplar (
    id_exemplar         SERIAL PRIMARY KEY,
    codigo              VARCHAR(20) NOT NULL UNIQUE,
    data_aquisicao      DATE        NOT NULL,
    estado_conservacao  VARCHAR(10) NOT NULL CHECK (estado_conservacao IN ('Novo','Bom','Regular','Ruim')),
    situacao            VARCHAR(15) NOT NULL DEFAULT 'Disponível'
                        CHECK (situacao IN ('Disponível','Emprestado','Manutenção','Baixado')),
    id_obra             INT NOT NULL,
    FOREIGN KEY (id_obra) REFERENCES obra (id_obra) ON DELETE RESTRICT
);

create table emprestimo (
    id_emprestimo     SERIAL PRIMARY KEY,
    data_retirada     DATE NOT NULL,
    data_prevista     DATE NOT NULL,
    data_devolucao    DATE,
    situacao          VARCHAR(15) NOT NULL DEFAULT 'Em andamento'
                      CHECK (situacao IN ('Em andamento','Devolvido','Atrasado','Cancelado')),
    id_usuario        INT NOT NULL,
    id_exemplar       INT NOT NULL,
    CHECK (data_prevista >= data_retirada),
    CHECK (data_devolucao IS NULL OR data_devolucao >= data_retirada),
    FOREIGN KEY (id_usuario)  REFERENCES usuario (id_usuario)   ON DELETE RESTRICT,
    FOREIGN KEY (id_exemplar) REFERENCES exemplar (id_exemplar) ON DELETE RESTRICT
);

insert into usuario (nome, cpf, data_nascimento, telefone, email, endereco) VALUES
('Mariana Costa',   '10000000001', '1995-04-12', '(17) 99000-0001', 'mariana@email.com', 'Rua A, 10'),
('João Pereira',    '10000000002', '1988-09-30', '(17) 99000-0002', 'joao@email.com',    'Rua B, 20'),
('Fernanda Rocha',  '10000000003', '2001-01-25', '(17) 99000-0003', 'fernanda@email.com','Rua C, 30'),
('Lucas Martins',   '10000000004', '1999-12-02', '(17) 99000-0004', 'lucas@email.com',   'Rua D, 40'),
('Patrícia Gomes',  '10000000005', '1975-06-18', '(17) 99000-0005', 'patricia@email.com','Rua E, 50');

insert into editora (nome, cnpj, telefone, cidade) VALUES
('Companhia das Letras', '11111111000101', '(11) 3000-0001', 'São Paulo'),
('Rocco',                '11111111000102', '(21) 3000-0002', 'Rio de Janeiro'),
('Editora Record',       '11111111000103', '(21) 3000-0003', 'Rio de Janeiro'),
('Pearson',              '11111111000104', '(11) 3000-0004', 'São Paulo'),
('Elsevier',             '11111111000105', '(21) 3000-0005', 'Rio de Janeiro');

insert into autor (nome, nacionalidade, data_nascimento) VALUES
('Machado de Assis',   'Brasileira',  '1839-06-21'),
('Clarice Lispector',  'Brasileira',  '1920-12-10'),
('George Orwell',      'Britânica',   '1903-06-25'),
('Andrew Tanenbaum',   'Americana',   '1944-03-16'),
('Herbert Bos',        'Holandesa',   '1970-01-01'),
('Jorge Amado',        'Brasileira',  '1912-08-10');

insert into obra (titulo, isbn, ano_publicacao, edicao, numero_paginas, idioma, id_editora) VALUES
('Dom Casmurro',               '978-85-359-0277-5', 1899, 3, 256, 'Português', 1),
('A Hora da Estrela',          '978-85-325-1000-1', 1977, 2, 88,  'Português', 2),
('1984',                       '978-85-359-1000-2', 1949, 5, 416, 'Português', 1),
('Sistemas Operacionais Modernos', '978-85-430-1000-3', 2015, 4, 778, 'Português', 4),
('Capitães da Areia',          '978-85-014-1000-4', 1937, 10, 280, 'Português', 3);

INSERT INTO obra_autor (id_obra, id_autor) VALUES
(1, 1), (2, 2), (3, 3), (4, 4), (4, 5), (5, 6);   -- obra 4 tem 2 autores

insert into exemplar (codigo, data_aquisicao, estado_conservacao, situacao, id_obra) VALUES
('EX-001', '2022-01-10', 'Bom',     'Emprestado', 1),
('EX-002', '2022-01-10', 'Regular', 'Disponível', 1),
('EX-003', '2023-03-15', 'Novo',    'Emprestado', 2),
('EX-004', '2021-07-20', 'Bom',     'Disponível', 3),
('EX-005', '2024-02-05', 'Novo',    'Emprestado', 4),
('EX-006', '2020-11-11', 'Ruim',    'Manutenção', 5),
('EX-007', '2023-08-01', 'Bom',     'Disponível', 3);

insert into emprestimo (data_retirada, data_prevista, data_devolucao, situacao, id_usuario, id_exemplar) VALUES
('2025-08-01', '2025-08-15', NULL,         'Em andamento', 1, 1),
('2025-08-03', '2025-08-17', NULL,         'Em andamento', 2, 3),
('2025-07-01', '2025-07-15', '2025-07-14', 'Devolvido',    3, 4),
('2025-07-05', '2025-07-19', NULL,         'Atrasado',     4, 5),
('2025-06-10', '2025-06-24', '2025-06-20', 'Devolvido',    1, 7),
('2025-06-15', '2025-06-29', '2025-06-29', 'Devolvido',    5, 2);


UPDATE emprestimo SET data_devolucao = '2025-08-10', situacao = 'Devolvido' WHERE id_emprestimo = 1;
UPDATE exemplar   SET situacao = 'Disponível' WHERE id_exemplar = 1;           -- exemplar devolvido
UPDATE emprestimo SET situacao = 'Atrasado' WHERE id_emprestimo = 2 AND data_devolucao IS NULL;
UPDATE usuario    SET telefone = '(17) 98765-4321' WHERE id_usuario = 2;
UPDATE exemplar   SET estado_conservacao = 'Regular', situacao = 'Disponível' WHERE id_exemplar = 6;


DELETE FROM emprestimo WHERE situacao = 'Devolvido' AND data_devolucao < '2025-07-01';  
DELETE FROM exemplar   WHERE codigo = 'EX-002';                                          
DELETE FROM obra_autor WHERE id_obra = 4 AND id_autor = 5;                             
DELETE FROM usuario    WHERE id_usuario = 5;                                             



SELECT * FROM usuario    
SELECT * FROM editora   
SELECT * FROM autor     
SELECT * FROM obra       
SELECT * FROM obra_autor 
SELECT * FROM exemplar   
SELECT * FROM emprestimo 


----------------------------------------------------------

ESCOLA IDIMOAS


CREATE TABLE estudante (
    id_estudante     SERIAL PRIMARY KEY,
    nome             VARCHAR(100) NOT NULL,
    cpf              CHAR(11)     NOT NULL UNIQUE,
    data_nascimento  DATE         NOT NULL,
    telefone         VARCHAR(20),
    email            VARCHAR(100) UNIQUE,
    endereco         VARCHAR(200)
);

CREATE TABLE professor (
    id_professor     SERIAL PRIMARY KEY,
    nome             VARCHAR(100) NOT NULL,
    cpf              CHAR(11)     NOT NULL UNIQUE,
    telefone         VARCHAR(20),
    email            VARCHAR(100) UNIQUE,
    formacao         VARCHAR(100),
    data_contratacao DATE NOT NULL
);

CREATE TABLE curso (
    id_curso        SERIAL PRIMARY KEY,
    idioma          VARCHAR(40)  NOT NULL,
    nivel           VARCHAR(20)  NOT NULL CHECK (nivel IN ('Básico','Intermediário','Avançado')),
    carga_horaria   INT          NOT NULL CHECK (carga_horaria > 0),
    descricao       TEXT,
    valor_mensal    NUMERIC(10,2) NOT NULL CHECK (valor_mensal >= 0),
    UNIQUE (idioma, nivel)
);

CREATE TABLE turma (
    id_turma          SERIAL PRIMARY KEY,
    codigo            VARCHAR(15) NOT NULL UNIQUE,
    data_inicio       DATE        NOT NULL,
    data_termino      DATE        NOT NULL,
    horario           VARCHAR(30) NOT NULL,
    sala              VARCHAR(10),
    qtd_maxima_alunos INT         NOT NULL CHECK (qtd_maxima_alunos > 0),
    id_curso          INT NOT NULL,
    id_professor      INT NOT NULL,
    CHECK (data_termino > data_inicio),
    FOREIGN KEY (id_curso)     REFERENCES curso (id_curso)         ON DELETE RESTRICT,
    FOREIGN KEY (id_professor) REFERENCES professor (id_professor) ON DELETE RESTRICT
);

CREATE TABLE matricula (
    id_matricula         SERIAL PRIMARY KEY,
    data_matricula       DATE NOT NULL,
    situacao             VARCHAR(15) NOT NULL DEFAULT 'Ativa'
                         CHECK (situacao IN ('Ativa','Trancada','Cancelada','Concluída')),
    percentual_desconto  NUMERIC(5,2) NOT NULL DEFAULT 0 CHECK (percentual_desconto BETWEEN 0 AND 100),
    id_estudante         INT NOT NULL,
    id_turma             INT NOT NULL,
    UNIQUE (id_estudante, id_turma),
    FOREIGN KEY (id_estudante) REFERENCES estudante (id_estudante) ON DELETE RESTRICT,
    FOREIGN KEY (id_turma)     REFERENCES turma (id_turma)         ON DELETE RESTRICT
);

CREATE TABLE avaliacao (
    id_avaliacao  SERIAL PRIMARY KEY,
    descricao     VARCHAR(100) NOT NULL,
    data          DATE         NOT NULL,
    peso          NUMERIC(4,2) NOT NULL CHECK (peso > 0),
    valor_maximo  NUMERIC(5,2) NOT NULL CHECK (valor_maximo > 0),
    id_turma      INT NOT NULL,
    FOREIGN KEY (id_turma) REFERENCES turma (id_turma) ON DELETE CASCADE
);

-- tabela associativa
CREATE TABLE resultado_avaliacao (
    id_matricula  INT NOT NULL,
    id_avaliacao  INT NOT NULL,
    nota          NUMERIC(5,2) NOT NULL CHECK (nota >= 0),
    observacao    VARCHAR(200),
    PRIMARY KEY (id_matricula, id_avaliacao),
    FOREIGN KEY (id_matricula) REFERENCES matricula (id_matricula) ON DELETE CASCADE,
    FOREIGN KEY (id_avaliacao) REFERENCES avaliacao (id_avaliacao) ON DELETE CASCADE
);


INSERT INTO estudante (nome, cpf, data_nascimento, telefone, email, endereco) VALUES
('Rafael Teixeira', '20000000001', '2000-02-10', '(17) 99100-0001', 'rafael@email.com',  'Rua 1, 11'),
('Camila Nogueira', '20000000002', '1998-05-21', '(17) 99100-0002', 'camila@email.com',  'Rua 2, 22'),
('Eduardo Pinto',   '20000000003', '1995-11-03', '(17) 99100-0003', 'eduardo@email.com', 'Rua 3, 33'),
('Larissa Moura',   '20000000004', '2003-08-15', '(17) 99100-0004', 'larissa@email.com', 'Rua 4, 44'),
('Gustavo Farias',  '20000000005', '1990-01-30', '(17) 99100-0005', 'gustavo@email.com', 'Rua 5, 55');

INSERT INTO professor (nome, cpf, telefone, email, formacao, data_contratacao) VALUES
('Prof. Helena Barros',  '30000000001', '(17) 98200-0001', 'helena@escola.com',  'Letras - Inglês',     '2018-02-01'),
('Prof. Carlos Vidal',   '30000000002', '(17) 98200-0002', 'carlos@escola.com',  'Letras - Espanhol',   '2019-08-15'),
('Prof. Sophie Martin',  '30000000003', '(17) 98200-0003', 'sophie@escola.com',  'Licenciatura - Francês','2020-03-10'),
('Prof. Tomás Ribeiro',  '30000000004', '(17) 98200-0004', 'tomas@escola.com',   'Letras - Inglês',     '2021-06-20'),
('Prof. Akira Tanaka',   '30000000005', '(17) 98200-0005', 'akira@escola.com',   'Letras - Japonês',    '2022-01-05');

INSERT INTO curso (idioma, nivel, carga_horaria, descricao, valor_mensal) VALUES
('Inglês',   'Básico',        80,  'Inglês para iniciantes',          350.00),
('Inglês',   'Intermediário', 100, 'Inglês conversação intermediária', 400.00),
('Espanhol', 'Básico',        80,  'Espanhol para iniciantes',        320.00),
('Francês',  'Básico',        80,  'Francês para iniciantes',         380.00),
('Japonês',  'Básico',        120, 'Japonês: hiragana e katakana',    450.00);

INSERT INTO turma (codigo, data_inicio, data_termino, horario, sala, qtd_maxima_alunos, id_curso, id_professor) VALUES
('ING-B-2025A', '2025-02-03', '2025-06-27', 'Seg/Qua 19h', 'S1', 15, 1, 1),
('ING-I-2025A', '2025-02-04', '2025-06-26', 'Ter/Qui 19h', 'S2', 12, 2, 4),
('ESP-B-2025A', '2025-02-05', '2025-06-25', 'Seg/Qua 18h', 'S3', 10, 3, 2),
('FRA-B-2025A', '2025-02-06', '2025-06-24', 'Ter/Qui 20h', 'S4', 10, 4, 3),
('JAP-B-2025A', '2025-02-07', '2025-07-04', 'Sex 19h',     'S5', 8,  5, 5);

INSERT INTO matricula (data_matricula, situacao, percentual_desconto, id_estudante, id_turma) VALUES
('2025-01-20', 'Ativa',     0,    1, 1),
('2025-01-22', 'Ativa',     10,   1, 3),
('2025-01-25', 'Ativa',     0,    2, 2),
('2025-01-26', 'Ativa',     15,   2, 4),
('2025-01-28', 'Ativa',     0,    3, 1),
('2025-01-30', 'Ativa',     5,    4, 5),
('2025-02-01', 'Ativa',     20,   5, 2);

INSERT INTO avaliacao (descricao, data, peso, valor_maximo, id_turma) VALUES
('Prova 1 - Inglês Básico',        '2025-03-28', 1.0, 10, 1),
('Prova 2 - Inglês Básico',        '2025-05-30', 2.0, 10, 1),
('Prova oral - Inglês Interm.',    '2025-04-15', 1.0, 10, 2),
('Prova 1 - Espanhol',             '2025-04-10', 1.0, 10, 3),
('Prova 1 - Francês',              '2025-04-12', 1.0, 10, 4),
('Teste Hiragana',                 '2025-04-25', 1.0, 10, 5);

INSERT INTO resultado_avaliacao (id_matricula, id_avaliacao, nota, observacao) VALUES
(1, 1, 8.5, 'Bom desempenho'),
(1, 2, 9.0, 'Excelente'),
(5, 1, 6.0, 'Precisa melhorar a escrita'),
(5, 2, 7.5, NULL),
(3, 3, 9.5, 'Ótima pronúncia'),
(7, 3, 7.0, NULL),
(2, 4, 8.0, NULL),
(4, 5, 7.5, 'Boa evolução'),
(6, 6, 10.0, 'Perfeito');

UPDATE matricula SET situacao = 'Trancada' WHERE id_matricula = 5;
UPDATE matricula SET percentual_desconto = 25 WHERE id_matricula = 7;
UPDATE curso     SET valor_mensal = valor_mensal * 1.05 WHERE idioma = 'Inglês';   -- reajuste 5%
UPDATE resultado_avaliacao SET nota = 6.5, observacao = 'Nota revisada' WHERE id_matricula = 5 AND id_avaliacao = 1;
UPDATE professor SET email = 'helena.barros@escola.com' WHERE id_professor = 1;

DELETE FROM resultado_avaliacao WHERE id_matricula = 7 AND id_avaliacao = 3;   
DELETE FROM avaliacao WHERE id_avaliacao = 6;      
DELETE FROM resultado_avaliacao WHERE id_matricula = 4;                         
DELETE FROM matricula WHERE id_matricula = 4;                                   
DELETE FROM matricula WHERE id_estudante = 4;                                  
DELETE FROM estudante WHERE id_estudante = 4;


SELECT * FROM estudante 
SELECT * FROM professor 
SELECT * FROM curso     
SELECT * FROM turma     
SELECT * FROM matricula 
SELECT * FROM avaliacao 
SELECT * FROM resultado_avaliacao 

-------------------------------------------------------------

RESTAURANTE


CREATE TABLE cliente (
    id_cliente  SERIAL PRIMARY KEY,
    nome        VARCHAR(100) NOT NULL,
    cpf         CHAR(11)     NOT NULL UNIQUE,
    telefone    VARCHAR(20),
    email       VARCHAR(100) UNIQUE
);

CREATE TABLE funcionario (
    id_funcionario  SERIAL PRIMARY KEY,
    nome            VARCHAR(100) NOT NULL,
    cpf             CHAR(11)     NOT NULL UNIQUE,
    cargo           VARCHAR(50)  NOT NULL,
    telefone        VARCHAR(20),
    salario         NUMERIC(10,2) NOT NULL CHECK (salario >= 0)
);

CREATE TABLE categoria (
    id_categoria  SERIAL PRIMARY KEY,
    nome          VARCHAR(50) NOT NULL UNIQUE,
    descricao     VARCHAR(200)
);

CREATE TABLE produto (
    id_produto     SERIAL PRIMARY KEY,
    nome           VARCHAR(100) NOT NULL,
    descricao      VARCHAR(300),
    preco_atual    NUMERIC(10,2) NOT NULL CHECK (preco_atual >= 0),
    disponivel     BOOLEAN NOT NULL DEFAULT TRUE,
    id_categoria   INT NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categoria (id_categoria) ON DELETE RESTRICT
);

CREATE TABLE pedido (
    id_pedido         SERIAL PRIMARY KEY,
    data              DATE NOT NULL,
    horario           TIME NOT NULL,
    tipo_atendimento  VARCHAR(10) NOT NULL CHECK (tipo_atendimento IN ('Local','Retirada','Entrega')),
    situacao          VARCHAR(15) NOT NULL DEFAULT 'Aberto'
                      CHECK (situacao IN ('Aberto','Em preparo','Pronto','Entregue','Cancelado')),
    valor_total       NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (valor_total >= 0),
    id_cliente        INT NOT NULL,
    id_funcionario    INT NOT NULL,
    FOREIGN KEY (id_cliente)     REFERENCES cliente (id_cliente)         ON DELETE RESTRICT,
    FOREIGN KEY (id_funcionario) REFERENCES funcionario (id_funcionario) ON DELETE RESTRICT
);

-- tabela associativa (N:N pedido x produto)
CREATE TABLE item_pedido (
    id_pedido       INT NOT NULL,
    id_produto      INT NOT NULL,
    quantidade      INT NOT NULL CHECK (quantidade > 0),
    preco_unitario  NUMERIC(10,2) NOT NULL CHECK (preco_unitario >= 0), 
    observacoes     VARCHAR(200),
    PRIMARY KEY (id_pedido, id_produto),
    FOREIGN KEY (id_pedido)  REFERENCES pedido (id_pedido)   ON DELETE CASCADE,
    FOREIGN KEY (id_produto) REFERENCES produto (id_produto) ON DELETE RESTRICT
);

CREATE TABLE endereco_entrega (
    id_pedido    INT PRIMARY KEY,
    rua          VARCHAR(100) NOT NULL,
    numero       VARCHAR(10)  NOT NULL,
    bairro       VARCHAR(60)  NOT NULL,
    cidade       VARCHAR(60)  NOT NULL,
    complemento  VARCHAR(60),
    cep          CHAR(8)      NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedido (id_pedido) ON DELETE CASCADE
);

INSERT INTO cliente (nome, cpf, telefone, email) VALUES
('Marcos Vieira',  '40000000001', '(17) 99300-0001', 'marcos@email.com'),
('Sandra Lopes',   '40000000002', '(17) 99300-0002', 'sandra@email.com'),
('Ricardo Dias',   '40000000003', '(17) 99300-0003', 'ricardo@email.com'),
('Tatiane Brito',  '40000000004', '(17) 99300-0004', 'tatiane@email.com'),
('Vinícius Cruz',  '40000000005', '(17) 99300-0005', 'vinicius@email.com');

INSERT INTO funcionario (nome, cpf, cargo, telefone, salario) VALUES
('Roberto Silva',  '50000000001', 'Garçom',    '(17) 98300-0001', 2200.00),
('Aline Prado',    '50000000002', 'Atendente', '(17) 98300-0002', 2100.00),
('Fábio Ramos',    '50000000003', 'Cozinheiro','(17) 98300-0003', 3200.00),
('Daniela Souza',  '50000000004', 'Gerente',   '(17) 98300-0004', 5000.00),
('Márcio Lima',    '50000000005', 'Entregador','(17) 98300-0005', 2000.00);

INSERT INTO categoria (nome, descricao) VALUES
('Pratos Principais', 'Refeições completas'),
('Bebidas',           'Refrigerantes, sucos e águas'),
('Sobremesas',        'Doces e sobremesas'),
('Entradas',          'Porções e petiscos'),
('Saladas',           'Saladas frescas');

INSERT INTO produto (nome, descricao, preco_atual, disponivel, id_categoria) VALUES
('Filé à Parmegiana', 'Filé com queijo e molho, arroz e fritas', 42.00, TRUE, 1),
('Lasanha Bolonhesa', 'Lasanha tradicional',                       38.00, TRUE, 1),
('Refrigerante Lata', '350 ml',                                     6.00, TRUE, 2),
('Suco de Laranja',   '500 ml natural',                             9.00, TRUE, 2),
('Pudim',             'Pudim de leite',                            12.00, TRUE, 3),
('Batata Frita',      'Porção 400g',                               25.00, TRUE, 4),
('Salada Caesar',     'Alface, frango e molho caesar',             28.00, FALSE, 5);

INSERT INTO pedido (data, horario, tipo_atendimento, situacao, valor_total, id_cliente, id_funcionario) VALUES
('2025-08-01', '12:10', 'Local',    'Entregue',   0, 1, 1),
('2025-08-01', '19:30', 'Entrega',  'Em preparo', 0, 2, 2),
('2025-08-02', '13:00', 'Retirada', 'Pronto',     0, 3, 2),
('2025-08-02', '20:15', 'Local',    'Aberto',     0, 4, 1),
('2025-08-03', '21:00', 'Entrega',  'Aberto',     0, 5, 2);

INSERT INTO item_pedido (id_pedido, id_produto, quantidade, preco_unitario, observacoes) VALUES
(1, 1, 2, 42.00, 'Um sem fritas'),
(1, 3, 2,  6.00, NULL),
(1, 5, 1, 12.00, NULL),
(2, 2, 1, 38.00, 'Sem cebola'),
(2, 4, 1,  9.00, NULL),
(3, 6, 1, 25.00, 'Bem crocante'),
(3, 3, 3,  6.00, NULL),
(4, 1, 1, 42.00, NULL),
(4, 4, 1,  9.00, NULL),
(5, 2, 2, 38.00, 'Uma com pimenta'),
(5, 3, 2,  6.00, NULL);

INSERT INTO endereco_entrega (id_pedido, rua, numero, bairro, cidade, complemento, cep) VALUES
(2, 'Rua das Palmeiras', '120', 'Centro',        'Fernandópolis', 'Apto 12', '15600000'),
(5, 'Av. Brasil',        '900', 'Jardim América','Fernandópolis', NULL,      '15600100');


UPDATE pedido p SET valor_total = (SELECT SUM(i.quantidade * i.preco_unitario)
                                   FROM item_pedido i WHERE i.id_pedido = p.id_pedido);

UPDATE produto SET preco_atual = 44.00 WHERE id_produto = 1;                   
UPDATE pedido  SET situacao = 'Entregue' WHERE id_pedido IN (2, 3);
UPDATE funcionario SET salario = salario * 1.08 WHERE cargo IN ('Garçom','Atendente');
UPDATE produto SET disponivel = TRUE WHERE id_produto = 7;                 


DELETE FROM item_pedido WHERE id_pedido = 4 AND id_produto = 4;                
DELETE FROM pedido WHERE id_pedido = 5;        
DELETE FROM cliente WHERE id_cliente = 5;      
DELETE FROM produto WHERE id_produto = 7;      

SELECT * FROM cliente     
SELECT * FROM funcionario 
SELECT * FROM categoria   
SELECT * FROM produto     
SELECT * FROM pedido      
SELECT * FROM item_pedido 
SELECT * FROM endereco_entrega


----------------------------------------------------------------

OFICINA MECANICA


CREATE TABLE cliente (
    id_cliente  SERIAL PRIMARY KEY,
    nome        VARCHAR(100) NOT NULL,
    cpf         CHAR(11)     NOT NULL UNIQUE,
    telefone    VARCHAR(20),
    email       VARCHAR(100),
    endereco    VARCHAR(200)
);

CREATE TABLE veiculo (
    id_veiculo   SERIAL PRIMARY KEY,
    placa        CHAR(7)      NOT NULL UNIQUE,
    marca        VARCHAR(40)  NOT NULL,
    modelo       VARCHAR(60)  NOT NULL,
    ano          INT          NOT NULL CHECK (ano BETWEEN 1950 AND 2100),
    cor          VARCHAR(30),
    chassi       VARCHAR(17)  NOT NULL UNIQUE,
    quilometragem INT         NOT NULL DEFAULT 0 CHECK (quilometragem >= 0),
    id_cliente   INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente) ON DELETE RESTRICT
);

CREATE TABLE mecanico (
    id_mecanico       SERIAL PRIMARY KEY,
    nome              VARCHAR(100) NOT NULL,
    cpf               CHAR(11)     NOT NULL UNIQUE,
    telefone          VARCHAR(20),
    especialidade     VARCHAR(60),
    data_contratacao  DATE NOT NULL
);

CREATE TABLE tipo_servico (
    id_tipo_servico  SERIAL PRIMARY KEY,
    descricao        VARCHAR(100) NOT NULL UNIQUE,
    valor_padrao     NUMERIC(10,2) NOT NULL CHECK (valor_padrao >= 0),
    tempo_estimado   INTERVAL NOT NULL
);

CREATE TABLE peca (
    id_peca          SERIAL PRIMARY KEY,
    nome             VARCHAR(100) NOT NULL,
    fabricante       VARCHAR(60),
    codigo           VARCHAR(30)  NOT NULL UNIQUE,
    preco_venda      NUMERIC(10,2) NOT NULL CHECK (preco_venda >= 0),
    qtd_estoque      INT NOT NULL DEFAULT 0 CHECK (qtd_estoque >= 0)
);

CREATE TABLE ordem_servico (
    id_os              SERIAL PRIMARY KEY,
    numero             INT  NOT NULL UNIQUE,
    data_abertura      DATE NOT NULL,
    data_fechamento    DATE,
    problema_relatado  TEXT NOT NULL,
    diagnostico        TEXT,
    situacao           VARCHAR(20) NOT NULL DEFAULT 'Aberta'
                       CHECK (situacao IN ('Aberta','Em andamento','Aguardando peça','Concluída','Cancelada')),
    valor_total        NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (valor_total >= 0),
    id_veiculo         INT NOT NULL,
    CHECK (data_fechamento IS NULL OR data_fechamento >= data_abertura),
    FOREIGN KEY (id_veiculo) REFERENCES veiculo (id_veiculo) ON DELETE RESTRICT
);

-- associativa
CREATE TABLE os_peca (
    id_os           INT NOT NULL,
    id_peca         INT NOT NULL,
    quantidade      INT NOT NULL CHECK (quantidade > 0),
    valor_unitario  NUMERIC(10,2) NOT NULL CHECK (valor_unitario >= 0),
    PRIMARY KEY (id_os, id_peca),
    FOREIGN KEY (id_os)   REFERENCES ordem_servico (id_os) ON DELETE CASCADE,
    FOREIGN KEY (id_peca) REFERENCES peca (id_peca)        ON DELETE RESTRICT
);

-- associativa: serviços executados na OS
CREATE TABLE os_servico (
    id_os            INT NOT NULL,
    id_tipo_servico  INT NOT NULL,
    valor_cobrado    NUMERIC(10,2) NOT NULL CHECK (valor_cobrado >= 0),
    PRIMARY KEY (id_os, id_tipo_servico),
    FOREIGN KEY (id_os)           REFERENCES ordem_servico (id_os)           ON DELETE CASCADE,
    FOREIGN KEY (id_tipo_servico) REFERENCES tipo_servico (id_tipo_servico)  ON DELETE RESTRICT
);

-- associativa: vários mecânicos por OS
CREATE TABLE os_mecanico (
    id_os        INT NOT NULL,
    id_mecanico  INT NOT NULL,
    PRIMARY KEY (id_os, id_mecanico),
    FOREIGN KEY (id_os)       REFERENCES ordem_servico (id_os)   ON DELETE CASCADE,
    FOREIGN KEY (id_mecanico) REFERENCES mecanico (id_mecanico)  ON DELETE RESTRICT
);

INSERT INTO cliente (nome, cpf, telefone, email, endereco) VALUES
('Osvaldo Reis',    '60000000001', '(17) 99400-0001', 'osvaldo@email.com', 'Rua M, 1'),
('Bianca Torres',   '60000000002', '(17) 99400-0002', 'bianca@email.com',  'Rua N, 2'),
('Hugo Cardoso',    '60000000003', '(17) 99400-0003', 'hugo@email.com',    'Rua O, 3'),
('Renata Campos',   '60000000004', '(17) 99400-0004', 'renata@email.com',  'Rua P, 4'),
('Sérgio Matos',    '60000000005', '(17) 99400-0005', 'sergio@email.com',  'Rua Q, 5');

INSERT INTO veiculo (placa, marca, modelo, ano, cor, chassi, quilometragem, id_cliente) VALUES
('ABC1D23', 'Fiat',       'Uno',       2015, 'Branco', '9BD15802A5Y000001', 98000,  1),
('DEF4G56', 'Volkswagen', 'Gol',       2018, 'Prata',  '9BWAA05U5JP000002', 61000,  2),
('GHI7J89', 'Chevrolet',  'Onix',      2020, 'Preto',  '9BGKS48U0LG000003', 35000,  3),
('JKL0M12', 'Honda',      'Civic',     2017, 'Cinza',  '93HFC2640HZ000004', 82000,  4),
('NOP3Q45', 'Toyota',     'Corolla',   2021, 'Branco', '9BRBLWHE5M0000005', 24000,  5),
('RST6U78', 'Fiat',       'Strada',    2019, 'Vermelho','9BD281A2NKY000006', 70000, 1);

INSERT INTO mecanico (nome, cpf, telefone, especialidade, data_contratacao) VALUES
('Anderson Pires', '70000000001', '(17) 98400-0001', 'Motor',        '2016-03-01'),
('Bruno Leal',     '70000000002', '(17) 98400-0002', 'Suspensão',    '2018-05-10'),
('Cássio Neves',   '70000000003', '(17) 98400-0003', 'Elétrica',     '2019-09-15'),
('Diogo Freitas',  '70000000004', '(17) 98400-0004', 'Freios',       '2020-01-20'),
('Eliane Santos',  '70000000005', '(17) 98400-0005', 'Injeção eletrônica', '2021-07-07');

INSERT INTO tipo_servico (descricao, valor_padrao, tempo_estimado) VALUES
('Troca de óleo e filtros',   150.00, '1 hour'),
('Revisão de freios',         280.00, '2 hours'),
('Alinhamento e balanceamento',120.00,'1 hour 30 minutes'),
('Troca de correia dentada',  450.00, '4 hours'),
('Diagnóstico eletrônico',    180.00, '1 hour');

INSERT INTO peca (nome, fabricante, codigo, preco_venda, qtd_estoque) VALUES
('Filtro de óleo',      'Mann',     'FO-001', 35.00, 40),
('Óleo 5W30 (litro)',   'Mobil',    'OL-530', 42.00, 100),
('Pastilha de freio',   'Cobreq',   'PF-210', 160.00, 15),
('Correia dentada',     'Gates',    'CD-778', 190.00, 8),
('Vela de ignição',     'NGK',      'VI-045', 28.00, 60),
('Disco de freio',      'Fremax',   'DF-330', 220.00, 10);

INSERT INTO ordem_servico (numero, data_abertura, data_fechamento, problema_relatado, diagnostico, situacao, valor_total, id_veiculo) VALUES
(1001, '2025-08-01', '2025-08-01', 'Revisão periódica',        'Óleo e filtros vencidos', 'Concluída',    0, 1),
(1002, '2025-08-02', NULL,         'Barulho ao frear',          'Pastilhas e discos gastos','Em andamento', 0, 2),
(1003, '2025-08-03', NULL,         'Motor falhando',            'Velas e injeção',          'Em andamento', 0, 3),
(1004, '2025-08-04', '2025-08-05', 'Troca de correia',          'Correia no limite',        'Concluída',    0, 4),
(1005, '2025-08-05', NULL,         'Luz da injeção acesa',      NULL,                       'Aberta',       0, 5);


INSERT INTO os_peca (id_os, id_peca, quantidade, valor_unitario) VALUES
(1, 1, 1, 35.00), (1, 2, 4, 42.00),
(2, 3, 1, 160.00),(2, 6, 2, 220.00),
(3, 5, 4, 28.00),
(4, 4, 1, 190.00);

INSERT INTO os_servico (id_os, id_tipo_servico, valor_cobrado) VALUES
(1, 1, 150.00),
(2, 2, 280.00),
(3, 5, 180.00),
(4, 4, 450.00),
(4, 3, 100.00),   
(5, 5, 180.00);

-- Mais de um mecânico na mesma OS
INSERT INTO os_mecanico (id_os, id_mecanico) VALUES
(1, 1), (2, 4), (2, 2), (3, 1), (3, 5), (3, 3), (4, 1), (5, 5);


UPDATE ordem_servico SET situacao = 'Concluída', data_fechamento = '2025-08-06' WHERE id_os = 2;
UPDATE veiculo       SET quilometragem = 99500 WHERE id_veiculo = 1;
UPDATE peca          SET qtd_estoque = qtd_estoque + 20, preco_venda = 38.00 WHERE id_peca = 1;   -- reposição
UPDATE ordem_servico SET diagnostico = 'Sensor MAP com defeito', situacao = 'Aguardando peça' WHERE id_os = 5;


DELETE FROM os_mecanico WHERE id_os = 3 AND id_mecanico = 3;      
DELETE FROM ordem_servico WHERE id_os = 5;                        
DELETE FROM veiculo WHERE id_veiculo = 5;                         
DELETE FROM cliente WHERE id_cliente = 5;                         

SELECT * FROM cliente       
SELECT * FROM veiculo       
SELECT * FROM mecanico      
SELECT * FROM tipo_servico  
SELECT * FROM peca          
SELECT * FROM ordem_servico 
SELECT * FROM os_peca       
SELECT * FROM os_servico    
SELECT * FROM os_mecanico   

-------------------------------------------------------------------------------------------------

HOTEL

CREATE TABLE hospede (
    id_hospede       SERIAL PRIMARY KEY,
    nome             VARCHAR(100) NOT NULL,
    cpf              CHAR(11)     NOT NULL UNIQUE,
    data_nascimento  DATE         NOT NULL,
    telefone         VARCHAR(20),
    email            VARCHAR(100),
    nacionalidade    VARCHAR(50)  NOT NULL DEFAULT 'Brasileira'
);

CREATE TABLE tipo_quarto (
    id_tipo_quarto   SERIAL PRIMARY KEY,
    nome             VARCHAR(40) NOT NULL UNIQUE,
    descricao        VARCHAR(200),
    qtd_camas        INT NOT NULL CHECK (qtd_camas > 0)
);

CREATE TABLE quarto (
    id_quarto        SERIAL PRIMARY KEY,
    numero           INT NOT NULL UNIQUE,
    andar            INT NOT NULL CHECK (andar >= 0),
    qtd_max_hospedes INT NOT NULL CHECK (qtd_max_hospedes > 0),
    valor_diaria     NUMERIC(10,2) NOT NULL CHECK (valor_diaria > 0),
    situacao         VARCHAR(15) NOT NULL DEFAULT 'Livre'
                     CHECK (situacao IN ('Livre','Ocupado','Reservado','Manutenção')),
    id_tipo_quarto   INT NOT NULL,
    FOREIGN KEY (id_tipo_quarto) REFERENCES tipo_quarto (id_tipo_quarto) ON DELETE RESTRICT
);

CREATE TABLE reserva (
    id_reserva              SERIAL PRIMARY KEY,
    codigo                  VARCHAR(12) NOT NULL UNIQUE,
    data_reserva            DATE NOT NULL,
    data_prevista_entrada   DATE NOT NULL,
    data_prevista_saida     DATE NOT NULL,
    qtd_hospedes            INT  NOT NULL CHECK (qtd_hospedes > 0),
    situacao                VARCHAR(15) NOT NULL DEFAULT 'Confirmada'
                            CHECK (situacao IN ('Pendente','Confirmada','Em hospedagem','Finalizada','Cancelada')),
    id_hospede              INT NOT NULL,   
    CHECK (data_prevista_saida > data_prevista_entrada),
    FOREIGN KEY (id_hospede) REFERENCES hospede (id_hospede) ON DELETE RESTRICT
);

-- associativa N:N reserva x quarto 
CREATE TABLE reserva_quarto (
    id_reserva         INT NOT NULL,
    id_quarto          INT NOT NULL,
    data_real_entrada  DATE,
    data_real_saida    DATE,
    observacoes        VARCHAR(300),
    PRIMARY KEY (id_reserva, id_quarto),
    CHECK (data_real_saida IS NULL OR data_real_entrada IS NULL OR data_real_saida >= data_real_entrada),
    FOREIGN KEY (id_reserva) REFERENCES reserva (id_reserva) ON DELETE CASCADE,
    FOREIGN KEY (id_quarto)  REFERENCES quarto (id_quarto)   ON DELETE RESTRICT
);

CREATE TABLE pagamento (
    id_pagamento     SERIAL PRIMARY KEY,
    data             DATE NOT NULL,
    valor            NUMERIC(10,2) NOT NULL CHECK (valor > 0),
    forma_pagamento  VARCHAR(20) NOT NULL CHECK (forma_pagamento IN ('Dinheiro','Cartão de crédito','Cartão de débito','PIX','Transferência')),
    situacao         VARCHAR(15) NOT NULL DEFAULT 'Pendente' CHECK (situacao IN ('Pendente','Pago','Estornado')),
    id_reserva       INT NOT NULL,
    FOREIGN KEY (id_reserva) REFERENCES reserva (id_reserva) ON DELETE CASCADE
);


INSERT INTO hospede (nome, cpf, data_nascimento, telefone, email, nacionalidade) VALUES
('Paulo Henrique',  '80000000001', '1985-03-14', '(11) 99500-0001', 'paulo@email.com',  'Brasileira'),
('Isabela Fontes',  '80000000002', '1992-07-08', '(21) 99500-0002', 'isabela@email.com','Brasileira'),
('John Smith',      '80000000003', '1979-11-23', '+1 555-0100',     'john@email.com',   'Americana'),
('María González',  '80000000004', '1988-02-02', '+54 11 5550-0200','maria@email.com',  'Argentina'),
('Takeshi Sato',    '80000000005', '1990-09-19', '+81 3-5550-0300', 'takeshi@email.com','Japonesa');

INSERT INTO tipo_quarto (nome, descricao, qtd_camas) VALUES
('Standard Solteiro', 'Quarto simples com 1 cama de solteiro', 1),
('Standard Casal',    'Quarto com cama de casal',              1),
('Família',           'Quarto amplo com 3 camas',              3),
('Suíte Luxo',        'Suíte com varanda e banheira',          1),
('Duplo',             'Duas camas de solteiro',                2);

INSERT INTO quarto (numero, andar, qtd_max_hospedes, valor_diaria, situacao, id_tipo_quarto) VALUES
(101, 1, 1, 180.00, 'Livre',      1),
(102, 1, 2, 250.00, 'Ocupado',    2),
(201, 2, 4, 420.00, 'Ocupado',    3),
(202, 2, 3, 350.00, 'Reservado',  5),
(301, 3, 2, 650.00, 'Livre',      4),
(302, 3, 2, 650.00, 'Manutenção', 4);

INSERT INTO reserva (codigo, data_reserva, data_prevista_entrada, data_prevista_saida, qtd_hospedes, situacao, id_hospede) VALUES
('RSV-0001', '2025-07-20', '2025-08-01', '2025-08-04', 2, 'Em hospedagem', 1),
('RSV-0002', '2025-07-22', '2025-08-02', '2025-08-06', 6, 'Em hospedagem', 3),   
('RSV-0003', '2025-07-25', '2025-08-10', '2025-08-12', 3, 'Confirmada',    2),
('RSV-0004', '2025-07-28', '2025-08-15', '2025-08-18', 2, 'Pendente',      4),
('RSV-0005', '2025-07-30', '2025-08-20', '2025-08-22', 1, 'Pendente',      5);

INSERT INTO reserva_quarto (id_reserva, id_quarto, data_real_entrada, data_real_saida, observacoes) VALUES
(1, 2, '2025-08-01', NULL, 'Check-in realizado às 14h'),
(2, 3, '2025-08-02', NULL, 'Família com 4 pessoas'),
(2, 4, '2025-08-02', NULL, 'Quarto extra para 2 pessoas'),   
(3, 4, NULL, NULL, NULL),
(4, 5, NULL, NULL, 'Pedido de lua de mel'),
(5, 1, NULL, NULL, NULL);

INSERT INTO pagamento (data, valor, forma_pagamento, situacao, id_reserva) VALUES
('2025-07-20', 250.00,  'PIX',               'Pago',      1),
('2025-08-04', 500.00,  'Cartão de crédito', 'Pendente',  1),
('2025-07-22', 800.00,  'Cartão de crédito', 'Pago',      2),
('2025-08-06', 1520.00, 'Cartão de crédito', 'Pendente',  2),
('2025-07-25', 350.00,  'PIX',               'Pago',      3),
('2025-07-28', 650.00,  'Transferência',     'Pendente',  4);


UPDATE reserva SET situacao = 'Finalizada' WHERE id_reserva = 1;
UPDATE reserva_quarto SET data_real_saida = '2025-08-04', observacoes = 'Check-out sem pendências' WHERE id_reserva = 1 AND id_quarto = 2;
UPDATE quarto  SET situacao = 'Livre' WHERE id_quarto = 2;
UPDATE pagamento SET situacao = 'Pago', data = '2025-08-04' WHERE id_pagamento = 2;
UPDATE quarto  SET valor_diaria = valor_diaria * 1.10 WHERE id_tipo_quarto = 4;    

DELETE FROM pagamento WHERE id_pagamento = 6;           
DELETE FROM reserva   WHERE id_reserva = 5;            
DELETE FROM reserva   WHERE id_reserva = 4;             
DELETE FROM hospede   WHERE id_hospede IN (4, 5);       


SELECT * FROM hospede        
SELECT * FROM tipo_quarto    
SELECT * FROM quarto         
SELECT * FROM reserva        
SELECT * FROM reserva_quarto 
SELECT * FROM pagamento      

-------------------------------------------------------------

LOJA VIRTUAL

CREATE TABLE cliente (
    id_cliente       SERIAL PRIMARY KEY,
    nome             VARCHAR(100) NOT NULL,
    cpf              CHAR(11)     NOT NULL UNIQUE,
    data_nascimento  DATE         NOT NULL,
    telefone         VARCHAR(20),
    email            VARCHAR(100) NOT NULL UNIQUE,
);

CREATE TABLE endereco (
    id_endereco  SERIAL PRIMARY KEY,
    rua          VARCHAR(100) NOT NULL,
    numero       VARCHAR(10)  NOT NULL,
    bairro       VARCHAR(60)  NOT NULL,
    cidade       VARCHAR(60)  NOT NULL,
    estado       CHAR(2)      NOT NULL,
    cep          CHAR(8)      NOT NULL,
    complemento  VARCHAR(60),
    id_cliente   INT NOT NULL,
    UNIQUE (id_endereco, id_cliente),    
    FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente) ON DELETE CASCADE
);

CREATE TABLE fabricante (
    id_fabricante  SERIAL PRIMARY KEY,
    nome           VARCHAR(100) NOT NULL,
    cnpj           CHAR(14)     NOT NULL UNIQUE,
    telefone       VARCHAR(20),
    pais_origem    VARCHAR(50)
);

CREATE TABLE categoria (
    id_categoria  SERIAL PRIMARY KEY,
    nome          VARCHAR(60) NOT NULL UNIQUE,
    descricao     VARCHAR(200)
);

CREATE TABLE produto (
    id_produto      SERIAL PRIMARY KEY,
    nome            VARCHAR(120) NOT NULL,
    descricao       TEXT,
    preco_atual     NUMERIC(10,2) NOT NULL CHECK (preco_atual >= 0),
    qtd_estoque     INT NOT NULL DEFAULT 0 CHECK (qtd_estoque >= 0),
    peso            NUMERIC(8,3) CHECK (peso > 0),
    codigo_barras   VARCHAR(14) UNIQUE,
    id_fabricante   INT NOT NULL,
    id_categoria    INT NOT NULL,
    FOREIGN KEY (id_fabricante) REFERENCES fabricante (id_fabricante) ON DELETE RESTRICT,
    FOREIGN KEY (id_categoria)  REFERENCES categoria (id_categoria)   ON DELETE RESTRICT
);

CREATE TABLE pedido (
    id_pedido             SERIAL PRIMARY KEY,
    numero                VARCHAR(15) NOT NULL UNIQUE,
    data                  DATE NOT NULL,
    situacao              VARCHAR(15) NOT NULL DEFAULT 'Aguardando pagamento'
                          CHECK (situacao IN ('Aguardando pagamento','Pago','Enviado','Entregue','Cancelado')),
    valor_total           NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (valor_total >= 0),
    valor_frete           NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (valor_frete >= 0),
    codigo_rastreamento   VARCHAR(20),
    id_cliente            INT NOT NULL,
    id_endereco           INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente) ON DELETE RESTRICT,
    
    FOREIGN KEY (id_endereco, id_cliente) REFERENCES endereco (id_endereco, id_cliente) ON DELETE RESTRICT
);

CREATE TABLE item_pedido (
    id_pedido       INT NOT NULL,
    id_produto      INT NOT NULL,
    quantidade      INT NOT NULL CHECK (quantidade > 0),
    preco_unitario  NUMERIC(10,2) NOT NULL CHECK (preco_unitario >= 0),
    desconto        NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (desconto >= 0),
    PRIMARY KEY (id_pedido, id_produto),
    FOREIGN KEY (id_pedido)  REFERENCES pedido (id_pedido)   ON DELETE CASCADE,
    FOREIGN KEY (id_produto) REFERENCES produto (id_produto) ON DELETE RESTRICT
);

CREATE TABLE pagamento (
    id_pagamento     SERIAL PRIMARY KEY,
    data             DATE NOT NULL,
    valor            NUMERIC(10,2) NOT NULL CHECK (valor > 0),
    forma_pagamento  VARCHAR(20) NOT NULL CHECK (forma_pagamento IN ('Cartão de crédito','Boleto','PIX')),
    situacao         VARCHAR(15) NOT NULL DEFAULT 'Pendente' CHECK (situacao IN ('Pendente','Aprovado','Recusado','Estornado')),
    id_pedido        INT NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedido (id_pedido) ON DELETE CASCADE
);

INSERT INTO cliente (nome, cpf, data_nascimento, telefone, email, senha) VALUES
('Alice Barbosa',  '12000000001', '1994-05-20', '(17) 99600-0001', 'alice@email.com',  'hash_a1'),
('Bernardo Reis',  '12000000002', '1989-10-11', '(17) 99600-0002', 'bernardo@email.com','hash_b2'),
('Cecília Gomes',  '12000000003', '2000-03-03', '(17) 99600-0003', 'cecilia@email.com','hash_c3'),
('Davi Nascimento','12000000004', '1997-12-25', '(17) 99600-0004', 'davi@email.com',   'hash_d4'),
('Eva Monteiro',   '12000000005', '1985-07-07', '(17) 99600-0005', 'eva@email.com',    'hash_e5');

-- Clientes com vários endereços (Alice 3, Bernardo 2)
INSERT INTO endereco (rua, numero, bairro, cidade, estado, cep, complemento, id_cliente) VALUES
('Rua das Acácias', '10',  'Centro',   'Fernandópolis', 'SP', '15600000', 'Casa',    1),
('Av. Paulista',    '1000','Bela Vista','São Paulo',    'SP', '01310100', 'Sala 5',  1),
('Rua do Sol',      '55',  'Jardins',  'Votuporanga',   'SP', '15500000', NULL,      1),
('Rua Verde',       '200', 'Centro',   'Jales',         'SP', '15700000', 'Apto 3',  2),
('Rua Azul',        '300', 'Vila Nova','Jales',         'SP', '15700100', NULL,      2),
('Rua Rosa',        '77',  'Centro',   'Fernandópolis', 'SP', '15600200', NULL,      3),
('Rua Lilás',       '88',  'Jardim',   'Fernandópolis', 'SP', '15600300', 'Fundos',  4),
('Rua Branca',      '99',  'Centro',   'Mirassol',      'SP', '15130000', NULL,      5);

INSERT INTO fabricante (nome, cnpj, telefone, pais_origem) VALUES
('Samsung',  '10000000000101', '(11) 4000-0001', 'Coreia do Sul'),
('Apple',    '10000000000102', '(11) 4000-0002', 'Estados Unidos'),
('Logitech', '10000000000103', '(11) 4000-0003', 'Suíça'),
('Dell',     '10000000000104', '(11) 4000-0004', 'Estados Unidos'),
('Xiaomi',   '10000000000105', '(11) 4000-0005', 'China');

INSERT INTO categoria (nome, descricao) VALUES
('Smartphones',  'Celulares e smartphones'),
('Notebooks',    'Notebooks e ultrabooks'),
('Periféricos',  'Mouses, teclados e acessórios'),
('Monitores',    'Monitores e telas'),
('Acessórios',   'Cabos, fones e carregadores');

INSERT INTO produto (nome, descricao, preco_atual, qtd_estoque, peso, codigo_barras, id_fabricante, id_categoria) VALUES
('Galaxy S24',          'Smartphone 256GB',          4500.00, 30, 0.168, '7890000000011', 1, 1),
('iPhone 15',           'Smartphone 128GB',          5800.00, 20, 0.171, '7890000000028', 2, 1),
('Mouse MX Master 3',   'Mouse sem fio ergonômico',   550.00, 50, 0.141, '7890000000035', 3, 3),
('Notebook Inspiron 15','Core i5 16GB 512GB SSD',    3900.00, 15, 1.800, '7890000000042', 4, 2),
('Monitor 27" Dell',    'Full HD IPS',               1200.00, 25, 4.500, '7890000000059', 4, 4),
('Fone Redmi Buds',     'Fone Bluetooth',             180.00, 80, 0.050, '7890000000066', 5, 5),
('Capa para Galaxy S24','Capa protetora (teste)',      60.00, 10, 0.040, '7890000000073', 1, 5);

INSERT INTO pedido (numero, data, situacao, valor_total, valor_frete, codigo_rastreamento, id_cliente, id_endereco) VALUES
('PED-0001', '2025-08-01', 'Entregue', 0, 25.00, 'BR123456789SP', 1, 1),
('PED-0002', '2025-08-02', 'Enviado',  0, 40.00, 'BR987654321SP', 1, 2),
('PED-0003', '2025-08-03', 'Pago',     0, 30.00, NULL,            2, 4),
('PED-0004', '2025-08-04', 'Aguardando pagamento', 0, 20.00, NULL, 3, 6),
('PED-0005', '2025-08-05', 'Cancelado',0, 0.00,  NULL,            4, 7);

INSERT INTO item_pedido (id_pedido, id_produto, quantidade, preco_unitario, desconto) VALUES
(1, 3, 1,  550.00,  50.00),
(1, 6, 2,  180.00,   0.00),
(2, 1, 1, 4500.00, 200.00),
(3, 4, 1, 3900.00,   0.00),
(3, 5, 2, 1200.00, 100.00),
(3, 3, 1,  550.00,   0.00),
(4, 2, 1, 5800.00,   0.00),
(5, 6, 1,  180.00,   0.00);


INSERT INTO pagamento (data, valor, forma_pagamento, situacao, id_pedido) VALUES
('2025-08-01', 925.00,  'PIX',               'Aprovado',  1),
('2025-08-02', 4340.00, 'Cartão de crédito', 'Aprovado',  2),
('2025-08-03', 6780.00, 'Cartão de crédito', 'Aprovado',  3),
('2025-08-04', 5820.00, 'Boleto',            'Pendente',  4);


UPDATE pedido  SET situacao = 'Enviado', codigo_rastreamento = 'BR555000111SP' WHERE id_pedido = 3;
UPDATE produto SET preco_atual = 5500.00 WHERE id_produto = 2;                    
UPDATE cliente SET telefone = '(17) 91111-2222' WHERE id_cliente = 5;

DELETE FROM endereco WHERE id_endereco = 3;          
DELETE FROM pedido   WHERE id_pedido = 5;             
DELETE FROM cliente  WHERE id_cliente = 5;            
DELETE FROM produto  WHERE id_produto = 7;            

SELECT * FROM cliente     
SELECT * FROM endereco    
SELECT * FROM fabricante  
SELECT * FROM categoria   
SELECT * FROM produto     
SELECT * FROM pedido      
SELECT * FROM item_pedido 
SELECT * FROM pagamento  


-------------------------------------------

UNIVERSIDADE

CREATE TABLE curso (
    id_curso        SERIAL PRIMARY KEY,
    nome            VARCHAR(100) NOT NULL UNIQUE,
    duracao_semestres INT NOT NULL CHECK (duracao_semestres > 0),
    carga_horaria_total INT NOT NULL CHECK (carga_horaria_total > 0),
    turno           VARCHAR(10) NOT NULL CHECK (turno IN ('Matutino','Vespertino','Noturno','Integral'))
);

CREATE TABLE estudante (
    id_estudante     SERIAL PRIMARY KEY,
    ra               VARCHAR(10)  NOT NULL UNIQUE,
    nome             VARCHAR(100) NOT NULL,
    cpf              CHAR(11)     NOT NULL UNIQUE,
    data_nascimento  DATE         NOT NULL,
    email            VARCHAR(100) UNIQUE,
    telefone         VARCHAR(20),
    id_curso         INT NOT NULL,
    FOREIGN KEY (id_curso) REFERENCES curso (id_curso) ON DELETE RESTRICT
);

CREATE TABLE professor (
    id_professor      SERIAL PRIMARY KEY,
    nome              VARCHAR(100) NOT NULL,
    cpf               CHAR(11)     NOT NULL UNIQUE,
    titulacao         VARCHAR(20)  NOT NULL CHECK (titulacao IN ('Especialista','Mestre','Doutor','Pós-Doutor')),
    email             VARCHAR(100) UNIQUE,
    telefone          VARCHAR(20),
    data_contratacao  DATE NOT NULL
);

CREATE TABLE disciplina (
    id_disciplina  SERIAL PRIMARY KEY,
    codigo         VARCHAR(10)  NOT NULL UNIQUE,
    nome           VARCHAR(100) NOT NULL,
    carga_horaria  INT NOT NULL CHECK (carga_horaria > 0),
    ementa         TEXT
);

CREATE TABLE curso_disciplina (
    id_curso       INT NOT NULL,
    id_disciplina  INT NOT NULL,
    PRIMARY KEY (id_curso, id_disciplina),
    FOREIGN KEY (id_curso)      REFERENCES curso (id_curso)           ON DELETE CASCADE,
    FOREIGN KEY (id_disciplina) REFERENCES disciplina (id_disciplina) ON DELETE RESTRICT
);

CREATE TABLE turma (
    id_turma           SERIAL PRIMARY KEY,
    codigo             VARCHAR(15) NOT NULL UNIQUE,
    semestre           INT NOT NULL CHECK (semestre IN (1, 2)),
    ano                INT NOT NULL CHECK (ano >= 2000),
    sala               VARCHAR(10),
    horario            VARCHAR(30) NOT NULL,
    qtd_maxima_alunos  INT NOT NULL CHECK (qtd_maxima_alunos > 0),
    id_disciplina      INT NOT NULL,
    id_professor       INT NOT NULL,
    FOREIGN KEY (id_disciplina) REFERENCES disciplina (id_disciplina) ON DELETE RESTRICT,
    FOREIGN KEY (id_professor)  REFERENCES professor (id_professor)   ON DELETE RESTRICT
);

CREATE TABLE matricula (
    id_matricula     SERIAL PRIMARY KEY,
    data             DATE NOT NULL,
    situacao         VARCHAR(15) NOT NULL DEFAULT 'Cursando'
                     CHECK (situacao IN ('Cursando','Aprovado','Reprovado','Trancado')),
    frequencia_final NUMERIC(5,2) CHECK (frequencia_final BETWEEN 0 AND 100),
    id_estudante     INT NOT NULL,
    id_turma         INT NOT NULL,
    UNIQUE (id_estudante, id_turma),
    FOREIGN KEY (id_estudante) REFERENCES estudante (id_estudante) ON DELETE RESTRICT,
    FOREIGN KEY (id_turma)     REFERENCES turma (id_turma)         ON DELETE RESTRICT
);

CREATE TABLE avaliacao (
    id_avaliacao  SERIAL PRIMARY KEY,
    descricao     VARCHAR(100) NOT NULL,
    data          DATE NOT NULL,
    valor_maximo  NUMERIC(5,2) NOT NULL CHECK (valor_maximo > 0),
    peso          NUMERIC(4,2) NOT NULL CHECK (peso > 0),
    id_turma      INT NOT NULL,
    FOREIGN KEY (id_turma) REFERENCES turma (id_turma) ON DELETE CASCADE
);

CREATE TABLE nota (
    id_matricula  INT NOT NULL,
    id_avaliacao  INT NOT NULL,
    nota_obtida   NUMERIC(5,2) NOT NULL CHECK (nota_obtida >= 0),
    PRIMARY KEY (id_matricula, id_avaliacao),
    FOREIGN KEY (id_matricula) REFERENCES matricula (id_matricula) ON DELETE CASCADE,
    FOREIGN KEY (id_avaliacao) REFERENCES avaliacao (id_avaliacao) ON DELETE CASCADE
);


INSERT INTO curso (nome, duracao_semestres, carga_horaria_total, turno) VALUES
('Ciência da Computação',     8,  3200, 'Noturno'),
('Engenharia Civil',          10, 3600, 'Integral'),
('Administração',             8,  3000, 'Noturno'),
('Direito',                   10, 3700, 'Matutino'),
('Sistemas de Informação',    8,  3000, 'Noturno');

INSERT INTO estudante (ra, nome, cpf, data_nascimento, email, telefone, id_curso) VALUES
('RA2025001', 'Pedro Alves',     '13000000001', '2003-04-04', 'pedro@uni.edu',   '(17) 99700-0001', 1),
('RA2025002', 'Júlia Ramos',     '13000000002', '2002-08-18', 'julia@uni.edu',   '(17) 99700-0002', 1),
('RA2025003', 'Matheus Cunha',   '13000000003', '2001-12-01', 'matheus@uni.edu', '(17) 99700-0003', 2),
('RA2025004', 'Beatriz Araújo',  '13000000004', '2004-02-27', 'beatriz@uni.edu', '(17) 99700-0004', 3),
('RA2025005', 'Leonardo Faria',  '13000000005', '2000-06-13', 'leonardo@uni.edu','(17) 99700-0005', 5);

INSERT INTO professor (nome, cpf, titulacao, email, telefone, data_contratacao) VALUES
('Dr. Antônio Carvalho', '14000000001', 'Doutor',       'antonio@uni.edu', '(17) 98700-0001', '2010-02-01'),
('Dra. Luciana Pacheco', '14000000002', 'Doutor',       'luciana@uni.edu', '(17) 98700-0002', '2012-08-01'),
('Me. Ricardo Bastos',   '14000000003', 'Mestre',       'ricardo@uni.edu', '(17) 98700-0003', '2015-03-15'),
('Esp. Sônia Duarte',    '14000000004', 'Especialista', 'sonia@uni.edu',   '(17) 98700-0004', '2018-07-01'),
('Dr. Fernando Moraes',  '14000000005', 'Pós-Doutor',   'fernando@uni.edu','(17) 98700-0005', '2008-01-10');

INSERT INTO disciplina (codigo, nome, carga_horaria, ementa) VALUES
('BD101',  'Banco de Dados',          80, 'Modelagem, SQL e normalização'),
('PRG101', 'Programação I',           80, 'Lógica e algoritmos'),
('CAL101', 'Cálculo I',               80, 'Limites, derivadas e integrais'),
('ADM101', 'Teoria da Administração', 60, 'Fundamentos de administração'),
('EST101', 'Estatística',             60, 'Estatística descritiva e probabilidade');

INSERT INTO curso_disciplina (id_curso, id_disciplina) VALUES
(1, 1), (1, 2), (1, 3), (1, 5), (2, 3), (2, 5), (3, 4), (3, 5), (5, 1), (5, 2);

INSERT INTO turma (codigo, semestre, ano, sala, horario, qtd_maxima_alunos, id_disciplina, id_professor) VALUES
('BD101-2025-1',  1, 2025, 'L3', 'Seg 19h',  40, 1, 1),
('PRG101-2025-1', 1, 2025, 'L1', 'Ter 19h',  40, 2, 3),
('CAL101-2025-1', 1, 2025, 'A2', 'Qua 19h',  60, 3, 2),
('ADM101-2025-1', 1, 2025, 'A5', 'Qui 19h',  50, 4, 4),
('EST101-2025-1', 1, 2025, 'A1', 'Sex 19h',  60, 5, 5);

INSERT INTO matricula (data, situacao, frequencia_final, id_estudante, id_turma) VALUES
('2025-02-01', 'Aprovado',   92.5, 1, 1),
('2025-02-01', 'Aprovado',   88.0, 1, 2),
('2025-02-01', 'Reprovado',  60.0, 2, 1),
('2025-02-02', 'Cursando',   NULL, 2, 3),
('2025-02-02', 'Aprovado',   95.0, 3, 3),
('2025-02-03', 'Cursando',   NULL, 4, 4),
('2025-02-03', 'Aprovado',   80.0, 5, 1),
('2025-02-03', 'Cursando',   NULL, 5, 5);

INSERT INTO avaliacao (descricao, data, valor_maximo, peso, id_turma) VALUES
('Prova P1 - BD',        '2025-04-10', 10, 1.0, 1),
('Trabalho DER - BD',    '2025-05-15', 10, 2.0, 1),
('Prova P1 - Prog I',    '2025-04-11', 10, 1.0, 2),
('Prova P1 - Cálculo',   '2025-04-12', 10, 1.0, 3),
('Seminário - Adm',      '2025-04-20', 10, 1.0, 4),
('Prova P1 - Estatística','2025-04-25',10, 1.0, 5);

INSERT INTO nota (id_matricula, id_avaliacao, nota_obtida) VALUES
(1, 1, 8.5), (1, 2, 9.0),
(2, 3, 7.0),
(3, 1, 4.0), (3, 2, 5.5),
(4, 4, 6.0),
(5, 4, 9.5),
(6, 5, 8.0),
(7, 1, 7.5), (7, 2, 8.0),
(8, 6, 6.5);


UPDATE matricula SET situacao = 'Aprovado', frequencia_final = 90.0 WHERE id_matricula = 4;
UPDATE nota      SET nota_obtida = 6.0 WHERE id_matricula = 3 AND id_avaliacao = 2;      -- revisão de nota
UPDATE professor SET titulacao = 'Doutor' WHERE id_professor = 3;                          -- concluiu doutorado
UPDATE estudante SET email = 'pedro.alves@uni.edu', telefone = '(17) 99999-0001' WHERE id_estudante = 1;
UPDATE turma     SET sala = 'L4', qtd_maxima_alunos = 45 WHERE id_turma = 1;


DELETE FROM nota WHERE id_matricula = 8;                     
DELETE FROM matricula WHERE id_matricula = 8;                
DELETE FROM avaliacao WHERE id_avaliacao = 5;                 
DELETE FROM curso_disciplina WHERE id_curso = 5 AND id_disciplina = 2;    


SELECT * FROM curso            
SELECT * FROM estudante        
SELECT * FROM professor        
SELECT * FROM disciplina       
SELECT * FROM curso_disciplina 
SELECT * FROM turma          
SELECT * FROM matricula        
SELECT * FROM avaliacao        
SELECT * FROM nota             

--------------------------------------------------------

REDE SOCIAL

CREATE TABLE usuario (
    id_usuario       SERIAL PRIMARY KEY,
    nome             VARCHAR(100) NOT NULL,
    nome_usuario     VARCHAR(30)  NOT NULL UNIQUE,
    email            VARCHAR(100) NOT NULL UNIQUE,
    senha            VARCHAR(255) NOT NULL,               
    data_nascimento  DATE NOT NULL,
    biografia        VARCHAR(300),
    data_cadastro    DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE publicacao (
    id_publicacao  SERIAL PRIMARY KEY,
    conteudo       TEXT NOT NULL,
    data           DATE NOT NULL,
    horario        TIME NOT NULL,
    tipo_midia     VARCHAR(10) NOT NULL DEFAULT 'Texto' CHECK (tipo_midia IN ('Texto','Foto','Vídeo','Áudio')),
    localizacao    VARCHAR(100),                          
    id_usuario     INT NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuario (id_usuario) ON DELETE CASCADE
);

CREATE TABLE comentario (
    id_comentario  SERIAL PRIMARY KEY,
    texto          VARCHAR(500) NOT NULL,
    data           DATE NOT NULL,
    horario        TIME NOT NULL,
    id_publicacao  INT NOT NULL,
    id_usuario     INT NOT NULL,
    FOREIGN KEY (id_publicacao) REFERENCES publicacao (id_publicacao) ON DELETE CASCADE,
    FOREIGN KEY (id_usuario)    REFERENCES usuario (id_usuario)       ON DELETE CASCADE
);

-- Associativa N:N usuário x publicação
CREATE TABLE curtida (
    id_usuario     INT NOT NULL,
    id_publicacao  INT NOT NULL,
    data           DATE NOT NULL,
    horario        TIME NOT NULL,
    PRIMARY KEY (id_usuario, id_publicacao),
    FOREIGN KEY (id_usuario)    REFERENCES usuario (id_usuario)       ON DELETE CASCADE,
    FOREIGN KEY (id_publicacao) REFERENCES publicacao (id_publicacao) ON DELETE CASCADE
);

CREATE TABLE solicitacao_amizade (
    id_solicitacao  SERIAL PRIMARY KEY,
    id_remetente    INT NOT NULL,
    id_destinatario INT NOT NULL,
    data_envio      DATE NOT NULL,
    situacao        VARCHAR(10) NOT NULL DEFAULT 'Pendente' CHECK (situacao IN ('Pendente','Aceita','Recusada')),
    data_resposta   DATE,
    CHECK (id_remetente <> id_destinatario),
    CHECK (data_resposta IS NULL OR data_resposta >= data_envio),
    CHECK ((situacao = 'Pendente' AND data_resposta IS NULL) OR (situacao <> 'Pendente' AND data_resposta IS NOT NULL)),
    FOREIGN KEY (id_remetente)    REFERENCES usuario (id_usuario) ON DELETE CASCADE,
    FOREIGN KEY (id_destinatario) REFERENCES usuario (id_usuario) ON DELETE CASCADE
);


INSERT INTO usuario (nome, nome_usuario, email, senha, data_nascimento, biografia, data_cadastro) VALUES
('Amanda Luz',     'amandaluz',   'amanda@email.com',  'hash1', '1999-01-10', 'Amo viajar e fotografar',  '2024-01-05'),
('Bruno Carvalho', 'brunoc',      'brunoc@email.com',  'hash2', '1995-06-22', 'Dev e gamer',              '2024-01-10'),
('Carol Mendes',   'carolm',      'carol@email.com',   'hash3', '2001-09-09', 'Estudante de design',      '2024-02-01'),
('Diego Pires',    'diegop',      'diego@email.com',   'hash4', '1992-03-30', 'Músico nas horas vagas',   '2024-02-15'),
('Elena Rocha',    'elenar',      'elena@email.com',   'hash5', '1998-12-12', NULL,                       '2024-03-01');

INSERT INTO publicacao (conteudo, data, horario, tipo_midia, localizacao, id_usuario) VALUES
('Pôr do sol incrível hoje!',        '2025-08-01', '18:30', 'Foto',   'Fernandópolis, SP', 1),
('Finalmente terminei meu projeto!', '2025-08-01', '21:10', 'Texto',  NULL,                2),
('Novo clipe no ar',                 '2025-08-02', '10:00', 'Vídeo',  'São Paulo, SP',     4),
('Estudando para a prova de BD',     '2025-08-02', '14:45', 'Texto',  NULL,                3),
('Café da manhã perfeito',           '2025-08-03', '08:15', 'Foto',   NULL,                1),
('Alguém indica um bom filme?',      '2025-08-03', '20:00', 'Texto',  NULL,                5);

INSERT INTO comentario (texto, data, horario, id_publicacao, id_usuario) VALUES
('Que lindo!',                     '2025-08-01', '18:45', 1, 2),
('Qual foi o local?',              '2025-08-01', '19:00', 1, 3),
('Parabéns! ',                   '2025-08-01', '21:30', 2, 1),
('Bom demais, Diego!',             '2025-08-02', '10:20', 3, 2),
('Boa sorte na prova!',            '2025-08-02', '15:00', 4, 1),
('Recomendo "Interestelar"',       '2025-08-03', '20:30', 6, 2);

INSERT INTO curtida (id_usuario, id_publicacao, data, horario) VALUES
(2, 1, '2025-08-01', '18:40'), (3, 1, '2025-08-01', '18:50'), (4, 1, '2025-08-01', '19:10'),
(1, 2, '2025-08-01', '21:20'), (3, 2, '2025-08-01', '22:00'),
(1, 3, '2025-08-02', '10:30'), (2, 3, '2025-08-02', '10:15'),
(1, 4, '2025-08-02', '14:50'),
(2, 5, '2025-08-03', '09:00'),
(3, 6, '2025-08-03', '20:10');

INSERT INTO solicitacao_amizade (id_remetente, id_destinatario, data_envio, situacao, data_resposta) VALUES
(1, 2, '2025-01-10', 'Aceita',   '2025-01-11'),
(1, 3, '2025-01-12', 'Aceita',   '2025-01-12'),
(2, 4, '2025-02-01', 'Aceita',   '2025-02-03'),
(3, 5, '2025-02-10', 'Pendente', NULL),
(4, 5, '2025-03-05', 'Recusada', '2025-03-06'),
(5, 1, '2025-04-01', 'Pendente', NULL);


UPDATE usuario SET biografia = 'Dev, gamer e cafeinado ☕' WHERE id_usuario = 2;
UPDATE usuario SET biografia = 'Nova por aqui! Amo cinema 🎬' WHERE id_usuario = 5;
UPDATE solicitacao_amizade SET situacao = 'Aceita', data_resposta = '2025-08-04' WHERE id_solicitacao = 4;
UPDATE solicitacao_amizade SET situacao = 'Recusada', data_resposta = '2025-08-04' WHERE id_solicitacao = 6;
UPDATE publicacao SET conteudo = 'Pôr do sol incrível hoje! (editado)' WHERE id_publicacao = 1;

DELETE FROM curtida WHERE id_usuario = 4 AND id_publicacao = 1;      
DELETE FROM comentario WHERE id_comentario = 2;                    
DELETE FROM publicacao WHERE id_publicacao = 6;                      
DELETE FROM solicitacao_amizade WHERE situacao = 'Recusada';        
DELETE FROM usuario WHERE id_usuario = 5;                            



SELECT * FROM usuario            
SELECT * FROM publicacao          
SELECT * FROM comentario          
SELECT * FROM curtida             
SELECT * FROM solicitacao_amizade 



--------------------------------------------------

EVENTOS


CREATE TABLE evento (
    id_evento     SERIAL PRIMARY KEY,
    nome          VARCHAR(120) NOT NULL,
    descricao     TEXT,
    data_inicial  DATE NOT NULL,
    data_final    DATE NOT NULL,
    cidade        VARCHAR(60)  NOT NULL,
    endereco      VARCHAR(200) NOT NULL,
    CHECK (data_final >= data_inicial)
);

CREATE TABLE participante (
    id_participante       SERIAL PRIMARY KEY,
    nome                  VARCHAR(100) NOT NULL,
    cpf                   CHAR(11)     NOT NULL UNIQUE,
    email                 VARCHAR(100) NOT NULL UNIQUE,
    telefone              VARCHAR(20),
    instituicao_origem    VARCHAR(100)
);

CREATE TABLE palestrante (
    id_palestrante  SERIAL PRIMARY KEY,
    nome            VARCHAR(100) NOT NULL,
    cpf             CHAR(11)     NOT NULL UNIQUE,
    formacao        VARCHAR(100),
    mini_curriculo  TEXT,
    email           VARCHAR(100) UNIQUE,
    telefone        VARCHAR(20)
);

CREATE TABLE atividade (
    id_atividade         SERIAL PRIMARY KEY,
    titulo               VARCHAR(150) NOT NULL,
    descricao            TEXT,
    tipo                 VARCHAR(20) NOT NULL CHECK (tipo IN ('Palestra','Workshop','Mesa-redonda','Minicurso','Painel')),
    data                 DATE NOT NULL,
    horario_inicial      TIME NOT NULL,
    horario_final        TIME NOT NULL,
    sala                 VARCHAR(30),
    limite_participantes INT NOT NULL CHECK (limite_participantes > 0),
    id_evento            INT NOT NULL,
    CHECK (horario_final > horario_inicial),
    FOREIGN KEY (id_evento) REFERENCES evento (id_evento) ON DELETE CASCADE
);

-- Associativa N:N atividade x palestrante
CREATE TABLE atividade_palestrante (
    id_atividade    INT NOT NULL,
    id_palestrante  INT NOT NULL,
    PRIMARY KEY (id_atividade, id_palestrante),
    FOREIGN KEY (id_atividade)   REFERENCES atividade (id_atividade)     ON DELETE CASCADE,
    FOREIGN KEY (id_palestrante) REFERENCES palestrante (id_palestrante) ON DELETE RESTRICT
);

CREATE TABLE inscricao (
    id_inscricao     SERIAL PRIMARY KEY,
    data             DATE NOT NULL,
    situacao         VARCHAR(15) NOT NULL DEFAULT 'Pendente'
                     CHECK (situacao IN ('Pendente','Confirmada','Cancelada')),
    valor_pago       NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (valor_pago >= 0),
    id_participante  INT NOT NULL,
    id_evento        INT NOT NULL,
    UNIQUE (id_participante, id_evento),
    FOREIGN KEY (id_participante) REFERENCES participante (id_participante) ON DELETE RESTRICT,
    FOREIGN KEY (id_evento)       REFERENCES evento (id_evento)             ON DELETE RESTRICT
);

CREATE TABLE presenca (
    id_inscricao    INT NOT NULL,
    id_atividade    INT NOT NULL,
    data            DATE NOT NULL,
    horario_entrada TIME,
    situacao        VARCHAR(10) NOT NULL DEFAULT 'Presente' CHECK (situacao IN ('Presente','Ausente','Atrasado')),
    PRIMARY KEY (id_inscricao, id_atividade),
    FOREIGN KEY (id_inscricao) REFERENCES inscricao (id_inscricao) ON DELETE CASCADE,
    FOREIGN KEY (id_atividade) REFERENCES atividade (id_atividade) ON DELETE CASCADE
);

INSERT INTO evento (nome, descricao, data_inicial, data_final, cidade, endereco) VALUES
('Congresso de Tecnologia 2025', 'Congresso anual de TI',          '2025-09-10', '2025-09-12', 'São Paulo',       'Av. das Nações, 1000'),
('Semana de Saúde e Bem-estar',  'Palestras sobre saúde',          '2025-10-05', '2025-10-07', 'Rio de Janeiro',  'Rua do Centro, 50'),
('Fórum de Educação',            'Debates sobre ensino',           '2025-11-12', '2025-11-13', 'Belo Horizonte',  'Praça da Liberdade, 10'),
('Feira de Startups',            'Encontro de empreendedores',     '2025-08-20', '2025-08-21', 'Curitiba',        'Rua XV, 300'),
('Simpósio de Engenharia',       'Simpósio de engenharia civil',   '2025-12-02', '2025-12-04', 'Fernandópolis',   'Av. Universitária, 80');

INSERT INTO participante (nome, cpf, email, telefone, instituicao_origem) VALUES
('Rodrigo Santana', '15000000001', 'rodrigo@email.com',  '(11) 99800-0001', 'USP'),
('Vanessa Lima',    '15000000002', 'vanessa@email.com',  '(21) 99800-0002', 'UFRJ'),
('Thiago Borges',   '15000000003', 'thiago@email.com',   '(31) 99800-0003', 'UFMG'),
('Priscila Neves',  '15000000004', 'priscila@email.com', '(41) 99800-0004', 'UFPR'),
('Gabriel Teles',   '15000000005', 'gabriel@email.com',  '(17) 99800-0005', 'UNIFEV');

INSERT INTO palestrante (nome, cpf, formacao, mini_curriculo, email, telefone) VALUES
('Dr. Alexandre Moura', '16000000001', 'Doutor em Computação',   '20 anos de experiência em IA',        'alexandre@palestra.com', '(11) 98800-0001'),
('Dra. Beatriz Campos', '16000000002', 'Doutora em Medicina',    'Especialista em saúde preventiva',    'beatriz@palestra.com',   '(21) 98800-0002'),
('Prof. Cláudio Dantas','16000000003', 'Mestre em Educação',     'Autor de livros sobre pedagogia',     'claudio@palestra.com',   '(31) 98800-0003'),
('Eng. Daniela Ferraz', '16000000004', 'Engenheira Civil',       'Consultora de grandes obras',         'daniela@palestra.com',   '(17) 98800-0004'),
('Fábio Quintino',      '16000000005', 'Empreendedor',           'Fundador de 3 startups',              'fabio@palestra.com',     '(41) 98800-0005');

INSERT INTO atividade (titulo, descricao, tipo, data, horario_inicial, horario_final, sala, limite_participantes, id_evento) VALUES
('IA Generativa na Prática',       'Visão geral e casos de uso',   'Palestra',     '2025-09-10', '09:00', '10:30', 'Auditório A', 200, 1),
('Workshop de Segurança Digital',  'Boas práticas e ferramentas',  'Workshop',     '2025-09-11', '14:00', '17:00', 'Sala 3',       40, 1),
('Alimentação e Longevidade',      'Hábitos saudáveis',            'Palestra',     '2025-10-05', '10:00', '11:30', 'Sala 1',      100, 2),
('Metodologias Ativas',            'Novas formas de ensinar',      'Mesa-redonda', '2025-11-12', '15:00', '16:30', 'Sala B',       60, 3),
('Como Captar Investimento',       'Pitch e valuation',            'Painel',       '2025-08-20', '11:00', '12:30', 'Palco Principal',150, 4),
('Estruturas em Concreto',         'Tendências e normas',          'Minicurso',    '2025-12-03', '08:30', '12:00', 'Lab 2',        30, 5);


INSERT INTO atividade_palestrante (id_atividade, id_palestrante) VALUES
(1, 1), (2, 1), (2, 5),
(3, 2),
(4, 3), (4, 2),
(5, 5), (5, 1),
(6, 4);

INSERT INTO inscricao (data, situacao, valor_pago, id_participante, id_evento) VALUES
('2025-08-01', 'Confirmada', 350.00, 1, 1),
('2025-08-02', 'Confirmada', 350.00, 2, 1),
('2025-09-01', 'Confirmada', 200.00, 2, 2),
('2025-09-05', 'Pendente',     0.00, 3, 2),
('2025-10-01', 'Confirmada', 150.00, 3, 3),
('2025-07-20', 'Confirmada', 100.00, 4, 4),
('2025-11-01', 'Pendente',     0.00, 5, 5),
('2025-07-25', 'Confirmada', 100.00, 1, 4);

INSERT INTO presenca (id_inscricao, id_atividade, data, horario_entrada, situacao) VALUES
(1, 1, '2025-09-10', '08:55', 'Presente'),
(2, 1, '2025-09-10', '09:20', 'Atrasado'),
(1, 2, '2025-09-11', '14:00', 'Presente'),
(2, 2, '2025-09-11', NULL,    'Ausente'),
(3, 3, '2025-10-05', '09:58', 'Presente'),
(5, 4, '2025-11-12', '15:00', 'Presente'),
(6, 5, '2025-08-20', '11:05', 'Presente'),
(8, 5, '2025-08-20', '11:00', 'Presente');

UPDATE inscricao SET situacao = 'Confirmada', valor_pago = 200.00 WHERE id_inscricao = 4;
UPDATE inscricao SET situacao = 'Cancelada' WHERE id_inscricao = 7;
UPDATE atividade SET sala = 'Auditório B', limite_participantes = 250 WHERE id_atividade = 1;
UPDATE presenca  SET situacao = 'Presente', horario_entrada = '14:10' WHERE id_inscricao = 2 AND id_atividade = 2;
UPDATE palestrante SET mini_curriculo = '25 anos de experiência em IA e segurança' WHERE id_palestrante = 1;


DELETE FROM presenca WHERE id_inscricao = 8 AND id_atividade = 5;          
DELETE FROM atividade_palestrante WHERE id_atividade = 4 AND id_palestrante = 2;
DELETE FROM inscricao WHERE id_inscricao = 7;                               
DELETE FROM atividade WHERE id_atividade = 6;                               
DELETE FROM participante WHERE id_participante = 5;                         

SELECT * FROM evento                
SELECT * FROM participante          
SELECT * FROM palestrante           
SELECT * FROM atividade             
SELECT * FROM atividade_palestrante
SELECT * FROM inscricao             
SELECT * FROM presenca             




