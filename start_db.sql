/*
======================================================================================================
tabelas de beneficios, planos e tabela intermediaria
=====================================================================================================
*/
create table if not exists beneficio (
    beneficio_id int,
    caracteristica varchar(60) not null
);

create table if not exists plano (
    plano_id int,
    nome varchar(60) not null,
    valor decimal(10, 2) not null
);

create table if not exists plano_beneficio (
    plano_fk int not null,
    beneficio_fk int not null
);

-- (pk)
alter table beneficio
add constraint pk_beneficio primary key (beneficio_id);

alter table plano
add constraint pk_plano primary key (plano_id);

alter table plano_beneficio
add constraint pk_plano_beneficio primary key (plano_fk, beneficio_fk);

-- (unique)
alter table beneficio
add constraint uk_beneficio_caracteristica unique (caracteristica);

-- (fk)
alter table plano_beneficio
add constraint fk_plano_beneficio_plano
foreign key (plano_fk) references plano (plano_id);

alter table plano_beneficio
add constraint fk_plano_beneficio_beneficio
foreign key (beneficio_fk) references beneficio (beneficio_id);

/*
======================================================================================================
tabelas personal e especialidade
=====================================================================================================
*/
create table if not exists especialidade (
    especialidade_id int,
    nome varchar(60) not null
);

create table if not exists personal (
    personal_id int,
    cpf varchar(11) not null,
    especialidade_fk int not null
);

-- (pk)
alter table especialidade
add constraint pk_especialidade primary key (especialidade_id);

alter table personal
add constraint pk_personal primary key (personal_id);

-- (unique)
alter table personal
add constraint uk_personal_cpf unique (cpf);

-- (fk)
alter table personal
add constraint fk_personal_especialidade
foreign key (especialidade_fk) references especialidade (especialidade_id);

/*
======================================================================================================
tabelas aluno e pagamento
=====================================================================================================
*/
create table if not exists aluno (
    aluno_id int,
    nome varchar(60) not null,
    plano_fk int,
    personal_fk int
);

create table if not exists pagamento (
    pagamento_id int,
    aluno_fk int not null,
    plano_fk int not null,
    data_quitacao date,
    valor_pago decimal(10, 2) not null
);

-- (pk)
alter table aluno
add constraint pk_aluno primary key (aluno_id);

alter table pagamento
add constraint pk_pagamento primary key (pagamento_id);

-- (fk)
alter table aluno
add constraint fk_aluno_plano
foreign key (plano_fk) references plano (plano_id);

alter table aluno
add constraint fk_aluno_personal
foreign key (personal_fk) references personal (personal_id);

alter table pagamento
add constraint fk_pagamento_aluno
foreign key (aluno_fk) references aluno (aluno_id);

alter table pagamento
add constraint fk_pagamento_plano
foreign key (plano_fk) references plano (plano_id);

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

-- (pk)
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
