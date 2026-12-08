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
xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
=====================================================================================================
*/
