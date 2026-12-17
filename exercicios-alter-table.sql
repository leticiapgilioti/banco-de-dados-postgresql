ex alter table

CREATE TABLE alunos (
id INTEGER,
nome VARCHAR(80),
email VARCHAR(100),
idade VARCHAR(3)
);

CREATE TABLE cursos (
id INTEGER,
nome VARCHAR(80),
carga_horaria INTEGER
);

CREATE TABLE matriculas (
id INTEGER,
aluno_id INTEGER,
curso_id INTEGER,
data_matricula DATE
);

CREATE TABLE professores (
id INTEGER,
nome VARCHAR(100),
email VARCHAR(100)
);

-- 1. Insere o campo de contato telefônico na tabela de discentes
ALTER TABLE alunos ADD COLUMN telefone VARCHAR(20);
-- 2. Insere a data de aniversário no cadastro de discentes (Nota: A instrução original continha um equívoco de sintaxe no comando ALTER COLUMN, pois para adicionar uma nova coluna o correto é utilizar a cláusula ADD COLUMN associada à tabela)
ALTER TABLE alunos ADD COLUMN data_nascimento DATE;
-- 3. Cria uma propriedade booleana com valor padrão verdadeiro na tabela de disciplinas
ALTER TABLE cursos ADD COLUMN ativo BOOLEAN DEFAULT TRUE;
-- 4. Adiciona a coluna referente à remuneração financeira com duas casas decimais no quadro de docentes
ALTER TABLE professores ADD COLUMN salario NUMERIC(5, 2);
-- 5. Insere a coluna de estado atual com limite de vinte caracteres e preenchimento padrão 'ATIVA' nas inscrições
ALTER TABLE matriculas ADD COLUMN situacao VARCHAR(20) DEFAULT 'ATIVA';

SELECT * FROM alunos;
SELECT * FROM cursos;
SELECT * FROM professores;
SELECT * FROM matriculas;

-- 6. Modifica o identificador do rótulo nominal do estudante para nome_completo
ALTER TABLE alunos RENAME COLUMN nome TO nome_completo;
-- 7. Altera o nome da coluna de duração da aula para carga_horaria_total
ALTER TABLE cursos RENAME COLUMN carga_horaria TO carga_horaria_total;
-- 8. Modifica o título da tabela de professores para docentes
ALTER TABLE professores RENAME TO docentes;
-- 9. Atualiza o rótulo da coluna nominal na tabela de profissionais de ensino para nome_completo
ALTER TABLE docentes RENAME COLUMN nome TO nome_completo;

SELECT * FROM alunos;
SELECT * FROM cursos;
SELECT * FROM docentes;

-- 10. Converte o tipo de dado da idade do discente para numérico inteiro fazendo uso da cláusula de coerção
ALTER TABLE alunos ALTER COLUMN idade TYPE INTEGER USING idade::INTEGER;
-- 11. Amplia a capacidade de caracteres da coluna nome_completo para cento e cinquenta posições
ALTER TABLE alunos ALTER COLUMN nome_completo TYPE VARCHAR(150);
-- 12. Expande o limite do campo nominal dos cursos para comportar até cento e cinquenta caracteres
ALTER TABLE cursos ALTER COLUMN nome TYPE VARCHAR(150);
-- 13. Modifica a precisão numérica da remuneração dos docentes para aceitar até dez dígitos e duas casas decimais
ALTER TABLE docentes ALTER COLUMN salario TYPE NUMERIC(10, 2);

SELECT * FROM alunos;
SELECT * FROM cursos;
SELECT * FROM docentes;

-- 14. Define a obrigatoriedade de preenchimento para o nome do estudante
ALTER TABLE alunos ALTER COLUMN nome_completo SET NOT NULL;
-- 15. Torna obrigatório o preenchimento do título da disciplina
ALTER TABLE cursos ALTER COLUMN nome SET NOT NULL;
-- 16. Configura o preenchimento obrigatório para a data da inscrição
ALTER TABLE matriculas ALTER COLUMN data_matricula SET NOT NULL;
-- 17. Permite que o campo de telefone do discente aceite valores nulos
ALTER TABLE alunos ALTER COLUMN telefone DROP NOT NULL;

SELECT * FROM alunos;
SELECT * FROM cursos;
SELECT * FROM matriculas;

