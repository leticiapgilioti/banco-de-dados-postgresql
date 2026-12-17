DER POSTGRE PT 2

HOSPITAL

CREATE TABLE paciente (
    id_paciente      SERIAL PRIMARY KEY,
    nome             VARCHAR(100) NOT NULL,
    cpf              CHAR(11)     NOT NULL UNIQUE,
    data_nascimento  DATE         NOT NULL,
    sexo             CHAR(1)      NOT NULL CHECK (sexo IN ('M','F')),
    telefone         VARCHAR(20),
    tipo_sanguineo   VARCHAR(3)   CHECK (tipo_sanguineo IN ('A+','A-','B+','B-','AB+','AB-','O+','O-')),
    endereco         VARCHAR(200)
);

CREATE TABLE medico (
    id_medico      SERIAL PRIMARY KEY,
    nome           VARCHAR(100) NOT NULL,
    cpf            CHAR(11)     NOT NULL UNIQUE,
    crm            VARCHAR(15)  NOT NULL UNIQUE,
    especialidade  VARCHAR(60)  NOT NULL,
    telefone       VARCHAR(20),
    email          VARCHAR(100) UNIQUE
);

CREATE TABLE quarto (
    id_quarto    SERIAL PRIMARY KEY,
    numero       INT NOT NULL UNIQUE,
    andar        INT NOT NULL CHECK (andar >= 0),
    tipo         VARCHAR(20) NOT NULL CHECK (tipo IN ('Enfermaria','Apartamento','UTI','Semi-intensivo')),
    qtd_leitos   INT NOT NULL CHECK (qtd_leitos > 0)
);

CREATE TABLE internacao (
    id_internacao        SERIAL PRIMARY KEY,
    data_entrada         DATE NOT NULL,
    data_alta            DATE,
    motivo               VARCHAR(200) NOT NULL,
    diagnostico_inicial  VARCHAR(300),
    situacao             VARCHAR(15) NOT NULL DEFAULT 'Internado'
                         CHECK (situacao IN ('Internado','Alta','Transferido','Óbito')),
    id_paciente          INT NOT NULL,
    id_medico            INT NOT NULL,     
    id_quarto            INT NOT NULL,
    CHECK (data_alta IS NULL OR data_alta >= data_entrada),
    FOREIGN KEY (id_paciente) REFERENCES paciente (id_paciente) ON DELETE RESTRICT,
    FOREIGN KEY (id_medico)   REFERENCES medico (id_medico)     ON DELETE RESTRICT,
    FOREIGN KEY (id_quarto)   REFERENCES quarto (id_quarto)     ON DELETE RESTRICT
);

CREATE TABLE exame (
    id_exame          SERIAL PRIMARY KEY,
    nome              VARCHAR(100) NOT NULL UNIQUE,
    descricao         VARCHAR(300),
    valor_referencia  VARCHAR(100),
    tipo              VARCHAR(30) NOT NULL
);

-- Associativa N:N internação x exame 
CREATE TABLE exame_solicitado (
    id_solicitacao    SERIAL PRIMARY KEY,
    id_internacao     INT NOT NULL,
    id_exame          INT NOT NULL,
    data_solicitacao  DATE NOT NULL,
    data_realizacao   DATE,
    resultado         VARCHAR(300),
    observacoes       VARCHAR(300),
    CHECK (data_realizacao IS NULL OR data_realizacao >= data_solicitacao),
    FOREIGN KEY (id_internacao) REFERENCES internacao (id_internacao) ON DELETE CASCADE,
    FOREIGN KEY (id_exame)      REFERENCES exame (id_exame)           ON DELETE RESTRICT
);

CREATE TABLE medicamento (
    id_medicamento  SERIAL PRIMARY KEY,
    nome            VARCHAR(100) NOT NULL,
    fabricante      VARCHAR(100) NOT NULL,
    apresentacao    VARCHAR(60)  NOT NULL
);

-- Associativa N:N internação x medicamento
CREATE TABLE prescricao (
    id_prescricao   SERIAL PRIMARY KEY,
    id_internacao   INT NOT NULL,
    id_medicamento  INT NOT NULL,
    dosagem         VARCHAR(50) NOT NULL,
    frequencia      VARCHAR(50) NOT NULL,
    data_inicio     DATE NOT NULL,
    data_termino    DATE,
    CHECK (data_termino IS NULL OR data_termino >= data_inicio),
    FOREIGN KEY (id_internacao)  REFERENCES internacao (id_internacao)  ON DELETE CASCADE,
    FOREIGN KEY (id_medicamento) REFERENCES medicamento (id_medicamento) ON DELETE RESTRICT
);


INSERT INTO paciente (nome, cpf, data_nascimento, sexo, telefone, tipo_sanguineo, endereco) VALUES
('Antônia Ribeiro',  '17000000001', '1950-04-12', 'F', '(17) 99900-0001', 'O+',  'Rua das Rosas, 10'),
('Benedito Alves',   '17000000002', '1945-08-30', 'M', '(17) 99900-0002', 'A+',  'Av. Central, 200'),
('Cláudia Ferraz',   '17000000003', '1985-01-17', 'F', '(17) 99900-0003', 'B-',  'Rua Nova, 33'),
('Domingos Silveira','17000000004', '1972-11-05', 'M', '(17) 99900-0004', 'AB+', 'Rua Alta, 90'),
('Esmeralda Cunha',  '17000000005', '2000-06-21', 'F', '(17) 99900-0005', 'O-',  'Rua Baixa, 15');

INSERT INTO medico (nome, cpf, crm, especialidade, telefone, email) VALUES
('Dr. Gustavo Prates',  '18000000001', 'CRM-SP 11111', 'Cardiologia',     '(17) 98900-0001', 'gustavo@hosp.com'),
('Dra. Helena Rangel',  '18000000002', 'CRM-SP 22222', 'Clínica Médica',  '(17) 98900-0002', 'helena@hosp.com'),
('Dr. Igor Barreto',    '18000000003', 'CRM-SP 33333', 'Ortopedia',       '(17) 98900-0003', 'igor@hosp.com'),
('Dra. Joana Medeiros', '18000000004', 'CRM-SP 44444', 'Pneumologia',     '(17) 98900-0004', 'joana@hosp.com'),
('Dr. Leandro Vaz',     '18000000005', 'CRM-SP 55555', 'Infectologia',    '(17) 98900-0005', 'leandro@hosp.com');

INSERT INTO quarto (numero, andar, tipo, qtd_leitos) VALUES
(101, 1, 'Enfermaria',     4),
(102, 1, 'Apartamento',    1),
(201, 2, 'UTI',            2),
(202, 2, 'Semi-intensivo', 2),
(301, 3, 'Apartamento',    1);

INSERT INTO internacao (data_entrada, data_alta, motivo, diagnostico_inicial, situacao, id_paciente, id_medico, id_quarto) VALUES
('2025-07-01', '2025-07-08', 'Dor torácica',            'Suspeita de infarto',  'Alta',      1, 1, 3),
('2025-07-10', NULL,         'Falta de ar',             'Pneumonia',            'Internado', 2, 4, 4),
('2025-07-15', '2025-07-20', 'Fratura no fêmur',        'Fratura exposta',      'Alta',      3, 3, 2),
('2025-07-25', NULL,         'Febre alta persistente',  'Possível dengue',      'Internado', 4, 5, 1),
('2025-08-01', NULL,         'Descompensação diabética','Hiperglicemia',        'Internado', 5, 2, 5),
('2025-08-02', NULL,         'Controle pós-infarto',    'Acompanhamento',       'Internado', 1, 1, 3);   

INSERT INTO exame (nome, descricao, valor_referencia, tipo) VALUES
('Hemograma completo',  'Contagem de células do sangue',     'Hemoglobina 12-16 g/dL',  'Laboratorial'),
('Glicemia em jejum',   'Dosagem de glicose',                '70 a 99 mg/dL',           'Laboratorial'),
('Raio-X de tórax',     'Imagem do tórax',                   'Sem alterações',          'Imagem'),
('Eletrocardiograma',   'Atividade elétrica do coração',     'Ritmo sinusal',           'Cardiológico'),
('Tomografia de crânio','Imagem do crânio',                  'Sem alterações',          'Imagem');

INSERT INTO exame_solicitado (id_internacao, id_exame, data_solicitacao, data_realizacao, resultado, observacoes) VALUES
(1, 4, '2025-07-01', '2025-07-01', 'Alterações isquêmicas',        'Encaminhar para cateterismo'),
(1, 1, '2025-07-01', '2025-07-02', 'Dentro da normalidade',         NULL),
(2, 3, '2025-07-10', '2025-07-10', 'Opacidade em base direita',     'Compatível com pneumonia'),
(2, 1, '2025-07-10', '2025-07-11', 'Leucocitose',                   NULL),
(3, 3, '2025-07-15', '2025-07-15', 'Fratura confirmada',            NULL),
(4, 1, '2025-07-25', '2025-07-26', 'Plaquetas baixas',              'Repetir em 24h'),
(4, 1, '2025-07-27', NULL,         NULL,                            'Aguardando coleta'),
(5, 2, '2025-08-01', '2025-08-01', '320 mg/dL',                     'Hiperglicemia severa');

