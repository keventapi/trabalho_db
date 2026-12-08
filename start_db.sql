/* 
======================================================================================================
tabelas de beneficios, planos e tabela intermediaria
=====================================================================================================
*/
create table if not exists plano_beneficio(
plano_beneficio_id int,
caracteristica varchar(60) unique not null
);

ALTER TABLE plano_beneficio
ADD CONSTRAINT plano_beneficio_pk
PRIMARY KEY (plano_beneficio_id);

create table if not exists plano_plano_beneficio(
plano_fk int,
plano_beneficio_fk int
);

ALTER TABLE plano_plano_beneficio
ADD CONSTRAINT plano_plano_beneficio_pk
PRIMARY KEY (plano_fk, plano_beneficio_fk);

create table if not exists plano(
plano_id int,
nome varchar(120),
valor decimal(10, 2)
);

ALTER TABLE plano
ADD CONSTRAINT plano_pk
PRIMARY KEY (plano_id);

ALTER TABLE plano_plano_beneficio
ADD CONSTRAINT plano_plano_beneficio_plano_fk
FOREIGN KEY (plano_fk) REFERENCES plano(plano_id);

ALTER TABLE plano_plano_beneficio
ADD CONSTRAINT plano_plano_beneficio_plano_beneficio_fk
FOREIGN KEY (plano_beneficio_fk) REFERENCES plano_beneficio(plano_beneficio_id);

/* 
======================================================================================================
xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
=====================================================================================================
*/