-- 18. Atribui o estado verdadeiro como padrão para o status de atividade dos cursos
ALTER TABLE cursos ALTER COLUMN ativo SET DEFAULT TRUE;
-- 19. Estabelece a string 'ATIVA' como valor padrão para o estado da matrícula
ALTER TABLE matriculas ALTER COLUMN situacao SET DEFAULT 'ATIVA';
-- 20. Retira a configuração de valor padrão associada à coluna de estado das inscrições
ALTER TABLE matriculas ALTER COLUMN situacao DROP DEFAULT;
-- 21. Configura o termo 'PENDENTE' como novo valor padrão para a situação da matrícula
ALTER TABLE matriculas ALTER COLUMN situacao SET DEFAULT 'PENDENTE';

SELECT * FROM cursos;
SELECT * FROM matriculas;

-- 22. Estabelece uma chave principal baseada no código identificador da tabela de alunos
ALTER TABLE alunos ADD CONSTRAINT pk_alunos PRIMARY KEY(id);
-- 23. Configura a chave primária identificada como pk_cursos na tabela de disciplinas
ALTER TABLE cursos ADD CONSTRAINT pk_cursos PRIMARY KEY(id);
-- 24. Atribui uma restrição de chave principal na tabela de inscrições
ALTER TABLE matriculas ADD CONSTRAINT pk_matriculas PRIMARY KEY(id);
-- 25. Cria a chave primária correspondente para a tabela de docentes
ALTER TABLE docentes ADD CONSTRAINT pk_docentes PRIMARY KEY(id);

SELECT * FROM alunos;
SELECT * FROM cursos;
SELECT * FROM matriculas;
SELECT * FROM docentes;

-- 26. Estabelece uma conexão de integridade referencial entre as tabelas de inscrições e discentes
ALTER TABLE matriculas ADD CONSTRAINT fk_matricula_aluno FOREIGN KEY(aluno_id) REFERENCES alunos(id);
-- 27. Cria um vínculo relacional de chave estrangeira entre as inscrições e os cursos oferecidos
ALTER TABLE matriculas ADD CONSTRAINT fk_matricula_curso FOREIGN KEY(curso_id) REFERENCES cursos(id);

SELECT * FROM matriculas;

-- 28. Assegura a unicidade para que não ocorram cadastros com endereços de correio eletrônico duplicados entre os alunos
ALTER TABLE alunos ADD CONSTRAINT uk_alunos_email UNIQUE(email);
-- 29. Impede o registro de endereços de e-mail repetidos no corpo docente
ALTER TABLE docentes ADD CONSTRAINT uk_docentes_email UNIQUE(email);
-- 30. Garante que o título de cada disciplina seja exclusivo no sistema
ALTER TABLE cursos ADD CONSTRAINT uk_cursos_nome UNIQUE(nome);

SELECT * FROM alunos;
SELECT * FROM docentes;
SELECT * FROM cursos;

-- 31. Insere uma regra de validação para assegurar que a idade informada não seja inferior a zero
ALTER TABLE alunos ADD CONSTRAINT ck_alunos_idade CHECK(idade >= 0);
-- 32. Adiciona uma restrição para que a carga horária total seja estritamente superior a zero
ALTER TABLE cursos ADD CONSTRAINT ck_cursos_carga_horaria CHECK(carga_horaria_total > 0);
-- 33. Define um conjunto restrito de opções válidas para a coluna de situação na tabela de matrículas
ALTER TABLE matriculas ADD CONSTRAINT ck_matriculas_situacao CHECK(situacao IN ('ATIVA', 'CANCELADA', 'CONCLUIDA', 'TRANCADA'));
-- 34. Cria uma verificação para evitar que o salário cadastrado para os professores apresente valores negativos
ALTER TABLE docentes ADD CONSTRAINT ck_docentes_salario CHECK(salario >= 0);

SELECT * FROM alunos;
SELECT * FROM cursos;
SELECT * FROM matriculas;
SELECT * FROM docentes;

-- 35. Descarta a restrição de unicidade aplicada ao e-mail dos alunos
ALTER TABLE alunos DROP CONSTRAINT uk_alunos_email;
-- 36. Restabelece a regra de e-mail exclusivo na tabela de discentes
ALTER TABLE alunos ADD CONSTRAINT uk_alunos_email UNIQUE(email);
-- 37, 38. Exclui a regra de verificação de idade caso ela esteja presente na estrutura
ALTER TABLE alunos DROP CONSTRAINT IF EXISTS ck_alunos_idade;

SELECT * FROM alunos;