INSERT INTO medicamento (nome, fabricante, apresentacao) VALUES
('Dipirona',       'EMS',     'Comprimido 500mg'),
('Insulina NPH',   'Novo Nordisk', 'Frasco 10ml'),
('Amoxicilina',    'Eurofarma', 'Cápsula 500mg'),
('AAS',            'Bayer',   'Comprimido 100mg'),
('Paracetamol',    'Neo Química', 'Comprimido 750mg');

INSERT INTO prescricao (id_internacao, id_medicamento, dosagem, frequencia, data_inicio, data_termino) VALUES
(1, 4, '100 mg', '1x ao dia',        '2025-07-01', '2025-07-08'),
(2, 3, '500 mg', 'a cada 8 horas',   '2025-07-10', '2025-07-17'),
(2, 5, '750 mg', 'se febre',         '2025-07-10', NULL),
(3, 1, '500 mg', 'a cada 6 horas',   '2025-07-15', '2025-07-20'),
(4, 5, '750 mg', 'a cada 8 horas',   '2025-07-25', NULL),
(5, 2, '10 UI',  '2x ao dia',        '2025-08-01', NULL),
(6, 4, '100 mg', '1x ao dia',        '2025-08-02', NULL);


UPDATE exame_solicitado SET data_realizacao = '2025-07-28', resultado = 'Plaquetas normalizadas', observacoes = 'Sem necessidade de repetir'
 WHERE id_solicitacao = 7;
UPDATE internacao SET situacao = 'Alta', data_alta = '2025-08-05' WHERE id_internacao = 4;
UPDATE prescricao SET data_termino = '2025-07-18' WHERE id_prescricao = 3;
UPDATE paciente   SET telefone = '(17) 98765-1234', endereco = 'Rua Nova, 500' WHERE id_paciente = 3;
UPDATE medico     SET especialidade = 'Cardiologia Intervencionista' WHERE id_medico = 1;

DELETE FROM prescricao WHERE id_prescricao = 7;               
DELETE FROM exame_solicitado WHERE id_solicitacao = 8;        
DELETE FROM internacao WHERE id_internacao = 6;               
DELETE FROM internacao WHERE id_internacao = 3;               
DELETE FROM medicamento WHERE id_medicamento NOT IN (SELECT id_medicamento FROM prescricao);  

SELECT * FROM paciente         
SELECT * FROM medico           
SELECT * FROM quarto           
SELECT * FROM internacao       
SELECT * FROM exame            
SELECT * FROM exame_solicitado 
SELECT * FROM medicamento      
SELECT * FROM prescricao       

-- Internações com paciente, médico e quarto
SELECT i.id_internacao, p.nome AS paciente, m.nome AS medico, q.numero AS quarto, i.situacao, i.data_entrada, i.data_alta
FROM internacao i
JOIN paciente p ON p.id_paciente = i.id_paciente
JOIN medico m   ON m.id_medico = i.id_medico
JOIN quarto q   ON q.id_quarto = i.id_quarto
ORDER BY i.id_internacao;

-- Exames e prescrições por internação
SELECT i.id_internacao, p.nome AS paciente, e.nome AS exame, es.resultado
FROM exame_solicitado es
JOIN internacao i ON i.id_internacao = es.id_internacao
JOIN paciente p   ON p.id_paciente = i.id_paciente
JOIN exame e      ON e.id_exame = es.id_exame
ORDER BY i.id_internacao;


-------------------------------------

ACADEMIA 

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

--------------------------------------

TRANSPORTADORA

CREATE TABLE cliente (
    id_cliente    SERIAL PRIMARY KEY,
    nome_razao    VARCHAR(120) NOT NULL,                        
    tipo_pessoa   CHAR(1) NOT NULL CHECK (tipo_pessoa IN ('F','J')),
    documento     VARCHAR(14) NOT NULL UNIQUE,                  
    telefone      VARCHAR(20),
    email         VARCHAR(100),
    endereco      VARCHAR(200) NOT NULL,
    CHECK ((tipo_pessoa = 'F' AND LENGTH(documento) = 11) OR (tipo_pessoa = 'J' AND LENGTH(documento) = 14))
);

CREATE TABLE veiculo (
    id_veiculo       SERIAL PRIMARY KEY,
    placa            CHAR(7) NOT NULL UNIQUE,
    marca            VARCHAR(40) NOT NULL,
    modelo           VARCHAR(60) NOT NULL,
    ano              INT NOT NULL CHECK (ano BETWEEN 1980 AND 2100),
    capacidade_carga NUMERIC(10,2) NOT NULL CHECK (capacidade_carga > 0)     
);

CREATE TABLE motorista (
    id_motorista   SERIAL PRIMARY KEY,
    nome           VARCHAR(100) NOT NULL,
    cpf            CHAR(11) NOT NULL UNIQUE,
    cnh            VARCHAR(11) NOT NULL UNIQUE,
    categoria_cnh  VARCHAR(2) NOT NULL CHECK (categoria_cnh IN ('B','C','D','E')),
    telefone       VARCHAR(20)
);

CREATE TABLE entrega (
    id_entrega          SERIAL PRIMARY KEY,
    codigo              VARCHAR(15) NOT NULL UNIQUE,
    data_solicitacao    DATE NOT NULL,
    data_coleta         DATE,
    previsao_entrega    DATE,
    data_real_entrega   DATE,
    situacao            VARCHAR(15) NOT NULL DEFAULT 'Solicitada'
                        CHECK (situacao IN ('Solicitada','Coletada','Em trânsito','Entregue','Cancelada')),
    valor_frete         NUMERIC(10,2) NOT NULL CHECK (valor_frete >= 0),
    id_cliente          INT NOT NULL,
    id_veiculo          INT,        -
    id_motorista        INT,
    CHECK (data_coleta IS NULL OR data_coleta >= data_solicitacao),
    CHECK (data_real_entrega IS NULL OR data_coleta IS NULL OR data_real_entrega >= data_coleta),
    FOREIGN KEY (id_cliente)   REFERENCES cliente (id_cliente)     ON DELETE RESTRICT,
    FOREIGN KEY (id_veiculo)   REFERENCES veiculo (id_veiculo)     ON DELETE SET NULL,
    FOREIGN KEY (id_motorista) REFERENCES motorista (id_motorista) ON DELETE SET NULL
);

CREATE TABLE volume (
    id_volume     SERIAL PRIMARY KEY,
    codigo        VARCHAR(20) NOT NULL UNIQUE,
    peso          NUMERIC(8,2) NOT NULL CHECK (peso > 0),
    altura        NUMERIC(6,2) NOT NULL CHECK (altura > 0),
    largura       NUMERIC(6,2) NOT NULL CHECK (largura > 0),
    comprimento   NUMERIC(6,2) NOT NULL CHECK (comprimento > 0),
    descricao_conteudo VARCHAR(200),
    id_entrega    INT NOT NULL,
    FOREIGN KEY (id_entrega) REFERENCES entrega (id_entrega) ON DELETE CASCADE
);

CREATE TABLE movimentacao (
    id_movimentacao  SERIAL PRIMARY KEY,
    data             DATE NOT NULL,
    horario          TIME NOT NULL,
    cidade           VARCHAR(60) NOT NULL,
    local            VARCHAR(100) NOT NULL,
    situacao         VARCHAR(30) NOT NULL,
    id_entrega       INT NOT NULL,
    FOREIGN KEY (id_entrega) REFERENCES entrega (id_entrega) ON DELETE CASCADE
);


INSERT INTO cliente (nome_razao, tipo_pessoa, documento, telefone, email, endereco) VALUES
('Comercial Alfa Ltda',   'J', '11222333000101', '(17) 3400-0001', 'contato@alfa.com',   'Av. Industrial, 1000 - Fernandópolis/SP'),
('Maria Aparecida Souza', 'F', '23000000001',    '(17) 99020-0002', 'maria@email.com',    'Rua das Flores, 20 - Votuporanga/SP'),
('Beta Distribuidora SA', 'J', '22333444000102', '(11) 3500-0003',  'vendas@beta.com',    'Rod. Anhanguera km 50 - Campinas/SP'),
('José Carlos Pereira',   'F', '23000000004',    '(21) 99020-0004', 'jose@email.com',     'Rua Central, 5 - Rio de Janeiro/RJ'),
('Gama Eletrônicos ME',   'J', '33444555000103', '(31) 3600-0005',  'gama@email.com',     'Av. Brasil, 700 - Belo Horizonte/MG');

INSERT INTO veiculo (placa, marca, modelo, ano, capacidade_carga) VALUES
('TRP1A11', 'Volvo',        'FH 540',     2020, 25000.00),
('TRP2B22', 'Mercedes-Benz','Accelo 1016',2019,  6000.00),
('TRP3C33', 'Iveco',        'Daily 35',   2021,  3500.00),
('TRP4D44', 'Scania',       'R450',       2018, 28000.00),
('TRP5E55', 'Fiat',         'Fiorino',    2022,   650.00);

