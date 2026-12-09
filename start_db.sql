/* 
======================================================================================================
tabelas de beneficios, planos e tabela intermediaria
=====================================================================================================
*/
create table if not exists beneficio(
beneficio_id int,
caracteristica varchar(60) unique not null
);

ALTER TABLE beneficio
ADD CONSTRAINT beneficio_pk
PRIMARY KEY (beneficio_id);

create table if not exists plano_beneficio(
plano_fk int not null,
beneficio_fk int not null
);

ALTER TABLE plano_beneficio
ADD CONSTRAINT plano_beneficio_pk
PRIMARY KEY (plano_fk, beneficio_fk);

create table if not exists plano(
plano_id int,
nome varchar(120) not null,
valor decimal(10, 2) not null
);

ALTER TABLE plano
ADD CONSTRAINT plano_pk
PRIMARY KEY (plano_id);

ALTER TABLE plano_beneficio
ADD CONSTRAINT plano_beneficio_plano_fk
FOREIGN KEY (plano_fk) REFERENCES plano(plano_id);

ALTER TABLE plano_beneficio
ADD CONSTRAINT plano_beneficio_beneficio_fk
FOREIGN KEY (beneficio_fk) REFERENCES beneficio(beneficio_id);

/* 
======================================================================================================
tabelas treino, exercicios e treino_exercicio
=====================================================================================================
*/
create table if not exists treino (
    treino_id int,
    aluno_fk int not null
);

create table if not exists exercicios (
    exercicio_id int,
    nome varchar(60) not null
);

create table if not exists treino_exercicio (
    treino_exercicio_id int,
    treino_fk int not null,
    exercicio_fk int not null,
    series int not null,
    repeticoes int not null
);

--(pk)
alter table treino
add constraint pk_treino primary key (treino_id);

alter table exercicios
add constraint pk_exercicios primary key (exercicio_id);

alter table treino_exercicio
add constraint pk_treino_exercicio primary key (treino_exercicio_id);

-- (unique)
alter table treino
add constraint uk_treino_aluno unique (aluno_fk);

-- (fk)
alter table treino
add constraint fk_treino_aluno
foreign key (aluno_fk) references aluno (aluno_id);

alter table treino_exercicio
add constraint fk_treino_exercicio_treino
foreign key (treino_fk) references treino (treino_id);

alter table treino_exercicio
add constraint fk_treino_exercicio_exercicio
foreign key (exercicio_fk) references exercicios (exercicio_id);

/* 
======================================================================================================
tabelas perosnal e especialidade
=====================================================================================================
*/
create table if not exists especialidade(
    especialidade_id INT,
    nome varchar(60) NOT NULL
);

-- (pk)
alter table especialidade
add constraint especialidade_pk primary KEY(especialidade_id);

create table if not exists personal(
    personal_id INT,
    cpf varchar(11) NOT NULL,
    especialidade_fk INT NOT NULL
);

-- (pk)
alter table personal
add constraint personal_pk primary KEY(personal_id);

-- (unique)
alter table personal
add constraint uk_cpf_personal unique (cpf);

-- (fk)
alter table personal
add constraint especialidade_fk
foreign key (especialidade_fk) references especialidade (especialidade_id);