-- 39. Modifica o identificador textual da chave estrangeira de relacionamento com o aluno
ALTER TABLE matriculas RENAME CONSTRAINT fk_matricula_aluno TO fk_matriculas_alunos;
-- 40. Altera o nome da restrição de chave estrangeira vinculada ao curso na tabela de matrículas
ALTER TABLE matriculas RENAME CONSTRAINT fk_matricula_curso TO fk_matriculas_cursos;

SELECT * FROM matriculas;

-- 41. Remove a chave estrangeira anterior e a configura novamente utilizando a propagação de exclusão em cascata
ALTER TABLE matriculas DROP CONSTRAINT fk_matriculas_alunos;
ALTER TABLE matriculas ADD CONSTRAINT fk_matriculas_alunos FOREIGN KEY(aluno_id) REFERENCES alunos(id) ON DELETE CASCADE;

INSERT INTO alunos (id, nome_completo, email, idade)
VALUES (1, 'João Silva', 'joao@email.com', 20);

INSERT INTO cursos (id, nome, carga_horaria_total)
VALUES (1, 'Banco de Dados', 80);

INSERT INTO matriculas (id, aluno_id, curso_id, data_matricula)
VALUES (1, 1, 1, CURRENT_DATE);

DELETE FROM alunos
WHERE id = 1;

SELECT * FROM matriculas;

-- O problema aconteceu porque o registro inserido tentou assumir o estado 'PENDENTE', o qual não consta na lista de opções permitidas pela regra de validação restritiva (que aceita apenas ATIVA, CANCELADA, CONCLUIDA e TRANCADA). Como o dado fornecido não correspondia a nenhuma das alternativas aceitas, o gerenciador barrou a operação.

-- 42. Modifica a coluna de associação para aceitar valores nulos, redefine a chave estrangeira aplicando o comportamento de autocompletar com nulo na exclusão, realiza novos cadastros e confere os dados
ALTER TABLE matriculas ALTER COLUMN curso_id DROP NOT NULL;
ALTER TABLE matriculas DROP CONSTRAINT fk_matriculas_cursos;
ALTER TABLE matriculas ADD CONSTRAINT fk_matriculas_cursos FOREIGN KEY(curso_id) REFERENCES cursos(id) ON DELETE SET NULL;
INSERT INTO cursos (id, nome, carga_horaria_total) VALUES(2, 'Programação WEB', 80);
INSERT INTO matriculas (id, aluno_id, curso_id, data_matricula, situacao) VALUES(2, 1, 2, '2026-09-21', 'ATIVA');
DELETE FROM cursos WHERE id = 2;

select * from cursos;
select * from matriculas;
-- Após a remoção do registro de curso correspondente ao identificador 2, o campo respectivo na tabela dependente foi automaticamente convertido para nulo, conforme estabelecido pela regra de configuração.

-- 43. Configura a restrição de restrição na exclusão do relacionamento, insere registros de teste e tenta efetuar a remoção do curso associado
ALTER TABLE matriculas DROP CONSTRAINT fk_matriculas_cursos;
ALTER TABLE matriculas ADD CONSTRAINT fk_matriculas_cursos FOREIGN KEY(curso_id) REFERENCES cursos(id) ON DELETE RESTRICT;
INSERT INTO cursos (id, nome, carga_horaria_total) VALUES(3, 'Estrutura de Dados', 60);
INSERT INTO matriculas (id, aluno_id, curso_id, data_matricula, situacao) VALUES(3, 1, 3, '2026-10-03', 'ATIVA');
DELETE FROM cursos WHERE id = 3;

SELECT * FROM cursos;
SELECT * FROM matriculas;

-- A exclusão do registro principal foi impedida pelo sistema. Essa ocorrência se deve ao fato de que a diretiva de restrição proíbe apagar uma informação primária enquanto houver dependências atreladas a ela. Para prosseguir com a remoção, seria necessário eliminar primeiro as matrículas vinculadas.

-- 44. Comportamento das regras de integridade referencial:
-- ON DELETE CASCADE: assegura que, ao eliminar o registro principal, todas as linhas dependentes a ele também sejam apagadas de forma automática.
-- ON DELETE SET NULL: define que, caso o elemento superior seja excluído, os campos correspondentes nas tabelas filhas passam a armazenar valores nulos.
-- ON DELETE RESTRICT: bloqueia a remoção do dado principal caso existam registros secundários vinculados, exigindo a limpeza prévia dos dependentes.

