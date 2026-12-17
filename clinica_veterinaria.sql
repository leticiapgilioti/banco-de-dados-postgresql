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


SELECT * FROM responsavel ORDER BY 
SELECT * FROM animal      ORDER BY 
SELECT * FROM veterinario ORDER BY 
SELECT * FROM atendimento ORDER BY 
SELECT * FROM medicamento ORDER BY 
SELECT * FROM prescricao  ORDER BY 

