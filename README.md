crie um banco de dados antes de rodar o script


tabela > beneficio:
--beneficio_id
--caracteristica varchar(60) UNIQUE

tabela intermediaria > plano_beneficio:
--beneficio_id
--plano_id 
<unica composta>

tabela > plano:
--plano_id
--nome not null
--valor (decimal) not null

tabela > especialidade:
--especialidade_id
--nome not null

tabela > personal:
--personal_id
--cpf
--especialidade_fk FK not null

tabela > aluno:
--nome not null
--plano_fk 0:1
--personal_fk FK 0:1

tabela > exercicios:
--nome

tabela > treino_exercicio:
--treino_exercicio_id
--treino_fk 1:N obrigatorio
-- exercicio_fk 1:N obrigatorio
--series int not null
--repetições int not null

tabela > treino:
--treino_id
--aluno_fk FK 1:1

tabela > pagamentos:
--pagamento_id
--aluno_fk 1:N
--data_quitação (constraint unique aluno_fk por mes)
–plano_fk 1:N obrigatorio
–valor_pago decimal obrigatorio