INSERT INTO motorista (nome, cpf, cnh, categoria_cnh, telefone) VALUES
('Carlos Eduardo Lima', '24000000001', '12345678901', 'E', '(17) 98020-0001'),
('Wagner Souza',        '24000000002', '12345678902', 'D', '(17) 98020-0002'),
('Edson Martins',       '24000000003', '12345678903', 'C', '(17) 98020-0003'),
('Rubens Alves',        '24000000004', '12345678904', 'E', '(17) 98020-0004'),
('Marcos Vinícius',     '24000000005', '12345678905', 'B', '(17) 98020-0005');

INSERT INTO entrega (codigo, data_solicitacao, data_coleta, previsao_entrega, data_real_entrega, situacao, valor_frete, id_cliente, id_veiculo, id_motorista) VALUES
('ENT-0001', '2025-08-01', '2025-08-02', '2025-08-05', '2025-08-05', 'Entregue',    1200.00, 1, 1, 1),
('ENT-0002', '2025-08-02', '2025-08-03', '2025-08-07', NULL,         'Em trânsito',  450.00, 2, 3, 3),
('ENT-0003', '2025-08-03', '2025-08-04', '2025-08-08', NULL,         'Em trânsito',  980.00, 3, 2, 2),
('ENT-0004', '2025-08-04', NULL,         '2025-08-10', NULL,         'Solicitada',   300.00, 4, NULL, NULL),
('ENT-0005', '2025-08-05', '2025-08-06', '2025-08-12', NULL,         'Coletada',    1500.00, 5, 4, 4);


INSERT INTO volume (codigo, peso, altura, largura, comprimento, descricao_conteudo, id_entrega) VALUES
('VOL-0001', 120.00, 80.0, 60.0, 100.0, 'Peças industriais',        1),
('VOL-0002', 340.00, 90.0, 80.0, 120.0, 'Máquina de embalagem',     1),
('VOL-0003',  15.00, 40.0, 30.0,  50.0, 'Roupas',                    2),
('VOL-0004',  25.00, 50.0, 40.0,  60.0, 'Utensílios domésticos',     2),
('VOL-0005',  18.00, 30.0, 30.0,  30.0, 'Livros',                    2),
('VOL-0006', 210.00, 70.0, 70.0,  90.0, 'Equipamentos eletrônicos',  3),
('VOL-0007',  60.00, 50.0, 50.0,  80.0, 'Documentos e arquivos',     4),
('VOL-0008', 480.00,100.0, 90.0, 120.0, 'Componentes eletrônicos',   5),
('VOL-0009', 520.00,100.0, 90.0, 120.0, 'Componentes eletrônicos',   5);

INSERT INTO movimentacao (data, horario, cidade, local, situacao, id_entrega) VALUES
('2025-08-02', '09:00', 'Fernandópolis', 'Matriz',                  'Coletado',            1),
('2025-08-03', '14:30', 'Campinas',      'Centro de distribuição',  'Em trânsito',         1),
('2025-08-05', '10:15', 'São Paulo',     'Endereço do destinatário','Entregue',            1),
('2025-08-03', '08:00', 'Votuporanga',   'Agência local',           'Coletado',            2),
('2025-08-05', '16:40', 'Ribeirão Preto','Centro de distribuição',  'Em trânsito',         2),
('2025-08-04', '11:00', 'Campinas',      'Depósito do cliente',     'Coletado',            3),
('2025-08-06', '13:20', 'Belo Horizonte','Centro de distribuição',  'Em trânsito',         3),
('2025-08-06', '15:00', 'Belo Horizonte','Depósito do cliente',     'Coletado',            5);


UPDATE entrega SET situacao = 'Entregue', data_real_entrega = '2025-08-07' WHERE id_entrega = 2;
UPDATE entrega SET id_veiculo = 5, id_motorista = 5, data_coleta = '2025-08-09', situacao = 'Coletada' WHERE id_entrega = 4;   -- atribui veículo/motorista
UPDATE veiculo SET capacidade_carga = 3800.00 WHERE id_veiculo = 3;
UPDATE motorista SET telefone = '(17) 97020-0003' WHERE id_motorista = 3;
UPDATE movimentacao SET situacao = 'Entregue ao destinatário' WHERE id_entrega = 1 AND situacao = 'Entregue';


DELETE FROM movimentacao WHERE id_movimentacao = 8;      
DELETE FROM volume WHERE id_volume = 9;                  
DELETE FROM entrega WHERE id_entrega = 5;               
DELETE FROM motorista WHERE id_motorista = 4;            
DELETE FROM veiculo WHERE id_veiculo = 2;                


SELECT * FROM cliente      
SELECT * FROM veiculo      
SELECT * FROM motorista    
SELECT * FROM entrega      
SELECT * FROM volume       
SELECT * FROM movimentacao 


----------------------------------------------------

IMOBILIARIA


CREATE TABLE proprietario (
    id_proprietario  SERIAL PRIMARY KEY,
    nome             VARCHAR(100) NOT NULL,
    cpf              CHAR(11)     NOT NULL UNIQUE,
    telefone         VARCHAR(20),
    email            VARCHAR(100),
    endereco         VARCHAR(200)
);

CREATE TABLE imovel (
    id_imovel          SERIAL PRIMARY KEY,
    codigo             VARCHAR(10) NOT NULL UNIQUE,
    endereco           VARCHAR(200) NOT NULL,
    metragem           NUMERIC(8,2) NOT NULL CHECK (metragem > 0),
    qtd_quartos        INT NOT NULL DEFAULT 0 CHECK (qtd_quartos >= 0),
    qtd_banheiros      INT NOT NULL DEFAULT 1 CHECK (qtd_banheiros >= 0),
    qtd_vagas          INT NOT NULL DEFAULT 0 CHECK (qtd_vagas >= 0),
    valor              NUMERIC(12,2) NOT NULL CHECK (valor > 0),
    situacao           VARCHAR(15) NOT NULL DEFAULT 'Disponível'
                       CHECK (situacao IN ('Disponível','Alugado','Vendido','Reservado','Indisponível'))
);

-- Associativa
CREATE TABLE imovel_proprietario (
    id_imovel        INT NOT NULL,
    id_proprietario  INT NOT NULL,
    PRIMARY KEY (id_imovel, id_proprietario),
    FOREIGN KEY (id_imovel)       REFERENCES imovel (id_imovel)             ON DELETE CASCADE,
    FOREIGN KEY (id_proprietario) REFERENCES proprietario (id_proprietario) ON DELETE RESTRICT
);

CREATE TABLE interessado (
    id_interessado  SERIAL PRIMARY KEY,
    nome            VARCHAR(100) NOT NULL,
    cpf             CHAR(11)     NOT NULL UNIQUE,
    telefone        VARCHAR(20),
    email           VARCHAR(100)
);

CREATE TABLE corretor (
    id_corretor  SERIAL PRIMARY KEY,
    nome         VARCHAR(100) NOT NULL,
    cpf          CHAR(11)     NOT NULL UNIQUE,
    creci        VARCHAR(15)  NOT NULL UNIQUE,
    telefone     VARCHAR(20),
    email        VARCHAR(100)
);

CREATE TABLE visita (
    id_visita       SERIAL PRIMARY KEY,
    data            DATE NOT NULL,
    horario         TIME NOT NULL,
    observacoes     VARCHAR(300),
    id_imovel       INT NOT NULL,
    id_interessado  INT NOT NULL,
    id_corretor     INT NOT NULL,
    UNIQUE (id_imovel, data, horario),
    FOREIGN KEY (id_imovel)      REFERENCES imovel (id_imovel)           ON DELETE CASCADE,
    FOREIGN KEY (id_interessado) REFERENCES interessado (id_interessado) ON DELETE RESTRICT,
    FOREIGN KEY (id_corretor)    REFERENCES corretor (id_corretor)       ON DELETE RESTRICT
);

CREATE TABLE contrato (
    id_contrato     SERIAL PRIMARY KEY,
    numero          VARCHAR(15) NOT NULL UNIQUE,
    tipo            VARCHAR(10) NOT NULL CHECK (tipo IN ('Venda','Locação')),
    data_inicio     DATE NOT NULL,
    data_termino    DATE,                             
    valor           NUMERIC(12,2) NOT NULL CHECK (valor > 0),
    situacao        VARCHAR(12) NOT NULL DEFAULT 'Vigente' CHECK (situacao IN ('Vigente','Encerrado','Cancelado')),
    id_imovel       INT NOT NULL,
    id_interessado  INT NOT NULL,                    
    id_corretor     INT NOT NULL,
    CHECK (data_termino IS NULL OR data_termino > data_inicio),
    CHECK ((tipo = 'Locação' AND data_termino IS NOT NULL) OR tipo = 'Venda'),
    FOREIGN KEY (id_imovel)      REFERENCES imovel (id_imovel)           ON DELETE RESTRICT,
    FOREIGN KEY (id_interessado) REFERENCES interessado (id_interessado) ON DELETE RESTRICT,
    FOREIGN KEY (id_corretor)    REFERENCES corretor (id_corretor)       ON DELETE RESTRICT
);



