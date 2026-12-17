Exercicio 01 - SISTEMA DE BIBLIOTECA

create table categoria(
codigo serial,
nome varchar(100),
constraint pk_categoria primary key(codigo)
);

create table autores(
codigo serial,
nome varchar(100),
nacionalidade varchar(100),
data_nascimento date,
constraint pk_autores primary key(codigo)
);

create table livros(
codigo serial,
titulo varchar(100),
ano_publicacao integer,
isbn varchar(20),
quantidade_disponivel integer,
codigo_categoria integer,
constraint pk_livros primary key(codigo),
constraint fk_categoria foreign key(codigo_categoria) references categoria(codigo)
);

create table livros_autores(
codigo serial,
codigo_livro integer,
codigo_autor integer,
constraint pk_livros_autores primary key(codigo),
constraint fk_livro foreign key(codigo_livro) references livros(codigo),
constraint fk_autor foreign key(codigo_autor) references autores(codigo)
);

create table leitores(
matricula serial,
nome varchar(100),
cpf varchar(14),
telefone varchar(20),
email varchar(100),
constraint pk_leitores primary key(matricula)
);

create table emprestimos(
codigo serial,
data_emprestimo date,
data_prevista_devolucao date,
data_efetiva_devolucao date,
matricula_leitor integer,
codigo_livro integer,
constraint pk_emprestimos primary key(codigo),
constraint fk_leitor foreign key(matricula_leitor) references leitores(matricula),
constraint fk_livro_emprestimo foreign key(codigo_livro) references livros(codigo)
);

insert into categoria(nome)values ('Banco de Dados');
insert into categoria(nome)values ('Programacao');
insert into categoria(nome)values ('Redes');

insert into autores(nome, nacionalidade, data_nascimento)
values ('Leticia Pereira', 'Brasileira', '2005-11-10');

insert into autores(nome, nacionalidade, data_nascimento)
values ('Eduardo Gilioti', 'Brasileira', '2004-09-26');

insert into autores(nome, nacionalidade, data_nascimento)
values ('Fabio Junior', 'Americana', '1952-12-05');

insert into livros(titulo, ano_publicacao, isbn, quantidade_disponivel, codigo_categoria)
values ('O Poder da Acao', 2020, '076123415411', 4, 2);

insert into livros(titulo, ano_publicacao, isbn, quantidade_disponivel, codigo_categoria)
values ('Banco de Dados', 2009, '78122345321', 3, 2);

insert into livros(titulo, ano_publicacao, isbn, quantidade_disponivel, codigo_categoria)
values ('Arquitetura de Computadores', 2010, '9781272848', 2, 1);

insert into livros_autores(codigo_livro, codigo_autor)values (1,1);
insert into livros_autores(codigo_livro, codigo_autor)values (1,2);
insert into livros_autores(codigo_livro, codigo_autor)values (2,3);
insert into livros_autores(codigo_livro, codigo_autor)values (3,2);

insert into leitores(nome, cpf, telefone, email)
values ('Vitor Souza', '123.456.789-00', '(17) 98173-9274', 'vitinho@gmail.com');

insert into leitores(nome, cpf, telefone, email)
values ('Guilherme Pedro', '892-928-609-12', '(17) 95598-1257', 'guipedro@gmail.com');

insert into emprestimos(data_emprestimo, data_prevista_devolucao, data_efetiva_devolucao, matricula_leitor, codigo_livro)
values ('2026-06-04', '2026-06-18', null, 1, 1);

insert into emprestimos(data_emprestimo, data_prevista_devolucao, data_efetiva_devolucao, matricula_leitor, codigo_livro)
values ('2026-07-02', '2026-07-16', '2026-07-16', 2, 2);

select * from categoria;

select * from autores;

select * from livros;

select * from livros_autores;

select * from leitores;

select * from emprestimos;

------------------------------------------------------------------------------------------------------------------------------

Exercicio 02 - SISTEMA CLINICA MEDICA

create table especialidade(
codigo serial,
nome varchar(100),
constraint pk_especialidade primary key(codigo)
);

create table medicos(
crm varchar(20),
nome varchar(100),
telefone varchar(20),
email varchar(100),
codigo_especialidade integer,
constraint pk_medicos primary key(crm),
constraint fk_especialidade foreign key(codigo_especialidade) references especialidade(codigo)
);

create table pacientes(
codigo serial,
nome varchar(100),
cpf varchar(14),
data_nascimento date,
telefone varchar(20),
endereco varchar(150),
email varchar(100),
constraint pk_pacientes primary key(codigo)
);