-- 45. Altera o vínculo para atualizar em cascata o identificador do curso, insere dados de teste, modifica a chave primária do curso e avalia o impacto na tabela dependente
ALTER TABLE matriculas DROP CONSTRAINT fk_matriculas_cursos;
ALTER TABLE matriculas ADD CONSTRAINT fk_matriculas_cursos FOREIGN KEY(curso_id) REFERENCES cursos(id) ON UPDATE CASCADE;
INSERT INTO cursos (id, nome, carga_horaria_total) VALUES (10, 'Redes de Computadores', 60);
INSERT INTO matriculas (id, aluno_id, curso_id, data_matricula, situacao) VALUES (10, 1, 10, '2026-10-09', 'ATIVA');
UPDATE cursos SET id = 20 WHERE id = 10;
SELECT * FROM matriculas;
SELECT * FROM cursos;

-- A atualização em cascata modificou automaticamente o valor referenciado na tabela de inscrições, preservando a coerência do vínculo. Sem essa diretriz, a operação geraria uma falha de integridade, pois a matrícula passaria a apontar para um código inexistente.

-- 46. Cria uma tabela de categorias, ajusta a coluna identificadora para autoincremento padrão, adiciona registros de teste e exibe o resultado consolidados
CREATE TABLE categorias (
id INTEGER,
nome VARCHAR(100)
);

ALTER TABLE categorias ALTER COLUMN id SET NOT NULL;
ALTER TABLE categorias ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY;

INSERT INTO categorias (nome) VALUES ('Tecnologia');
INSERT INTO categorias (nome) VALUES ('Administração');

SELECT * FROM categorias;

-- Antes de aplicar a diretriz de geração automática de identidade, foi obrigatório estipular a restrição de preenchimento obrigatório para evitar conflitos. Os códigos numéricos gerados decorrem da sequência controlada pelo sistema, iniciando em um e incrementando sucessivamente a cada nova inclusão.

-- 47. Insere uma nova coluna condicionalmente na tabela de estudantes e testa a execução repetida do comando
ALTER TABLE alunos ADD COLUMN IF NOT EXISTS observacao VARCHAR(200);
-- Ao rodar a instrução pela segunda vez, a cláusula condicional impede novos erros e emite apenas um aviso informativo de que a estrutura já se encontra presente.

-- 48. Remove a coluna de observações de forma segura verificando sua existência prévia
ALTER TABLE alunos DROP COLUMN IF EXISTS observacao;
-- Na execução subsequente, como o campo já havia sido excluído, o sistema apenas notifica que a coluna não foi localizada, evitando falhas de execução e dispensando verificações manuais complexas.

-- 49. Adiciona múltiplos campos estruturais de uma só vez na tabela de discentes através de um único comando de alteração
ALTER TABLE alunos ADD COLUMN cidade VARCHAR(100), ADD COLUMN estado CHAR(2), ADD COLUMN cep VARCHAR(9);

-- 50. Modifica simultaneamente diversas características de colunas diferentes utilizando uma única instrução de alteração
ALTER TABLE alunos ALTER COLUMN cidade TYPE VARCHAR(150), ALTER COLUMN estado SET NOT NULL, ALTER COLUMN cep SET DEFAULT 'SP';

-- 51. Realiza ajustes estruturais completos em uma tabela de produtos preexistente
CREATE TABLE produtos (
codigo INTEGER,
nome VARCHAR(40),
preco VARCHAR(20),
estoque INTEGER,
categoria VARCHAR(30)
);
-- 1 - Define o código como chave primária da relação
ALTER TABLE produtos ADD CONSTRAINT pk_produtos PRIMARY KEY(codigo);
-- 2 - Expande a capacidade do campo descritivo do produto
ALTER TABLE produtos ALTER COLUMN nome TYPE VARCHAR(120);
-- 3 - Converte o campo de preço para formato numérico monetário adequado
ALTER TABLE produtos ALTER COLUMN preco TYPE NUMERIC(10, 2) USING preco:: NUMERIC(10, 2);
-- 4 - Adiciona uma validação para impedir valores monetários negativos
ALTER TABLE produtos ADD CONSTRAINT ck_produtos_preco CHECK(preco >= 0);
-- 5 - Insere uma regra para evitar quantidades de estoque inferiores a zero
ALTER TABLE produtos ADD CONSTRAINT ck_produtos_estoque CHECK(estoque >= 0);
-- 6 - Modifica o nome da coluna de código identificador para id
ALTER TABLE produtos RENAME COLUMN codigo TO id;
-- 7 - Insere o indicador booleano de atividade com valor padrão verdadeiro
ALTER TABLE produtos ADD COLUMN ativo BOOLEAN DEFAULT TRUE;
-- 8 - Estabelece a obrigatoriedade de preenchimento para o nome do produto
ALTER TABLE produtos ALTER COLUMN nome SET NOT NULL;