INSERT INTO proprietario (nome, cpf, telefone, email, endereco) VALUES
('Armando Figueiredo', '25000000001', '(17) 99030-0001', 'armando@email.com', 'Rua A, 1'),
('Berenice Azevedo',   '25000000002', '(17) 99030-0002', 'berenice@email.com','Rua B, 2'),
('Cássio Rangel',      '25000000003', '(17) 99030-0003', 'cassio@email.com',  'Rua C, 3'),
('Débora Siqueira',    '25000000004', '(17) 99030-0004', 'debora@email.com',  'Rua D, 4'),
('Evandro Bastos',     '25000000005', '(17) 99030-0005', 'evandro@email.com', 'Rua E, 5');

INSERT INTO imovel (codigo, endereco, metragem, qtd_quartos, qtd_banheiros, qtd_vagas, valor, situacao) VALUES
('IMV-001', 'Rua das Palmeiras, 100 - Centro',        120.00, 3, 2, 2,  450000.00, 'Disponível'),
('IMV-002', 'Av. Brasil, 500 - Apto 41',               80.00, 2, 1, 1,    2200.00, 'Alugado'),
('IMV-003', 'Rua Verde, 33 - Jardim América',         200.00, 4, 3, 3,  850000.00, 'Vendido'),
('IMV-004', 'Rua Azul, 12 - Vila Nova',                55.00, 1, 1, 0,    1500.00, 'Disponível'),
('IMV-005', 'Rod. SP-320 km 5 - Chácara 7',          1000.00, 3, 2, 5, 1200000.00, 'Disponível'),
('IMV-006', 'Rua Rosa, 77 - Centro',                   95.00, 2, 2, 1,  320000.00, 'Reservado');


INSERT INTO imovel_proprietario (id_imovel, id_proprietario) VALUES
(1, 1), (1, 2),
(2, 3),
(3, 4), (3, 5),
(4, 2),
(5, 1),
(6, 5);

INSERT INTO interessado (nome, cpf, telefone, email) VALUES
('Fabrício Lemos',  '26000000001', '(17) 99040-0001', 'fabricio@email.com'),
('Gisele Amaral',   '26000000002', '(17) 99040-0002', 'gisele@email.com'),
('Heitor Nunes',    '26000000003', '(17) 99040-0003', 'heitor@email.com'),
('Ingrid Salles',   '26000000004', '(17) 99040-0004', 'ingrid@email.com'),
('Jonas Teixeira',  '26000000005', '(17) 99040-0005', 'jonas@email.com');

INSERT INTO corretor (nome, cpf, creci, telefone, email) VALUES
('Kleber Domingues', '27000000001', 'CRECI-SP 10001', '(17) 98040-0001', 'kleber@imob.com'),
('Letícia Barros',   '27000000002', 'CRECI-SP 10002', '(17) 98040-0002', 'leticia@imob.com'),
('Murilo Paiva',     '27000000003', 'CRECI-SP 10003', '(17) 98040-0003', 'murilo@imob.com'),
('Nádia Coutinho',   '27000000004', 'CRECI-SP 10004', '(17) 98040-0004', 'nadia@imob.com'),
('Otto Brandão',     '27000000005', 'CRECI-SP 10005', '(17) 98040-0005', 'otto@imob.com');

INSERT INTO visita (data, horario, observacoes, id_imovel, id_interessado, id_corretor) VALUES
('2025-07-01', '10:00', 'Gostou da cozinha',               1, 1, 1),
('2025-07-02', '14:00', 'Achou o valor alto',              1, 2, 2),
('2025-07-03', '09:30', 'Interessado em alugar',           2, 3, 1),
('2025-07-05', '16:00', 'Visita com a família',            3, 4, 3),
('2025-07-06', '11:00', 'Pediu desconto',                  4, 5, 4),
('2025-07-08', '15:00', NULL,                              5, 1, 5),
('2025-07-10', '10:30', 'Voltou para segunda visita',      6, 2, 2);

INSERT INTO contrato (numero, tipo, data_inicio, data_termino, valor, situacao, id_imovel, id_interessado, id_corretor) VALUES
('CT-0001', 'Locação', '2025-07-15', '2026-07-15',   2200.00, 'Vigente',   2, 3, 1),
('CT-0002', 'Venda',   '2025-07-20', NULL,          850000.00,'Encerrado', 3, 4, 3),
('CT-0003', 'Venda',   '2025-08-01', NULL,          315000.00,'Vigente',   6, 2, 2),
('CT-0004', 'Locação', '2025-08-05', '2026-08-05',   1500.00, 'Cancelado', 4, 5, 4),
('CT-0005', 'Locação', '2025-08-10', '2026-08-10',   1450.00, 'Vigente',   4, 1, 4);


UPDATE imovel   SET valor = 435000.00 WHERE id_imovel = 1;                   
UPDATE imovel   SET situacao = 'Vendido' WHERE id_imovel = 6;                 
UPDATE imovel   SET situacao = 'Alugado', valor = 1450.00 WHERE id_imovel = 4;
UPDATE contrato SET situacao = 'Encerrado' WHERE id_contrato = 3;
UPDATE corretor SET telefone = '(17) 97040-0002' WHERE id_corretor = 2;

DELETE FROM visita WHERE id_visita = 6;                       
DELETE FROM imovel_proprietario WHERE id_imovel = 3 AND id_proprietario = 5;   
DELETE FROM contrato WHERE situacao = 'Cancelado';            
DELETE FROM imovel WHERE id_imovel = 5;                       


SELECT * FROM proprietario         
SELECT * FROM imovel               
SELECT * FROM imovel_proprietario  
SELECT * FROM interessado          
SELECT * FROM corretor             
SELECT * FROM visita               


-------------------------------------------------------

STREAMING



CREATE TABLE plano (
    id_plano          SERIAL PRIMARY KEY,
    nome              VARCHAR(40) NOT NULL UNIQUE,
    valor_mensal      NUMERIC(8,2) NOT NULL CHECK (valor_mensal >= 0),
    qtd_telas         INT NOT NULL CHECK (qtd_telas > 0),
    resolucao_maxima  VARCHAR(10) NOT NULL CHECK (resolucao_maxima IN ('480p','720p','1080p','4K'))
);

CREATE TABLE usuario (
    id_usuario       SERIAL PRIMARY KEY,
    nome             VARCHAR(100) NOT NULL,
    email            VARCHAR(100) NOT NULL UNIQUE,
    senha            VARCHAR(255) NOT NULL,         
    data_nascimento  DATE NOT NULL,
    data_cadastro    DATE NOT NULL DEFAULT CURRENT_DATE,
    id_plano         INT NOT NULL,
    FOREIGN KEY (id_plano) REFERENCES plano (id_plano) ON DELETE RESTRICT
);

CREATE TABLE genero (
    id_genero  SERIAL PRIMARY KEY,
    nome       VARCHAR(40) NOT NULL UNIQUE,
    descricao  VARCHAR(200)
);

CREATE TABLE conteudo (
    id_conteudo              SERIAL PRIMARY KEY,
    tipo                     VARCHAR(5) NOT NULL CHECK (tipo IN ('Filme','Série')),
    titulo                   VARCHAR(150) NOT NULL,
    descricao                TEXT,
    ano_lancamento           INT NOT NULL CHECK (ano_lancamento BETWEEN 1888 AND 2100),
    classificacao_indicativa VARCHAR(3) NOT NULL CHECK (classificacao_indicativa IN ('L','10','12','14','16','18')),
    duracao_minutos          INT CHECK (duracao_minutos > 0),      
    CHECK ((tipo = 'Filme' AND duracao_minutos IS NOT NULL) OR (tipo = 'Série' AND duracao_minutos IS NULL))
);

-- Associativa 
CREATE TABLE conteudo_genero (
    id_conteudo  INT NOT NULL,
    id_genero    INT NOT NULL,
    PRIMARY KEY (id_conteudo, id_genero),
    FOREIGN KEY (id_conteudo) REFERENCES conteudo (id_conteudo) ON DELETE CASCADE,
    FOREIGN KEY (id_genero)   REFERENCES genero (id_genero)     ON DELETE RESTRICT
);

CREATE TABLE temporada (
    id_temporada    SERIAL PRIMARY KEY,
    id_conteudo     INT NOT NULL,                  
    numero          INT NOT NULL CHECK (numero > 0),
    ano_lancamento  INT NOT NULL CHECK (ano_lancamento BETWEEN 1888 AND 2100),
    UNIQUE (id_conteudo, numero),
    FOREIGN KEY (id_conteudo) REFERENCES conteudo (id_conteudo) ON DELETE CASCADE
);

