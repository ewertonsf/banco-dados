CREATE SCHEMA banco_escolar AUTHORIZATION postgres;

CREATE TABLE banco_escolar.cursos (
	id_curso serial4 NOT NULL,
	nome varchar(100) NOT NULL,
	nivel varchar(50) NULL,
	carga_horaria_total int4 NULL,
	id_departamento int4 NULL,
	modalidade varchar(50) NULL,
	CONSTRAINT cursos_pkey PRIMARY KEY (id_curso)
);


CREATE TABLE banco_escolar.professores (
	id_professor serial4 NOT NULL,
	nome varchar(100) NOT NULL,
	email varchar(100) NULL,
	titulacao varchar(100) NULL,
	id_departamento int4 NULL,
	regime_trabalho varchar(50) NULL,
	CONSTRAINT professores_email_key UNIQUE (email),
	CONSTRAINT professores_pkey PRIMARY KEY (id_professor)
);


CREATE TABLE banco_escolar.alunos (
	id_aluno serial4 NOT NULL,
	nome varchar(100) NOT NULL,
	data_nascimento date NULL,
	cpf varchar(14) NULL,
	email varchar(100) NULL,
	telefone varchar(20) NULL,
	id_curso int4 NULL,
	data_ingresso date NULL,
	status varchar(30) NULL,
	CONSTRAINT alunos_cpf_key UNIQUE (cpf),
	CONSTRAINT alunos_email_key UNIQUE (email),
	CONSTRAINT alunos_pkey PRIMARY KEY (id_aluno),
	CONSTRAINT alunos_id_curso_fkey FOREIGN KEY (id_curso) REFERENCES banco_escolar.cursos(id_curso)
);


CREATE TABLE banco_escolar.disciplinas (
	id_disciplina serial4 NOT NULL,
	codigo varchar(20) NOT NULL,
	nome varchar(100) NOT NULL,
	carga_horaria int4 NULL,
	id_curso int4 NULL,
	id_departamento int4 NULL,
	creditos int4 NULL,
	CONSTRAINT disciplinas_codigo_key UNIQUE (codigo),
	CONSTRAINT disciplinas_pkey PRIMARY KEY (id_disciplina),
	CONSTRAINT disciplinas_id_curso_fkey FOREIGN KEY (id_curso) REFERENCES banco_escolar.cursos(id_curso)
);


CREATE TABLE banco_escolar.turmas (
	id_turma serial4 NOT NULL,
	id_disciplina int4 NULL,
	id_professor int4 NULL,
	id_periodo_letivo int4 NULL,
	id_sala int4 NULL,
	codigo_turma varchar(20) NOT NULL,
	vagas int4 NULL,
	CONSTRAINT turmas_codigo_turma_key UNIQUE (codigo_turma),
	CONSTRAINT turmas_pkey PRIMARY KEY (id_turma),
	CONSTRAINT turmas_id_disciplina_fkey FOREIGN KEY (id_disciplina) REFERENCES banco_escolar.disciplinas(id_disciplina),
	CONSTRAINT turmas_id_professor_fkey FOREIGN KEY (id_professor) REFERENCES banco_escolar.professores(id_professor)
);


CREATE TABLE banco_escolar.matriculas (
	id_matricula serial4 NOT NULL,
	id_aluno int4 NULL,
	id_turma int4 NULL,
	data_matricula date NULL,
	situacao varchar(30) NULL,
	nota_final numeric(5, 2) NULL,
	frequencia int4 NULL,
	CONSTRAINT matriculas_pkey PRIMARY KEY (id_matricula),
	CONSTRAINT matriculas_id_aluno_fkey FOREIGN KEY (id_aluno) REFERENCES banco_escolar.alunos(id_aluno),
	CONSTRAINT matriculas_id_turma_fkey FOREIGN KEY (id_turma) REFERENCES banco_escolar.turmas(id_turma)
);