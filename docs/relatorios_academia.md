| Nº | O que a consulta deve usar | Pergunta (Academia) | Tabelas |
|---|---|---|---|
| 1 | INNER JOIN entre 2 tabelas, com LIKE | Quais alunos estão em planos cujo nome começa com "Pre" (Premium)? | `aluno`, `plano` |
| 2 | JOIN entre 3 ou mais tabelas | Quem pagou, qual plano estava pagando e em que data? | `aluno`, `pagamento`, `plano` |
| 3 | JOIN passando pela tabela associativa do N:N | Quais benefícios cada plano oferece? | `plano`, `plano_beneficio`, `beneficio` |
| 4 | LEFT JOIN mantendo quem não tem correspondência | Quantos alunos cada personal atende, incluindo os que não têm nenhum? | `personal`, `aluno` |
| 5 | LEFT JOIN com IS NULL | Quais alunos nunca tiveram nenhum pagamento registrado? | `aluno`, `pagamento` |
| 6 | JOIN com função de agregação e GROUP BY | Qual a receita total arrecadada por plano? | `pagamento`, `plano` |
| 7 | JOIN com GROUP BY e HAVING | Quais alunos têm mais de 2 pagamentos quitados? | `aluno`, `pagamento` |
| 8 | Subconsulta no WHERE com IN ou NOT IN | Quais alunos nunca tiveram o exercício "Agachamento livre" no treino? | `aluno`, `treino`, `treino_exercicio` |
| 9 | Subconsulta no SELECT ou no FROM | Quais pagamentos quitados ficaram acima do valor médio pago? | `pagamento` |




1
select a.nome as Aluno, p.nome 
from aluno a
inner join plano p 
on a.plano_fk  = p.plano_id
and
p.nome like 'Pre%';

2
select a.nome as Aluno, p.nome as Plano, p2.data_quitacao 
from aluno a
inner join plano p 
on a.plano_fk  = p.plano_id
inner join pagamento p2 
on p2.aluno_fk  = a.aluno_id  and p2.data_quitacao is not null;

3
select p.nome as Plano, b.caracteristica as Beneficio
from plano p 
inner join plano_beneficio pb 
on p.plano_id = pb.plano_fk 
inner join beneficio b 
on b.beneficio_id = pb.beneficio_fk ;

4
select p.cpf, count(a.aluno_id) as Total_alunos
from personal p 
left join aluno a 
on p.personal_id = a.personal_fk 
group by p.cpf ;

5
select a.nome --error
from aluno a 
left join pagamento p 
on p.aluno_fk = a.aluno_id 
where p.data_quitacao is null;


6
select p2.nome as Plano,sum(p.valor_pago ) as Receita
from pagamento p 
inner join plano p2 
on p.plano_fk = p2.plano_id 
group by p.plano_fk , p2.nome ;


7
select a.aluno_id, a.nome, COUNT(p.pagamento_id) as total_pagamentos
from aluno a 
inner join pagamento p 
on p.aluno_fk  = a.aluno_id 
group by a.aluno_id 
having count(p.pagamento_id )> 2
;
8
select a.aluno_id, a.nome
from aluno a
where a.aluno_id NOT IN (
select t.aluno_fk
from treino t
inner join treino_exercicio te 
    on t.treino_id = te.treino_fk
inner join exercicios e 
    on te.exercicio_fk = e.exercicio_id
where e.nome = 'Agachamento livre'
and t.aluno_fk is not null 
);




9
select a.nome as Aluno,
       p.data_quitacao,
       p.valor_pago,
       (select round(avg(valor_pago), 2)
        from pagamento
        where data_quitacao is not null) as media_geral
from pagamento p
inner join aluno a
on a.aluno_id = p.aluno_fk
where p.data_quitacao is not null
  and p.valor_pago > (select avg(valor_pago)
                      from pagamento
                      where data_quitacao is not null);