CREATE TABLE episodio (
    id_episodio      SERIAL PRIMARY KEY,
    id_temporada     INT NOT NULL,
    numero           INT NOT NULL CHECK (numero > 0),
    titulo           VARCHAR(150) NOT NULL,
    duracao_minutos  INT NOT NULL CHECK (duracao_minutos > 0),
    descricao        TEXT,
    UNIQUE (id_temporada, numero),
    FOREIGN KEY (id_temporada) REFERENCES temporada (id_temporada) ON DELETE CASCADE
);


CREATE TABLE historico (
    id_historico      SERIAL PRIMARY KEY,
    id_usuario        INT NOT NULL,
    id_conteudo       INT NOT NULL,
    id_episodio       INT,
    data              DATE NOT NULL,
    horario           TIME NOT NULL,
    posicao_segundos  INT NOT NULL DEFAULT 0 CHECK (posicao_segundos >= 0),
    concluido         BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (id_usuario)  REFERENCES usuario (id_usuario)   ON DELETE CASCADE,
    FOREIGN KEY (id_conteudo) REFERENCES conteudo (id_conteudo) ON DELETE CASCADE,
    FOREIGN KEY (id_episodio) REFERENCES episodio (id_episodio) ON DELETE CASCADE
);


CREATE TABLE avaliacao (
    id_usuario   INT NOT NULL,
    id_conteudo  INT NOT NULL,
    nota         INT NOT NULL CHECK (nota BETWEEN 1 AND 5),
    comentario   VARCHAR(500),
    data         DATE NOT NULL,
    PRIMARY KEY (id_usuario, id_conteudo),
    FOREIGN KEY (id_usuario)  REFERENCES usuario (id_usuario)   ON DELETE CASCADE,
    FOREIGN KEY (id_conteudo) REFERENCES conteudo (id_conteudo) ON DELETE CASCADE
);


INSERT INTO plano (nome, valor_mensal, qtd_telas, resolucao_maxima) VALUES
('Básico',    24.90, 1, '720p'),
('Padrão',    39.90, 2, '1080p'),
('Premium',   55.90, 4, '4K'),
('Família',   69.90, 5, '4K'),
('Gratuito',   0.00, 1, '480p');

INSERT INTO usuario (nome, email, senha, data_nascimento, data_cadastro, id_plano) VALUES
('Lívia Cardoso',   'livia@email.com',   'hash1', '1996-03-12', '2024-05-01', 3),
('Mateus Ribeiro',  'mateus@email.com',  'hash2', '1990-08-25', '2024-06-10', 2),
('Natasha Pires',   'natasha@email.com', 'hash3', '2002-01-30', '2024-07-15', 1),
('Otávio Franco',   'otavio@email.com',  'hash4', '1985-11-02', '2024-08-20', 4),
('Priscila Gomes',  'priscila@email.com','hash5', '1999-06-18', '2024-09-05', 2);

INSERT INTO genero (nome, descricao) VALUES
('Ação',       'Filmes e séries de ação'),
('Drama',      'Histórias dramáticas'),
('Comédia',    'Conteúdo de humor'),
('Ficção Científica', 'Futuro, tecnologia e espaço'),
('Suspense',   'Mistério e tensão');

INSERT INTO conteudo (tipo, titulo, descricao, ano_lancamento, classificacao_indicativa, duracao_minutos) VALUES
('Filme', 'Horizonte Final',        'Missão espacial em perigo',        2022, '12', 118),
('Filme', 'Risos em Família',       'Comédia sobre um reencontro',      2021, 'L',  95),
('Filme', 'Sombras da Cidade',      'Policial em uma metrópole',        2023, '16', 130),
('Série', 'Código Vermelho',        'Série de espionagem',              2020, '14', NULL),
('Série', 'Vida em Ritmo',          'Drama sobre músicos',              2022, '12', NULL),
('Série', 'Planeta Zero',           'Sobrevivência em outro planeta',   2024, '14', NULL);

INSERT INTO conteudo_genero (id_conteudo, id_genero) VALUES
(1, 4), (1, 1),
(2, 3),
(3, 5), (3, 1),
(4, 1), (4, 5),
(5, 2),
(6, 4), (6, 2);

INSERT INTO temporada (id_conteudo, numero, ano_lancamento) VALUES
(4, 1, 2020), (4, 2, 2021),
(5, 1, 2022),
(6, 1, 2024);

INSERT INTO episodio (id_temporada, numero, titulo, duracao_minutos, descricao) VALUES
(1, 1, 'O Início',         52, 'Agente recebe a missão'),
(1, 2, 'Rede de Mentiras', 48, 'Investigação se aprofunda'),
(2, 1, 'Nova Ameaça',      50, 'Surge um novo inimigo'),
(3, 1, 'Primeiro Acorde',  45, 'Banda se forma'),
(3, 2, 'Palco Grande',     47, 'Primeiro show importante'),
(4, 1, 'Queda',            55, 'Nave cai em planeta desconhecido'),
(4, 2, 'Sobreviventes',    53, 'Grupo busca abrigo');

INSERT INTO historico (id_usuario, id_conteudo, id_episodio, data, horario, posicao_segundos, concluido) VALUES
(1, 1, NULL, '2025-08-01', '20:00', 7080, TRUE),   
(1, 4, 1,    '2025-08-02', '21:00', 3120, TRUE),
(1, 4, 2,    '2025-08-03', '21:10', 1500, FALSE),
(2, 2, NULL, '2025-08-02', '19:30', 2400, FALSE),
(3, 5, 4,    '2025-08-03', '22:00', 2700, TRUE),
(4, 6, 6,    '2025-08-04', '20:15', 3300, TRUE),
(4, 6, 7,    '2025-08-05', '20:20', 1000, FALSE),
(5, 3, NULL, '2025-08-05', '23:00', 7800, TRUE);

INSERT INTO avaliacao (id_usuario, id_conteudo, nota, comentario, data) VALUES
(1, 1, 5, 'Excelente ficção científica!',      '2025-08-01'),
(1, 4, 4, 'Boa trama, ótimos personagens',      '2025-08-03'),
(2, 2, 3, 'Divertido, mas previsível',          '2025-08-02'),
(3, 5, 5, 'Trilha sonora incrível',             '2025-08-03'),
(4, 6, 4, NULL,                                 '2025-08-05'),
(5, 3, 2, 'Esperava mais do final',             '2025-08-05');

UPDATE usuario   SET id_plano = 3 WHERE id_usuario = 2;                        
UPDATE plano     SET valor_mensal = 44.90 WHERE id_plano = 2;                  
UPDATE historico SET posicao_segundos = 3000, concluido = TRUE WHERE id_historico = 3;
UPDATE avaliacao SET nota = 4, comentario = 'Reassisti e gostei mais' WHERE id_usuario = 2 AND id_conteudo = 2;
UPDATE conteudo  SET classificacao_indicativa = '16' WHERE id_conteudo = 4;

DELETE FROM historico WHERE id_historico = 4;                  
DELETE FROM avaliacao WHERE id_usuario = 5 AND id_conteudo = 3;
DELETE FROM temporada WHERE id_temporada = 2;                  
DELETE FROM conteudo  WHERE id_conteudo = 3;                   
DELETE FROM usuario   WHERE id_usuario = 5;                    

SELECT * FROM plano           
SELECT * FROM usuario         
SELECT * FROM genero          
SELECT * FROM conteudo        
SELECT * FROM conteudo_genero 
SELECT * FROM temporada       
SELECT * FROM episodio        
SELECT * FROM historico       
SELECT * FROM avaliacao      

---------------------------------------------------

MARKETPLACE

CREATE TABLE vendedor (
    id_vendedor    SERIAL PRIMARY KEY,
    nome_razao     VARCHAR(120) NOT NULL,
    tipo_pessoa    CHAR(1) NOT NULL CHECK (tipo_pessoa IN ('F','J')),
    documento      VARCHAR(14) NOT NULL UNIQUE,         -- CPF ou CNPJ
    email          VARCHAR(100) NOT NULL UNIQUE,
    telefone       VARCHAR(20),
    data_cadastro  DATE NOT NULL DEFAULT CURRENT_DATE,
    CHECK ((tipo_pessoa = 'F' AND LENGTH(documento) = 11) OR (tipo_pessoa = 'J' AND LENGTH(documento) = 14))
);

