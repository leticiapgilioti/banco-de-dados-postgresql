CREATE TABLE aluno (
    id_aluno         SERIAL PRIMARY KEY,
    nome             VARCHAR(100) NOT NULL,
    cpf              CHAR(11)     NOT NULL UNIQUE,
    data_nascimento  DATE         NOT NULL,
    telefone         VARCHAR(20),
    email            VARCHAR(100) UNIQUE,
    data_cadastro    DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE plano (
    id_plano        SERIAL PRIMARY KEY,
    nome            VARCHAR(50) NOT NULL UNIQUE,
    descricao       VARCHAR(200),
    valor_mensal    NUMERIC(10,2) NOT NULL CHECK (valor_mensal >= 0),
    duracao_meses   INT NOT NULL CHECK (duracao_meses > 0)
);

CREATE TABLE contrato (
    id_contrato      SERIAL PRIMARY KEY,
    data_inicio      DATE NOT NULL,
    data_termino     DATE NOT NULL,
    situacao         VARCHAR(12) NOT NULL DEFAULT 'Ativo' CHECK (situacao IN ('Ativo','Encerrado','Cancelado','Suspenso')),
    valor_negociado  NUMERIC(10,2) NOT NULL CHECK (valor_negociado >= 0),
    id_aluno         INT NOT NULL,
    id_plano         INT NOT NULL,
    CHECK (data_termino > data_inicio),
    FOREIGN KEY (id_aluno) REFERENCES aluno (id_aluno) ON DELETE RESTRICT,
    FOREIGN KEY (id_plano) REFERENCES plano (id_plano) ON DELETE RESTRICT
);

CREATE TABLE instrutor (
    id_instrutor  SERIAL PRIMARY KEY,
    nome          VARCHAR(100) NOT NULL,
    cpf           CHAR(11)     NOT NULL UNIQUE,
    cref          VARCHAR(15)  NOT NULL UNIQUE,
    telefone      VARCHAR(20),
    especialidade VARCHAR(60)
);

CREATE TABLE aula (
    id_aula               SERIAL PRIMARY KEY,
    nome                  VARCHAR(60) NOT NULL,
    descricao             VARCHAR(200),
    dia_semana            VARCHAR(10) NOT NULL CHECK (dia_semana IN ('Segunda','Terça','Quarta','Quinta','Sexta','Sábado','Domingo')),
    horario               TIME NOT NULL,
    duracao_minutos       INT  NOT NULL CHECK (duracao_minutos > 0),
    limite_participantes  INT  NOT NULL CHECK (limite_participantes > 0),
    id_instrutor          INT  NOT NULL,
    FOREIGN KEY (id_instrutor) REFERENCES instrutor (id_instrutor) ON DELETE RESTRICT
);

-- Associativa N:N aluno x aula
CREATE TABLE reserva_aula (
    id_reserva  SERIAL PRIMARY KEY,
    id_aluno    INT NOT NULL,
    id_aula     INT NOT NULL,
    data        DATE NOT NULL,
    situacao    VARCHAR(12) NOT NULL DEFAULT 'Reservada' CHECK (situacao IN ('Reservada','Cancelada','Realizada')),
    presenca    BOOLEAN,
    UNIQUE (id_aluno, id_aula, data),
    FOREIGN KEY (id_aluno) REFERENCES aluno (id_aluno) ON DELETE CASCADE,
    FOREIGN KEY (id_aula)  REFERENCES aula (id_aula)   ON DELETE CASCADE
);

CREATE TABLE avaliacao_fisica (
    id_avaliacao          SERIAL PRIMARY KEY,
    data                  DATE NOT NULL,
    peso                  NUMERIC(5,2) NOT NULL CHECK (peso > 0),
    altura                NUMERIC(3,2) NOT NULL,
    percentual_gordura    NUMERIC(4,1) CHECK (percentual_gordura BETWEEN 0 AND 100),
    circunferencia_abdominal NUMERIC(5,1) CHECK (circunferencia_abdominal > 0),
    observacoes           VARCHAR(300),
    id_aluno              INT NOT NULL,
    id_instrutor          INT NOT NULL,
    FOREIGN KEY (id_aluno)     REFERENCES aluno (id_aluno)         ON DELETE CASCADE,
    FOREIGN KEY (id_instrutor) REFERENCES instrutor (id_instrutor) ON DELETE RESTRICT
);


INSERT INTO aluno (nome, cpf, data_nascimento, telefone, email, data_cadastro) VALUES
('Fernanda Lopes',  '19000000001', '1996-02-14', '(17) 99010-0001', 'fernanda@email.com', '2025-01-10'),
('Gabriel Moura',   '19000000002', '1990-07-30', '(17) 99010-0002', 'gabriel@email.com',  '2025-01-15'),
('Heloísa Prado',   '19000000003', '2000-11-11', '(17) 99010-0003', 'heloisa@email.com',  '2025-02-01'),
('Igor Santana',    '19000000004', '1985-05-05', '(17) 99010-0004', 'igor@email.com',     '2025-02-20'),
('Juliana Matos',   '19000000005', '1999-09-09', '(17) 99010-0005', 'juliana@email.com',  '2025-03-05');

INSERT INTO plano (nome, descricao, valor_mensal, duracao_meses) VALUES
('Mensal',     'Acesso livre à musculação',            120.00, 1),
('Trimestral', 'Musculação + aulas coletivas',         110.00, 3),
('Semestral',  'Musculação + aulas + avaliação',       100.00, 6),
('Anual',      'Todos os serviços',                     90.00, 12),
('Premium',    'Anual com personal 2x por semana',     250.00, 12);

INSERT INTO contrato (data_inicio, data_termino, situacao, valor_negociado, id_aluno, id_plano) VALUES
('2025-01-10', '2025-02-10', 'Encerrado', 120.00, 1, 1),
('2025-02-10', '2025-08-10', 'Ativo',     600.00, 1, 3),
('2025-01-15', '2026-01-15', 'Ativo',    1080.00, 2, 4),
('2025-02-01', '2025-05-01', 'Encerrado', 330.00, 3, 2),
('2025-02-20', '2026-02-20', 'Ativo',    3000.00, 4, 5),
('2025-03-05', '2025-04-05', 'Cancelado', 120.00, 5, 1);

INSERT INTO instrutor (nome, cpf, cref, telefone, especialidade) VALUES
('Marcelo Teixeira', '21000000001', '000111-G/SP', '(17) 98010-0001', 'Musculação'),
('Natália Vieira',   '21000000002', '000222-G/SP', '(17) 98010-0002', 'Yoga e Pilates'),
('Otávio Ramos',     '21000000003', '000333-G/SP', '(17) 98010-0003', 'Spinning'),
('Paula Andrade',    '21000000004', '000444-G/SP', '(17) 98010-0004', 'Funcional'),
('Rogério Faria',    '21000000005', '000555-G/SP', '(17) 98010-0005', 'Avaliação física');

INSERT INTO aula (nome, descricao, dia_semana, horario, duracao_minutos, limite_participantes, id_instrutor) VALUES
('Yoga',      'Alongamento e respiração',   'Segunda', '07:00', 60, 15, 2),
('Spinning',  'Ciclismo indoor',            'Terça',   '18:30', 45, 20, 3),
('Funcional', 'Treino em circuito',         'Quarta',  '19:00', 50, 25, 4),
('Pilates',   'Fortalecimento do core',     'Quinta',  '08:00', 50, 12, 2),
('Spinning Turbo','Spinning de alta intensidade','Sexta','18:00', 40, 20, 3);

INSERT INTO reserva_aula (id_aluno, id_aula, data, situacao, presenca) VALUES
(1, 1, '2025-08-04', 'Realizada', TRUE),
(1, 2, '2025-08-05', 'Realizada', TRUE),
(2, 2, '2025-08-05', 'Realizada', FALSE),
(2, 3, '2025-08-06', 'Realizada', TRUE),
(3, 4, '2025-08-07', 'Reservada', NULL),
(4, 3, '2025-08-06', 'Realizada', TRUE),
(4, 5, '2025-08-08', 'Reservada', NULL),
(5, 1, '2025-08-11', 'Cancelada', NULL);

INSERT INTO avaliacao_fisica (data, peso, altura, percentual_gordura, circunferencia_abdominal, observacoes, id_aluno, id_instrutor) VALUES
('2025-02-10', 68.50, 1.65, 28.0, 82.0, 'Avaliação inicial',            1, 5),
('2025-05-10', 65.80, 1.65, 25.5, 78.0, 'Boa evolução',                 1, 5),
('2025-01-15', 85.20, 1.78, 22.0, 92.0, 'Foco em hipertrofia',          2, 5),
('2025-02-20', 95.00, 1.80, 30.5,104.0, 'Recomendado acompanhamento',   4, 5),
('2025-02-01', 58.00, 1.60, 24.0, 70.0, NULL,                           3, 5);

UPDATE contrato SET situacao = 'Encerrado' WHERE data_termino < '2025-08-11' AND situacao = 'Ativo';
UPDATE plano    SET valor_mensal = valor_mensal * 1.05 WHERE id_plano IN (1, 2);
UPDATE aula     SET horario = '19:30', limite_participantes = 30 WHERE id_aula = 3;
UPDATE reserva_aula SET presenca = TRUE, situacao = 'Realizada' WHERE id_aluno = 3 AND id_aula = 4;
UPDATE aluno    SET telefone = '(17) 97777-0002' WHERE id_aluno = 2;


DELETE FROM reserva_aula WHERE situacao = 'Cancelada';                    
DELETE FROM avaliacao_fisica WHERE id_aluno = 3;                           
DELETE FROM aula WHERE id_aula = 5;                                        
DELETE FROM contrato WHERE id_aluno = 5;                                   
DELETE FROM aluno WHERE id_aluno = 5;                                      

SELECT * FROM aluno            
SELECT * FROM plano            
SELECT * FROM contrato         
SELECT * FROM instrutor        
SELECT * FROM aula             
SELECT * FROM reserva_aula     
SELECT * FROM avaliacao_fisica 

