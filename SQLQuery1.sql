CREATE DATABASE dados_senai;
USE dados_senai;


CREATE TABLE alunos (
id INT PRIMARY KEY IDENTITY(1,1),
nome VARCHAR (255),
);

SELECT * FROM alunos; 

CREATE TABLE professores (
id INT PRIMARY KEY IDENTITY(1,1),
nome VARCHAR (255),
salario INT
);

SELECT * FROM professores;

CREATE TABLE  cursos(
id INT PRIMARY KEY IDENTITY(1,1),
nome VARCHAR (255),
carga_horaria VARCHAR (255),
id_professor INT,
FOREIGN KEY (id_professor) REFERENCES professores(id)
);

SELECT * FROM cursos;

CREATE TABLE matriculas (
id INT PRIMARY KEY IDENTITY(1,1),
id_aluno INT,
id_curso INT,
FOREIGN KEY (id_aluno) REFERENCES alunos(id),
FOREIGN KEY (id_curso) REFERENCES cursos(id)
);

SELECT * FROM matriculas;