CREATE TABLE cliente (
    id_cliente     SERIAL PRIMARY KEY,
    nome           VARCHAR(100) NOT NULL,
    cpf            CHAR(11) NOT NULL UNIQUE,
    email          VARCHAR(100) NOT NULL UNIQUE,
    telefone       VARCHAR(20),
    data_cadastro  DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE categoria (
    id_categoria  SERIAL PRIMARY KEY,
    nome          VARCHAR(60) NOT NULL UNIQUE
);


CREATE TABLE produto (
    id_produto     SERIAL PRIMARY KEY,
    nome           VARCHAR(120) NOT NULL,
    descricao      TEXT,
    marca          VARCHAR(60),
    codigo_barras  VARCHAR(14) UNIQUE,
    peso           NUMERIC(8,3) CHECK (peso > 0),
    id_categoria   INT NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categoria (id_categoria) ON DELETE RESTRICT
);


CREATE TABLE oferta (
    id_oferta           SERIAL PRIMARY KEY,
    id_produto          INT NOT NULL,
    id_vendedor         INT NOT NULL,
    preco               NUMERIC(10,2) NOT NULL CHECK (preco >= 0),
    qtd_estoque         INT NOT NULL DEFAULT 0 CHECK (qtd_estoque >= 0),
    situacao            VARCHAR(10) NOT NULL DEFAULT 'Ativa' CHECK (situacao IN ('Ativa','Pausada','Esgotada')),
    data_atualizacao    DATE NOT NULL DEFAULT CURRENT_DATE,
    UNIQUE (id_produto, id_vendedor),
    FOREIGN KEY (id_produto)  REFERENCES produto (id_produto)   ON DELETE CASCADE,
    FOREIGN KEY (id_vendedor) REFERENCES vendedor (id_vendedor) ON DELETE RESTRICT
);

CREATE TABLE pedido (
    id_pedido    SERIAL PRIMARY KEY,
    numero       VARCHAR(15) NOT NULL UNIQUE,
    data         DATE NOT NULL,
    valor_total  NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (valor_total >= 0),
    situacao     VARCHAR(15) NOT NULL DEFAULT 'Aguardando pagamento'
                 CHECK (situacao IN ('Aguardando pagamento','Pago','Enviado','Entregue','Cancelado')),
    id_cliente   INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente) ON DELETE RESTRICT
);

CREATE TABLE item_pedido (
    id_pedido       INT NOT NULL,
    id_oferta       INT NOT NULL,
    quantidade      INT NOT NULL CHECK (quantidade > 0),
    preco_unitario  NUMERIC(10,2) NOT NULL CHECK (preco_unitario >= 0),
    desconto        NUMERIC(10,2) NOT NULL DEFAULT 0 CHECK (desconto >= 0),
    PRIMARY KEY (id_pedido, id_oferta),
    FOREIGN KEY (id_pedido) REFERENCES pedido (id_pedido) ON DELETE CASCADE,
    FOREIGN KEY (id_oferta) REFERENCES oferta (id_oferta) ON DELETE RESTRICT
);

CREATE TABLE pagamento (
    id_pagamento     SERIAL PRIMARY KEY,
    id_pedido        INT NOT NULL,
    data             DATE NOT NULL,
    valor            NUMERIC(10,2) NOT NULL CHECK (valor > 0),
    forma_pagamento  VARCHAR(20) NOT NULL CHECK (forma_pagamento IN ('Cartão de crédito','Boleto','PIX')),
    situacao         VARCHAR(12) NOT NULL DEFAULT 'Pendente' CHECK (situacao IN ('Pendente','Aprovado','Recusado','Estornado')),
    FOREIGN KEY (id_pedido) REFERENCES pedido (id_pedido) ON DELETE CASCADE
);


CREATE TABLE entrega (
    id_entrega            SERIAL PRIMARY KEY,
    id_pedido             INT NOT NULL,
    id_vendedor           INT NOT NULL,
    codigo_rastreamento   VARCHAR(20) NOT NULL UNIQUE,
    data_postagem         DATE,
    previsao_entrega      DATE,
    data_real_entrega     DATE,
    situacao              VARCHAR(15) NOT NULL DEFAULT 'Aguardando postagem'
                          CHECK (situacao IN ('Aguardando postagem','Postada','Em trânsito','Entregue','Extraviada')),
    UNIQUE (id_pedido, id_vendedor),
    CHECK (data_real_entrega IS NULL OR data_postagem IS NULL OR data_real_entrega >= data_postagem),
    FOREIGN KEY (id_pedido)   REFERENCES pedido (id_pedido)     ON DELETE CASCADE,
    FOREIGN KEY (id_vendedor) REFERENCES vendedor (id_vendedor) ON DELETE RESTRICT
);


CREATE TABLE avaliacao_produto (
    id_avaliacao  SERIAL PRIMARY KEY,
    id_cliente    INT NOT NULL,
    id_pedido     INT NOT NULL,
    id_produto    INT NOT NULL,
    nota          INT NOT NULL CHECK (nota BETWEEN 1 AND 5),
    comentario    VARCHAR(500),
    data          DATE NOT NULL,
    UNIQUE (id_pedido, id_produto),
    FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente) ON DELETE CASCADE,
    FOREIGN KEY (id_pedido)  REFERENCES pedido (id_pedido)   ON DELETE CASCADE,
    FOREIGN KEY (id_produto) REFERENCES produto (id_produto) ON DELETE CASCADE
);


CREATE TABLE avaliacao_vendedor (
    id_avaliacao  SERIAL PRIMARY KEY,
    id_cliente    INT NOT NULL,
    id_pedido     INT NOT NULL,
    id_vendedor   INT NOT NULL,
    nota          INT NOT NULL CHECK (nota BETWEEN 1 AND 5),
    comentario    VARCHAR(500),
    data          DATE NOT NULL,
    UNIQUE (id_pedido, id_vendedor),
    FOREIGN KEY (id_cliente)  REFERENCES cliente (id_cliente)   ON DELETE CASCADE,
    FOREIGN KEY (id_pedido)   REFERENCES pedido (id_pedido)     ON DELETE CASCADE,
    FOREIGN KEY (id_vendedor) REFERENCES vendedor (id_vendedor) ON DELETE CASCADE
);


INSERT INTO vendedor (nome_razao, tipo_pessoa, documento, email, telefone, data_cadastro) VALUES
('TechStore Ltda',        'J', '30111222000101', 'techstore@mkt.com',  '(11) 3000-1001', '2024-01-10'),
('Mega Eletrônicos SA',   'J', '30222333000102', 'mega@mkt.com',       '(21) 3000-1002', '2024-02-15'),
('João Pereira',          'F', '31000000001',    'joao.vendas@mkt.com','(17) 99100-1003','2024-03-20'),
('Casa & Cia ME',         'J', '30333444000103', 'casaecia@mkt.com',   '(31) 3000-1004', '2024-04-05'),
('Livraria Estrela',      'J', '30444555000104', 'estrela@mkt.com',    '(41) 3000-1005', '2024-05-12');

INSERT INTO cliente (nome, cpf, email, telefone, data_cadastro) VALUES
('Raquel Oliveira', '32000000001', 'raquel@email.com', '(17) 99200-0001', '2024-06-01'),
('Sílvio Matos',    '32000000002', 'silvio@email.com', '(17) 99200-0002', '2024-06-10'),
('Tânia Rezende',   '32000000003', 'tania@email.com',  '(17) 99200-0003', '2024-07-01'),
('Ulisses Prado',   '32000000004', 'ulisses@email.com','(17) 99200-0004', '2024-07-15'),
('Valéria Cunha',   '32000000005', 'valeria@email.com','(17) 99200-0005', '2024-08-01');

INSERT INTO categoria (nome) VALUES ('Eletrônicos'), ('Casa e Cozinha'), ('Livros'), ('Informática'), ('Esportes');

INSERT INTO produto (nome, descricao, marca, codigo_barras, peso, id_categoria) VALUES
('Fone Bluetooth Pro X',   'Fone sem fio com cancelamento de ruído', 'SoundMax', '7891000000011', 0.250, 1),
('Smart TV 50" 4K',        'Televisor LED 4K',                       'ViewTech', '7891000000028', 12.500, 1),
('Liquidificador 1000W',   'Liquidificador com 5 velocidades',       'CozyHome', '7891000000035', 3.200, 2),
('Livro "Banco de Dados"', 'Fundamentos de modelagem e SQL',         'Editora X','7891000000042', 0.900, 3),
('Mouse Gamer RGB',        'Mouse 12000 DPI',                        'ProGamer', '7891000000059', 0.120, 4),
('Bola de Futebol',        'Bola oficial tamanho 5',                 'SportPro', '7891000000066', 0.450, 5);


INSERT INTO oferta (id_produto, id_vendedor, preco, qtd_estoque, situacao, data_atualizacao) VALUES
(1, 1, 299.90, 40, 'Ativa', '2025-08-01'),   
(1, 2, 289.00, 25, 'Ativa', '2025-08-01'),
(1, 3, 310.00,  5, 'Ativa', '2025-08-01'),
(2, 1, 2899.00,10, 'Ativa', '2025-08-01'),   
(2, 2, 2799.00, 8, 'Ativa', '2025-08-01'),
(3, 4, 189.90, 30, 'Ativa', '2025-08-01'),
(4, 5,  89.90, 50, 'Ativa', '2025-08-01'),
(5, 1, 149.90, 60, 'Ativa', '2025-08-01'),
(5, 3, 139.00,  0, 'Esgotada','2025-08-01'),
(6, 4,  79.90, 20, 'Ativa', '2025-08-01');