create table consultas(
codigo serial,
data date,
horario time,
motivo varchar(200),
observacoes varchar(200),
situacao varchar(20),
crm_medico varchar(20),
codigo_paciente integer,
constraint pk_consultas primary key(codigo),
constraint fk_medico foreign key(crm_medico) references medicos(crm),
constraint fk_paciente foreign key(codigo_paciente) references pacientes(codigo),
constraint ck_situacao check(situacao in ('agendada', 'realizada', 'cancelada'))
);

create table receitas(
codigo serial,
data_emissao date,
observacoes varchar(200),
codigo_consulta integer,
constraint pk_receitas primary key(codigo),
constraint fk_consulta foreign key(codigo_consulta) references consultas(codigo)
);

create table medicamentos(
codigo serial,
nome varchar(100),
constraint pk_medicamentos primary key(codigo)
);

create table receitas_medicamentos(
codigo serial,
codigo_receita integer,
codigo_medicamento integer,
dosagem varchar(100),
instrucoes_uso varchar(200),
constraint pk_receitas_medicamentos primary key(codigo),
constraint fk_receita foreign key(codigo_receita) references receitas(codigo),
constraint fk_medicamento foreign key(codigo_medicamento) references medicamentos(codigo)
);

insert into especialidade(nome)values ('Cardiologia');
insert into especialidade(nome)values ('Dermatologia');
insert into especialidade(nome)values ('Ortopedia');

insert into medicos(crm, nome, telefone, email, codigo_especialidade)
values ('111111-SP', 'Pedro Cabreira', '(17) 94685-4683', 'pedro@clinica.com', 1);

insert into medicos(crm, nome, telefone, email, codigo_especialidade)
values ('456123-SP', 'Felipe Junior', '(17) 94868-7856', 'felipejr@clinica.com', 2);

insert into medicos(crm, nome, telefone, email, codigo_especialidade)
values ('778899-SP', 'Gabriel Souza', '(17) 94455-1235', 'gabrielsz@clinica.com', 3);

insert into pacientes(nome, cpf, data_nascimento, telefone, endereco, email)
values ('Lívia Segantini', '123.861.789-55', '2006-01-12', '(17) 91345-4676', 'Rua Rio de Janeiro, 20', 'livias@gmail.com');

insert into pacientes(nome, cpf, data_nascimento, telefone, endereco, email)
values ('Luana Guerrero', '454.865.148-23', '2007-06-14', '(17) 91112-3567', 'Rua São Jose, 17', 'luanag@gmail.com');

insert into consultas(data, horario, motivo, observacoes, situacao, crm_medico, codigo_paciente)
values ('2026-09-11', '09:30', 'Mau estar', 'Paciente relata sentir muitas dores.', 'agendada', '45768-SP', 1);

insert into consultas(data, horario, motivo, observacoes, situacao, crm_medico, codigo_paciente)
values ('2026-09-11', '10:00', 'Dor nas costas', 'Paciente relata dores na lombar e dificil locomocao.', 'realizada', '34385-SP', 2);

insert into receitas(data_emissao, observacoes, codigo_consulta)
values ('2026-09-11', 'Usar os medicamentos conforme orientacao medica.', 2);

insert into receitas(data_emissao, observacoes, codigo_consulta)
values ('2026-09-11', 'Retornar ao medico caso os sintomas continuem.', 2);

insert into medicamentos(nome)values ('Ciclobenzaprina');
insert into medicamentos(nome)values ('Ibuprofeno');
insert into medicamentos(nome)values ('Naproxeno');

insert into receitas_medicamentos(codigo_receita, codigo_medicamento, dosagem, instrucoes_uso)
values (1, 1, '100 mg', 'Tomar 1 comprimido a cada 6 horas.');

insert into receitas_medicamentos(codigo_receita, codigo_medicamento, dosagem, instrucoes_uso)
values (1, 2, '500 mg', 'Tomar 1 comprimido a cada 12 horas.');

insert into receitas_medicamentos(codigo_receita, codigo_medicamento, dosagem, instrucoes_uso)
values (2, 3, '300 mg', 'Tomar 1 comprimido a cada 8 horas.');

insert into receitas_medicamentos(codigo_receita, codigo_medicamento, dosagem, instrucoes_uso)
values (2, 1, '500 mg', 'Tomar 1 comprimido a cada 12 horas.');

select * from especialidade;

select * from medicos;

select * from pacientes;

select * from consultas;

select * from receitas;

select * from medicamentos;

select * from receitas_medicamentos;