-- 52. Corrige e normaliza o esquema de um banco de dados corporativo existente
CREATE TABLE departamentos (
id INTEGER,
nome VARCHAR(100)
);

CREATE TABLE funcionarios (
id INTEGER,
nome VARCHAR(100),
email VARCHAR(100),
salario NUMERIC(10,2),
departamento_id INTEGER
);
-- 9 - Atribui as chaves principais para as respectivas tabelas
ALTER TABLE departamentos ADD CONSTRAINT pk_departamento PRIMARY KEY(id);
ALTER TABLE funcionarios ADD CONSTRAINT pk_funcionarios PRIMARY KEY(id);
-- 10 - Torna obrigatório o preenchimento dos nomes nos cadastros
ALTER TABLE departamentos ALTER COLUMN nome SET NOT NULL;
ALTER TABLE funcionarios ALTER COLUMN nome SET NOT NULL;
-- 11 - Garante a exclusividade dos endereços de correio eletrônico dos colaboradores
ALTER TABLE funcionarios ADD CONSTRAINT uk_funcionarios_email UNIQUE(email);
-- 12 - Insere uma verificação para bloquear vencimentos salariais negativos
ALTER TABLE funcionarios ADD CONSTRAINT ck_funcionarios_salario CHECK(salario >= 0);
-- 13 - Configura o relacionamento estrutural entre colaboradores e setores
ALTER TABLE funcionarios ADD CONSTRAINT fk_funcionarios_departamentos FOREIGN KEY(departamento_id) REFERENCES departamentos(id);
-- 14 - Ajusta a regra relacional para impedir a exclusão de setores vinculados a funcionários ativos
ALTER TABLE funcionarios DROP CONSTRAINT fk_funcionarios_departamentos;
ALTER TABLE funcionarios ADD CONSTRAINT fk_funcionarios_departamentos FOREIGN KEY (departamento_id) REFERENCES departamentos (id) ON DELETE RESTRICT;
-- 15 - Adiciona o campo referente à data de admissão dos funcionários
ALTER TABLE funcionarios ADD COLUMN data_admissao DATE;
-- 16 - Define a data corrente do sistema como valor padrão para admissões
ALTER TABLE funcionarios ALTER COLUMN data_admissao SET DEFAULT CURRENT_DATE;

SELECT * FROM departamentos;
SELECT * FROM funcionarios;

-- 53. Refatora um modelo de vendas e clientes utilizando exclusivamente comandos de alteração estrutural
CREATE TABLE clientes (
codigo INTEGER,
nome VARCHAR(50),
email VARCHAR(50)
);

