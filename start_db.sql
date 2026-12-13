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

-- unique
create unique index if not exists uk_pagamento_aluno_ano_mes
on pagamento
nulls not distinct (
    aluno_fk,
    (date_trunc('month', data_quitacao)::date)
);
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

/*INSERTS-POPULANDO O BANCO*/


insert into beneficio (beneficio_id, caracteristica) values
(1, 'Acesso à musculação'),
(2, 'Aulas coletivas'),
(3, 'Avaliação física mensal'),
(4, 'Acesso à área de piscina'),
(5, 'Sauna'),
(6, 'Armário privativo'),
(7, 'Acompanhamento nutricional'),
(8, 'Estacionamento gratuito');


insert into plano (plano_id, nome, valor) values
(1, 'Básico', 79.90),
(2, 'Intermediário', 119.90),
(3, 'Premium', 169.90),
(4, 'Trimestral', 299.90),
(5, 'Anual VIP', 1199.90);


insert into plano_beneficio (plano_fk, beneficio_fk) values
(1, 1), (1, 2), (1, 3),
(2, 1), (2, 2), (2, 3), (2, 6),
(3, 1), (3, 2), (3, 3), (3, 4), (3, 5), (3, 6),
(4, 1), (4, 2), (4, 3), (4, 4), (4, 6),
(5, 1), (5, 2), (5, 3), (5, 4), (5, 5), (5, 6), (5, 7);


insert into especialidade (especialidade_id, nome) values
(1, 'Hipertrofia'),
(2, 'Treinamento funcional'),
(3, 'Emagrecimento'),
(4, 'Reabilitação'),
(5, 'Condicionamento esportivo'),
(6, 'Pilates');



insert into personal (personal_id, cpf, especialidade_fk) values
(1, '11122233344', 1),
(2, '22233344455', 2),
(3, '33344455566', 3),
(4, '44455566677', 4),
(5, '55566677788', 5),
(6, '66677788899', 1),
(7, '77788899900', 2),
(8, '88899900011', 3),
(9, '99900011122', 1),
(10, '00011122233', 4);


insert into aluno (aluno_id, nome, plano_fk, personal_fk) values
(1, 'Ana Beatriz Lima', 2, 1),
(2, 'Bruno Henrique Souza', 1, 2),
(3, 'Carla Fernandes', 3, 1),
(4, 'Daniel Oliveira', 2, 3),
(5, 'Eduarda Martins', 3, 4),
(6, 'Felipe Costa', 1, null),
(7, 'Gabriela Nogueira', 4, 5),
(8, 'Henrique Alves', 2, 2),
(9, 'Isabela Rocha', 3, 6),
(10, 'João Pedro Santos', 1, 3),
(11, 'Karina Mendes', null, null),
(12, 'Lucas Ribeiro', 2, null),
(13, 'Mariana Teixeira', 4, 7),
(14, 'Nicolas Barbosa', null, 8);


insert into pagamento (pagamento_id, aluno_fk, plano_fk, data_quitacao, valor_pago) values
(1, 1, 2, '2026-09-05', 119.90),
(2, 1, 2, '2026-10-05', 119.90),
(3, 1, 2, '2026-11-05', 119.90),
(4, 2, 1, '2026-09-10', 79.90),
(5, 2, 1, '2026-10-12', 79.90),
(6, 3, 3, '2026-09-03', 169.90),
(7, 3, 3, '2026-10-03', 169.90),
(8, 3, 3, '2026-11-04', 169.90),
(9, 4, 2, '2026-10-08', 119.90),
(10, 4, 2, '2026-11-09', 119.90),
(11, 5, 3, '2026-09-15', 169.90),
(12, 5, 3, '2026-10-15', 169.90),
(13, 5, 3, '2026-11-16', 169.90),
(14, 7, 4, '2026-09-01', 299.90),
(15, 7, 4, '2026-12-01', 299.90),
(16, 8, 2, '2026-10-20', 119.90),
(17, 8, 2, '2026-11-20', 119.90),
(18, 9, 3, '2026-11-07', 169.90),
(19, 9, 3, null, 0.00),
(20, 10, 1, '2026-10-25', 79.90),
(21, 10, 1, '2026-11-25', 79.90),
(22, 13, 4, '2026-10-02', 299.90),
(23, 13, 4, null, 0.00),
(24, 2, 1, null, 0.00);


insert into exercicios (exercicio_id, nome) values
(1, 'Supino reto'),
(2, 'Agachamento livre'),
(3, 'Leg press'),
(4, 'Remada curvada'),
(5, 'Desenvolvimento com halteres'),
(6, 'Rosca direta'),
(7, 'Tríceps pulley'),
(8, 'Levantamento terra'),
(9, 'Prancha abdominal'),
(10, 'Elevação pélvica'),
(11, 'Puxada frontal'),
(12, 'Cadeira extensora'),
(13, 'Burpee'),
(14, 'Corrida na esteira'),
(15, 'Remo ergométrico');


insert into treino (treino_id, aluno_fk) values
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 13);

insert into treino_exercicio (treino_exercicio_id, treino_fk, exercicio_fk, series, repeticoes) values
(1, 1, 1, 4, 10),
(2, 1, 4, 3, 12),
(3, 1, 5, 3, 12),
(4, 1, 7, 3, 15),
(5, 2, 2, 4, 12),
(6, 2, 3, 3, 15),
(7, 2, 12, 3, 15),
(8, 3, 1, 4, 8),
(9, 3, 2, 4, 8),
(10, 3, 8, 5, 5),
(11, 3, 11, 3, 12),
(12, 4, 2, 3, 12),
(13, 4, 3, 3, 15),
(14, 4, 10, 4, 12),
(15, 5, 10, 4, 15),
(16, 5, 2, 3, 15),
(17, 5, 9, 3, 20),
(18, 6, 1, 3, 10),
(19, 6, 6, 3, 12),
(20, 6, 7, 3, 12),
(21, 7, 8, 5, 5),
(22, 7, 4, 4, 10),
(23, 7, 11, 4, 10),
(24, 7, 6, 3, 12),
(25, 8, 3, 3, 15),
(26, 8, 12, 3, 15),
(27, 8, 9, 3, 20),
(28, 9, 10, 4, 12),
(29, 9, 3, 4, 10),
(30, 9, 9, 3, 20),
(31, 9, 2, 3, 12),
(32, 10, 5, 4, 10),
(33, 10, 6, 3, 12),
(34, 10, 7, 3, 12),
(35, 11, 1, 4, 8),
(36, 11, 2, 4, 8),
(37, 11, 4, 3, 10),
(38, 11, 8, 4, 6);