INSERT INTO pedido (numero, data, valor_total, situacao, id_cliente) VALUES
('MKT-0001', '2025-08-02', 0, 'Entregue', 1),
('MKT-0002', '2025-08-03', 0, 'Enviado',  2),
('MKT-0003', '2025-08-04', 0, 'Pago',     3),
('MKT-0004', '2025-08-05', 0, 'Aguardando pagamento', 4),
('MKT-0005', '2025-08-06', 0, 'Cancelado',5);

INSERT INTO item_pedido (id_pedido, id_oferta, quantidade, preco_unitario, desconto) VALUES
(1, 1, 1, 299.90,  0.00),    -- vendedor 1
(1, 6, 1, 189.90, 10.00),    -- vendedor 4
(1, 7, 2,  89.90,  0.00),    -- vendedor 5
(2, 2, 2, 289.00, 20.00),    -- vendedor 2
(2, 5, 1, 2799.00,0.00),     -- vendedor 2
(3, 4, 1, 2899.00,100.00),   -- vendedor 1
(3, 8, 1, 149.90,  0.00),    -- vendedor 1
(3, 3, 1, 310.00,  0.00),    -- vendedor 3
(4, 10,2,  79.90,  0.00),    -- vendedor 4
(5, 9, 1, 139.00,  0.00);    -- vendedor 3

UPDATE pedido p SET valor_total = COALESCE((SELECT SUM(quantidade * preco_unitario - desconto)
                                            FROM item_pedido i WHERE i.id_pedido = p.id_pedido), 0);

INSERT INTO pagamento (id_pedido, data, valor, forma_pagamento, situacao) VALUES
(1, '2025-08-02', 659.60,  'PIX',               'Aprovado'),
(2, '2025-08-03', 3337.00, 'Cartão de crédito', 'Aprovado'),
(3, '2025-08-04', 3258.90, 'Cartão de crédito', 'Aprovado'),
(4, '2025-08-05', 159.80,  'Boleto',            'Pendente'),
(5, '2025-08-06', 139.00,  'PIX',               'Estornado');

INSERT INTO entrega (id_pedido, id_vendedor, codigo_rastreamento, data_postagem, previsao_entrega, data_real_entrega, situacao) VALUES
(1, 1, 'BR0001A', '2025-08-03', '2025-08-08', '2025-08-07', 'Entregue'),
(1, 4, 'BR0001B', '2025-08-03', '2025-08-09', '2025-08-09', 'Entregue'),
(1, 5, 'BR0001C', '2025-08-04', '2025-08-10', '2025-08-10', 'Entregue'),
(2, 2, 'BR0002A', '2025-08-04', '2025-08-10', NULL,         'Em trânsito'),
(3, 1, 'BR0003A', NULL,         '2025-08-12', NULL,         'Aguardando postagem'),
(3, 3, 'BR0003B', NULL,         '2025-08-13', NULL,         'Aguardando postagem');

INSERT INTO avaliacao_produto (id_cliente, id_pedido, id_produto, nota, comentario, data) VALUES
(1, 1, 1, 5, 'Som excelente!',               '2025-08-11'),
(1, 1, 3, 4, 'Bom custo-benefício',          '2025-08-11'),
(1, 1, 4, 5, 'Ótimo material didático',      '2025-08-12');

INSERT INTO avaliacao_vendedor (id_cliente, id_pedido, id_vendedor, nota, comentario, data) VALUES
(1, 1, 1, 5, 'Entrega rápida',               '2025-08-11'),
(1, 1, 4, 3, 'Embalagem poderia ser melhor', '2025-08-11'),
(1, 1, 5, 5, 'Perfeito',                     '2025-08-12');


UPDATE oferta  SET preco = 279.90, data_atualizacao = '2025-08-08' WHERE id_oferta = 2;           
UPDATE oferta  SET qtd_estoque = 100, situacao = 'Ativa' WHERE id_oferta = 9;                     
UPDATE entrega SET situacao = 'Postada', data_postagem = '2025-08-08' WHERE id_pedido = 3 AND id_vendedor = 1;
UPDATE pedido  SET situacao = 'Pago' WHERE id_pedido = 4;

DELETE FROM avaliacao_vendedor WHERE id_vendedor = 4;       
DELETE FROM pedido WHERE id_pedido = 5;                     
DELETE FROM entrega WHERE id_pedido = 3 AND id_vendedor = 3;  
DELETE FROM cliente WHERE id_cliente = 5;                   

SELECT * FROM vendedor           
SELECT * FROM cliente          
SELECT * FROM categoria         
SELECT * FROM produto           
SELECT * FROM oferta             
SELECT * FROM pedido             
SELECT * FROM item_pedido        
SELECT * FROM pagamento         
SELECT * FROM entrega           
SELECT * FROM avaliacao_produto  
SELECT * FROM avaliacao_vendedor 



-----------------------------------------------------

SISTEMA ACADEMICO

CREATE TABLE curso (
    id_curso             SERIAL PRIMARY KEY,
    codigo               VARCHAR(10)  NOT NULL UNIQUE,
    nome                 VARCHAR(100) NOT NULL,
    duracao_semestres    INT NOT NULL CHECK (duracao_semestres > 0),
    carga_horaria_total  INT NOT NULL CHECK (carga_horaria_total > 0)
);

CREATE TABLE matriz_curricular (
    id_matriz             SERIAL PRIMARY KEY,
    id_curso              INT NOT NULL,
    codigo                VARCHAR(15) NOT NULL,
    ano_inicio_vigencia   INT NOT NULL CHECK (ano_inicio_vigencia >= 1990),
    situacao              VARCHAR(10) NOT NULL DEFAULT 'Vigente' CHECK (situacao IN ('Vigente','Extinta','Em revisão')),
    UNIQUE (id_curso, codigo),
    FOREIGN KEY (id_curso) REFERENCES curso (id_curso) ON DELETE RESTRICT
);

CREATE TABLE disciplina (
    id_disciplina  SERIAL PRIMARY KEY,
    codigo         VARCHAR(10)  NOT NULL UNIQUE,
    nome           VARCHAR(100) NOT NULL,
    carga_horaria  INT NOT NULL CHECK (carga_horaria > 0),
    ementa         TEXT
);

CREATE TABLE matriz_disciplina (
    id_matriz              INT NOT NULL,
    id_disciplina          INT NOT NULL,
    semestre_recomendado   INT NOT NULL CHECK (semestre_recomendado BETWEEN 1 AND 12),
    obrigatoria            BOOLEAN NOT NULL DEFAULT TRUE,        
    PRIMARY KEY (id_matriz, id_disciplina),
    FOREIGN KEY (id_matriz)     REFERENCES matriz_curricular (id_matriz) ON DELETE CASCADE,
    FOREIGN KEY (id_disciplina) REFERENCES disciplina (id_disciplina)    ON DELETE RESTRICT
);

CREATE TABLE estudante (
    id_estudante   SERIAL PRIMARY KEY,
    ra             VARCHAR(10)  NOT NULL UNIQUE,
    nome           VARCHAR(100) NOT NULL,
    cpf            CHAR(11)     NOT NULL UNIQUE,
    email          VARCHAR(100) UNIQUE,
    telefone       VARCHAR(20),
    data_ingresso  DATE NOT NULL,
    id_matriz      INT NOT NULL,        
    FOREIGN KEY (id_matriz) REFERENCES matriz_curricular (id_matriz) ON DELETE RESTRICT
);

CREATE TABLE professor (
    id_professor  SERIAL PRIMARY KEY,
    nome          VARCHAR(100) NOT NULL,
    cpf           CHAR(11)     NOT NULL UNIQUE,
    titulacao     VARCHAR(20)  NOT NULL CHECK (titulacao IN ('Especialista','Mestre','Doutor','Pós-Doutor')),
    email         VARCHAR(100) UNIQUE,
    telefone      VARCHAR(20)
);

CREATE TABLE turma (
    id_turma       SERIAL PRIMARY KEY,
    codigo         VARCHAR(20) NOT NULL UNIQUE,
    ano            INT NOT NULL CHECK (ano >= 2000),
    semestre       INT NOT NULL CHECK (semestre IN (1, 2)),
    sala           VARCHAR(10),
    horario        VARCHAR(30) NOT NULL,
    id_disciplina  INT NOT NULL,
    id_professor   INT NOT NULL,
    FOREIGN KEY (id_disciplina) REFERENCES disciplina (id_disciplina) ON DELETE RESTRICT,
    FOREIGN KEY (id_professor)  REFERENCES professor (id_professor)   ON DELETE RESTRICT
);