CREATE TABLE pedidos (
codigo INTEGER,
cliente INTEGER,
data_pedido DATE,
valor VARCHAR(20),
status VARCHAR(20)
);
-- 17 - Padroniza os identificadores principais alterando o nome para id
ALTER TABLE clientes RENAME COLUMN codigo TO id;
ALTER TABLE pedidos RENAME COLUMN codigo TO id;
-- 18 - Cria as restrições de chave primária para clientes e pedidos
ALTER TABLE clientes ADD CONSTRAINT pk_clientes PRIMARY KEY(id);
ALTER TABLE pedidos ADD CONSTRAINT pk_pedidos PRIMARY KEY(id);
-- 19 - Amplia o limite de caracteres do nome do cliente para cento e cinquenta
ALTER TABLE clientes ALTER COLUMN nome TYPE VARCHAR(150);
-- 20 - Torna o preenchimento do nome do cliente obrigatório
ALTER TABLE clientes ALTER COLUMN nome SET NOT NULL;
-- 21 - Assegura a unicidade do e-mail no cadastro de clientes
ALTER TABLE clientes ADD CONSTRAINT uk_clientes_email UNIQUE(email);
-- 22 - Converte o formato do valor do pedido para tipo numérico decimal preciso
ALTER TABLE pedidos ALTER COLUMN valor TYPE NUMERIC(10, 2) USING valor::NUMERIC(10, 2);
-- 23 - Insere uma restrição para evitar valores monetários negativos nos pedidos
ALTER TABLE pedidos ADD CONSTRAINT ck_pedidos_valor CHECK(valor >= 0);
-- 24 - Renomeia o campo de referência do cliente para cliente_id
ALTER TABLE pedidos RENAME COLUMN cliente TO cliente_id;
-- 25 - Estabelece o vínculo de chave estrangeira entre as tabelas de pedidos e clientes
ALTER TABLE pedidos ADD CONSTRAINT fk_pedidos_clientes FOREIGN KEY(cliente_id) REFERENCES clientes(id);
-- 26 - Aplica a diretriz restritiva na exclusão de clientes com pedidos vinculados
ALTER TABLE pedidos DROP CONSTRAINT fk_pedidos_clientes;
ALTER TABLE pedidos ADD CONSTRAINT fk_pedidos_clientes FOREIGN KEY(cliente_id) REFERENCES clientes(id) ON DELETE RESTRICT;
-- 27 - Atribui 'PENDENTE' como estado padrão inicial para novos pedidos
ALTER TABLE pedidos ALTER COLUMN status SET DEFAULT 'PENDENTE';
-- 28 - Restringe os estados possíveis do pedido a um conjunto fechado de opções válidas
ALTER TABLE pedidos ADD CONSTRAINT ck_pedidos_status CHECK(status IN('PENDENTE', 'PAGO', 'CANCELADO', 'ENVIADO'));
-- 29 - Adiciona a coluna de controle para a data de envio dos pedidos
ALTER TABLE pedidos ADD COLUMN data_envio DATE;
-- 30 - Insere a coluna indicadora de status ativo no cadastro de clientes com valor padrão verdadeiro
ALTER TABLE clientes ADD COLUMN ativo BOOLEAN DEFAULT TRUE;
-- 31 - Realiza a carga inicial de dados de teste para clientes e pedidos
INSERT INTO clientes (id, nome, email) VALUES(1, 'Ana Beatriz Souza', 'ana.souza@gmail.com'),
(2, 'Carlos Eduardo Lima', 'carlos.lima@gmail.com'), (3, 'Mariana Alves Costa', 'mariana.costa@gmail.com'),
(4, 'João Pedro Ferreira', 'joao.ferreira@gmail.com'), (5, 'Larissa Menezes', 'larissa.menezes@gmail.com');
INSERT INTO pedidos (id, cliente_id, data_pedido, valor, status, data_envio) VALUES(1, 1, '2026-09-01', 150.00, 'PAGO', '2026-09-03'),
(2, 1, '2026-09-05', 89.90, 'ENVIADO', '2026-09-07'), (3, 2, '2026-09-08', 230.50, 'PENDENTE', NULL),
(4, 2, '2026-09-12', 45.00, 'CANCELADO', NULL), (5, 3, '2026-09-15', 320.00, 'PAGO', '2026-09-17'),
(6, 3, '2026-09-20', 75.30, 'PENDENTE', NULL), (7, 1, '2026-09-25', 410.00, 'ENVIADO', '2026-09-27'),
(8, 4, '2026-09-28', 60.00, 'PENDENTE', NULL), (9, 2, '2026-10-01', 199.99, 'PAGO', '2026-10-03'),
(10, 3, '2026-10-05', 120.00, 'PENDENTE', NULL);
SELECT * FROM clientes;
SELECT * FROM pedidos;
-- 32 - Executa operações de atualização de dados nos registros de teste
UPDATE pedidos SET status = 'PAGO' WHERE id = 3;
UPDATE clientes SET email = 'ana.bia@gmail.com' WHERE id = 1;
UPDATE pedidos SET data_envio = '2026-10-03' WHERE id = 8;
SELECT * FROM clientes;
SELECT * FROM pedidos;
-- 33 - Executa exclusões pontuais de registros conforme regras operacionais
DELETE FROM pedidos WHERE id = 4;
DELETE FROM clientes WHERE id = 5;
DELETE FROM pedidos WHERE status = 'ENVIADO';
SELECT * FROM pedidos;
SELECT * FROM clientes;
-- 34 - Observações acerca das remoções efetuadas ou recusadas:
-- Nenhuma das tentativas de exclusão sofreu rejeição direta nesta etapa. O bloqueio por restrição ocorreria caso houvesse tentativa de apagar um cliente associado a pedidos ativos, devido à proteção impuesta pela chave estrangeira.