CREATE TABLE matricula (
    id_matricula     SERIAL PRIMARY KEY,
    id_estudante     INT NOT NULL,
    id_turma         INT NOT NULL,
    data             DATE NOT NULL,
    situacao         VARCHAR(12) NOT NULL DEFAULT 'Cursando' CHECK (situacao IN ('Cursando','Trancada','Concluída')),
    qtd_faltas       INT NOT NULL DEFAULT 0 CHECK (qtd_faltas >= 0),
    resultado_final  VARCHAR(10) CHECK (resultado_final IN ('Aprovado','Reprovado')),
    UNIQUE (id_estudante, id_turma),
    FOREIGN KEY (id_estudante) REFERENCES estudante (id_estudante) ON DELETE RESTRICT,
    FOREIGN KEY (id_turma)     REFERENCES turma (id_turma)         ON DELETE RESTRICT
);

CREATE TABLE atividade_avaliativa (
    id_atividade  SERIAL PRIMARY KEY,
    id_turma      INT NOT NULL,
    descricao     VARCHAR(100) NOT NULL,
    data          DATE NOT NULL,
    peso          NUMERIC(4,2) NOT NULL CHECK (peso > 0),
    valor_maximo  NUMERIC(5,2) NOT NULL CHECK (valor_maximo > 0),
    FOREIGN KEY (id_turma) REFERENCES turma (id_turma) ON DELETE CASCADE
);


CREATE TABLE nota (
    id_matricula  INT NOT NULL,
    id_atividade  INT NOT NULL,
    valor         NUMERIC(5,2) NOT NULL CHECK (valor >= 0),
    PRIMARY KEY (id_matricula, id_atividade),
    FOREIGN KEY (id_matricula) REFERENCES matricula (id_matricula)            ON DELETE CASCADE,
    FOREIGN KEY (id_atividade) REFERENCES atividade_avaliativa (id_atividade) ON DELETE CASCADE
);



INSERT INTO curso (codigo, nome, duracao_semestres, carga_horaria_total) VALUES
('CC',  'Ciência da Computação',  8, 3200),
('SI',  'Sistemas de Informação', 8, 3000),
('EC',  'Engenharia Civil',      10, 3600),
('ADM', 'Administração',          8, 3000),
('DIR', 'Direito',               10, 3700);


INSERT INTO matriz_curricular (id_curso, codigo, ano_inicio_vigencia, situacao) VALUES
(1, 'CC-2019', 2019, 'Extinta'),
(1, 'CC-2024', 2024, 'Vigente'),
(2, 'SI-2022', 2022, 'Vigente'),
(3, 'EC-2020', 2020, 'Vigente'),
(4, 'ADM-2021',2021, 'Vigente'),
(5, 'DIR-2023',2023, 'Em revisão');

INSERT INTO disciplina (codigo, nome, carga_horaria, ementa) VALUES
('BD101',  'Banco de Dados',           80, 'Modelagem relacional, SQL e normalização'),
('PRG101', 'Programação I',            80, 'Lógica e algoritmos'),
('ENG101', 'Engenharia de Software',   60, 'Processos e requisitos'),
('CAL101', 'Cálculo I',                80, 'Limites, derivadas e integrais'),
('IA101',  'Inteligência Artificial',  60, 'Aprendizado de máquina e busca'),
('EST101', 'Estatística',              60, 'Estatística descritiva e probabilidade');

INSERT INTO matriz_disciplina (id_matriz, id_disciplina, semestre_recomendado, obrigatoria) VALUES
(1, 1, 4, TRUE),  (1, 2, 1, TRUE),  (1, 4, 1, TRUE),  (1, 6, 3, TRUE),
(2, 1, 3, TRUE),  (2, 2, 1, TRUE),  (2, 3, 5, TRUE),  (2, 4, 1, TRUE),  (2, 5, 7, FALSE),
(3, 1, 3, TRUE),  (3, 2, 1, TRUE),  (3, 3, 4, TRUE),
(4, 4, 1, TRUE),  (4, 6, 3, TRUE),
(5, 6, 2, TRUE);

INSERT INTO estudante (ra, nome, cpf, email, telefone, data_ingresso, id_matriz) VALUES
('RA190001', 'Alan Medeiros',   '33000000001', 'alan@uni.edu',    '(17) 99050-0001', '2019-02-04', 1),  
('RA240001', 'Bruna Salgado',   '33000000002', 'bruna@uni.edu',   '(17) 99050-0002', '2024-02-05', 2),  
('RA240002', 'Caio Barreto',    '33000000003', 'caio@uni.edu',    '(17) 99050-0003', '2024-02-05', 2),
('RA220001', 'Daniela Fontes',  '33000000004', 'daniela@uni.edu', '(17) 99050-0004', '2022-02-07', 3),
('RA200001', 'Emerson Viana',   '33000000005', 'emerson@uni.edu', '(17) 99050-0005', '2020-02-03', 4);

INSERT INTO professor (nome, cpf, titulacao, email, telefone) VALUES
('Dr. Flávio Andrade',  '34000000001', 'Doutor',       'flavio@uni.edu',  '(17) 98050-0001'),
('Dra. Giovana Peixoto','34000000002', 'Doutor',       'giovana@uni.edu', '(17) 98050-0002'),
('Me. Hélio Cordeiro',  '34000000003', 'Mestre',       'helio@uni.edu',   '(17) 98050-0003'),
('Esp. Ivone Matos',    '34000000004', 'Especialista', 'ivone@uni.edu',   '(17) 98050-0004'),
('Dr. Jorge Lacerda',   '34000000005', 'Pós-Doutor',   'jorge@uni.edu',   '(17) 98050-0005');

INSERT INTO turma (codigo, ano, semestre, sala, horario, id_disciplina, id_professor) VALUES
('BD101-2025-1A',  2025, 1, 'L3', 'Seg 19h', 1, 1),
('PRG101-2025-1A', 2025, 1, 'L1', 'Ter 19h', 2, 3),
('ENG101-2025-1A', 2025, 1, 'A4', 'Qua 21h', 3, 2),
('CAL101-2025-1A', 2025, 1, 'A2', 'Qui 19h', 4, 5),
('EST101-2025-1A', 2025, 1, 'A1', 'Sex 19h', 6, 4),
('BD101-2025-2A',  2025, 2, 'L3', 'Seg 19h', 1, 1);

INSERT INTO matricula (id_estudante, id_turma, data, situacao, qtd_faltas, resultado_final) VALUES
(1, 1, '2025-02-03', 'Concluída', 4,  'Aprovado'),
(2, 1, '2025-02-03', 'Concluída', 10, 'Aprovado'),
(3, 1, '2025-02-03', 'Concluída', 22, 'Reprovado'),
(2, 2, '2025-02-03', 'Concluída', 2,  'Aprovado'),
(3, 2, '2025-02-03', 'Cursando',  1,  NULL),
(4, 3, '2025-02-04', 'Cursando',  0,  NULL),
(5, 4, '2025-02-04', 'Concluída', 6,  'Aprovado'),
(5, 5, '2025-02-04', 'Trancada',  3,  NULL);

INSERT INTO atividade_avaliativa (id_turma, descricao, data, peso, valor_maximo) VALUES
(1, 'Prova P1 - BD',          '2025-04-07', 1.0, 10),
(1, 'Trabalho DER - BD',      '2025-05-12', 2.0, 10),
(2, 'Prova P1 - Programação', '2025-04-08', 1.0, 10),
(3, 'Projeto de Requisitos',  '2025-05-14', 2.0, 10),
(4, 'Prova P1 - Cálculo',     '2025-04-10', 1.0, 10),
(5, 'Lista de Estatística',   '2025-04-25', 1.0, 10);

INSERT INTO nota (id_matricula, id_atividade, valor) VALUES
(1, 1, 8.0), (1, 2, 9.0),
(2, 1, 7.0), (2, 2, 7.5),
(3, 1, 3.5), (3, 2, 4.0),
(4, 3, 8.5),
(5, 3, 6.0),
(6, 4, 7.0),
(7, 5, 9.0),
(8, 6, 5.0);


UPDATE matricula SET situacao = 'Concluída', resultado_final = 'Aprovado' WHERE id_matricula = 5;
UPDATE matriz_curricular SET situacao = 'Vigente' WHERE id_matriz = 6;                      
UPDATE matriz_disciplina SET obrigatoria = TRUE, semestre_recomendado = 8 WHERE id_matriz = 2 AND id_disciplina = 5;   
UPDATE nota SET valor = 5.0 WHERE id_matricula = 3 AND id_atividade = 2;                  
UPDATE estudante SET email = 'bruna.salgado@uni.edu' WHERE id_estudante = 2;


DELETE FROM nota WHERE id_matricula = 8;                           
DELETE FROM matricula WHERE id_matricula = 8;                      
DELETE FROM atividade_avaliativa WHERE id_atividade = 6;           
DELETE FROM matriz_disciplina WHERE id_matriz = 1 AND id_disciplina = 6;   
DELETE FROM matriz_curricular WHERE id_matriz = 5;                 -


SELECT * FROM curso                
SELECT * FROM matriz_curricular    
SELECT * FROM disciplina           
SELECT * FROM matriz_disciplina    
SELECT * FROM estudante           
SELECT * FROM professor            
SELECT * FROM turma                
SELECT * FROM matricula           
SELECT * FROM atividade_avaliativa 
SELECT * FROM nota                

