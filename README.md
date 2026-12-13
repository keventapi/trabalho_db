# Sistema de Gerenciamento de Academia

Projeto acadêmico da disciplina Banco de Dados do IFRN — Campus Pau dos Ferros. O repositório contém a modelagem e a implementação de um banco relacional para organizar alunos, planos, benefícios, pagamentos e informações de treinamento, além de consultas SQL voltadas a perguntas administrativas.

O objetivo é reduzir a dispersão dessas informações e praticar levantamento de regras de negócio, modelagem conceitual e lógica, normalização, integridade referencial e consultas com junções, agregações e subconsultas.

## Escopo

O banco permite manter:

- Alunos e seus vínculos opcionais a plano e personal;
- Planos e benefícios, com associação muitos-para-muitos;
- Pagamentos vinculados a um aluno e a um plano, com data de quitação opcional;
- Personais e suas especialidades;
- Treinos associados a alunos e compostos por exercícios;
- Séries e repetições para cada associação entre treino e exercício.

## Tecnologias e ferramentas

| Tecnologia/material | Uso no projeto |
|---|---|
| SQL relacional | Criação de tabelas, restrições e inserção dos dados de exemplo. |
| SGBD PostgreSQL | Necessário para executar `start_db.sql`;
| Diagramas em PNG | Exportações do DER e do modelo lógico incluídas em `docs/diagramas/`.

## Modelagem do banco

### Modelo conceitual (DER)

O DER apresenta as entidades Aluno, Plano, Benefício, Pagamento, Personal, Especialidade, Treino e Exercício. Entre os relacionamentos estão aluno–plano, aluno–personal, aluno–pagamento, plano–pagamento, personal–especialidade, aluno–treino, plano–benefício e treino–exercício.

![Diagrama Entidade-Relacionamento](docs/diagramas/diagrama-modelo-conceitual.drawio.png)

[Abrir o DER](docs/diagramas/diagrama-modelo-conceitual.drawio.png)

### Modelo lógico

As relações 1:N são representadas por chaves estrangeiras no lado dependente. As relações N:N são representadas por `plano_beneficio` e `treino_exercicio`. A tabela de associação de exercícios armazena também `series` e `repeticoes`.

![Diagrama do modelo lógico](docs/diagramas/diagrama-modelo-logico.drawio.png)

[Abrir o modelo lógico](docs/diagramas/diagrama-modelo-logico.drawio.png)

## Tabelas implementadas

Os nomes abaixo seguem exatamente o script SQL. Em particular, a tabela implementada é `pagamento` (singular), e as colunas da associação de planos são `plano_fk` e `beneficio_fk`.

| Tabela | Finalidade |
|---|---|
| `aluno` | Identifica o aluno pelo `aluno_id`, registra o nome e referências opcionais a plano e personal. |
| `plano` | Armazena nome e valor de cada plano. |
| `beneficio` | Catálogo de características; `caracteristica` é única. |
| `plano_beneficio` | Associação N:N entre planos e benefícios, com PK composta (`plano_fk`, `beneficio_fk`). |
| `pagamento` | Registra aluno, plano, data de quitação e valor pago. A data pode ser nula. |
| `personal` | Armazena CPF único e referência obrigatória a uma especialidade. Não há campo de nome do personal. |
| `especialidade` | Catálogo de especialidades dos personais. |
| `treino` | Relaciona um treino a um aluno. `aluno_fk` é único, permitindo no máximo um treino por aluno. |
| `exercicios` | Catálogo de exercícios. |
| `treino_exercicio` | Associação N:N entre treinos e exercícios, com séries e repetições. |

As PKs e FKs são declaradas no script. Também há `UNIQUE` em `beneficio.caracteristica`, `personal.cpf` e `treino.aluno_fk`. Campos obrigatórios são indicados no próprio SQL com `NOT NULL`.

## Regras de negócio e integridade

O banco garante, por meio de campos e restrições declarados:

- Um aluno pode ter no máximo um plano e um personal associados; ambos os vínculos são opcionais.
- Cada pagamento referencia exatamente um aluno e um plano, por FKs obrigatórias.
- Cada personal referencia uma especialidade; uma especialidade pode ser usada por vários personais.
- Cada treino referencia um aluno e `UNIQUE(treino.aluno_fk)` limita a um treino por aluno.
- O mesmo par plano–benefício não pode ser repetido, pois compõe a PK de `plano_beneficio`.
- Benefício e CPF de personal não se repetem, pelas respectivas restrições `UNIQUE`.

## Consultas e relatórios

O projeto contempla os nove tipos de consulta pedidos na atividade:

| Nº | Categoria | Pergunta/objetivo |
|---:|---|---|
| 1 | `INNER JOIN` com `LIKE` | Localizar alunos associados a planos cujo nome começa com “Pre”. |
| 2 | `JOIN` de três tabelas | Consultar aluno, plano e data dos pagamentos quitados. |
| 3 | `JOIN` pela associativa N:N | Listar os benefícios de cada plano. |
| 4 | `LEFT JOIN` | Contar alunos por personal, mantendo personais sem alunos. |
| 5 | `LEFT JOIN` com `IS NULL` | Localizar alunos sem pagamento registrado. |
| 6 | Agregação com `GROUP BY` | Somar valores por plano para analisar a receita. |
| 7 | `GROUP BY` com `HAVING` | Localizar alunos com mais de dois pagamentos quitados. |
| 8 | Subconsulta no `WHERE` com `NOT IN` | Identificar alunos cujo treino não contém Agachamento livre. |
| 9 | Subconsulta no `SELECT` e no `WHERE` | Comparar pagamentos quitados com a média dos valores pagos. |

Os códigos e explicações estão no capítulo de relatórios do [documento final do projeto](docs/Trabalho%20Final%20de%20Banco%20de%20Dados%20%E2%80%94%20Sistema%20de%20Gerenciamento%20de%20Academia.pdf). O relatório documenta as consultas desenvolvidas;

## Como executar

1. Instale ou acesse o SGBD PostgresSQL.
2. Crie previamente um banco de dados vazio usando a ferramenta de administração do SGBD escolhido. `start_db.sql` não contém comando para criar ou selecionar o banco.
3. Conecte a ferramenta a esse banco e execute o arquivo [`start_db.sql`](start_db.sql) integralmente.
4. O script cria as dez tabelas, declara PKs, FKs e restrições `UNIQUE`, e em seguida insere os dados de exemplo.

Execute em um banco vazio: embora as tabelas usem `CREATE TABLE IF NOT EXISTS`, a adição de constraints e os `INSERT`s não são idempotentes, então repetir o script no mesmo banco pode falhar por nomes de restrição ou chaves já existentes.

## Estrutura do repositório

```text
.
├── README.md
├── start_db.sql
└── docs/
    ├── Trabalho Final.pdf
    ├── Trabalho Final de Banco de Dados — Sistema de Gerenciamento de Academia.pdf
    └── diagramas/
        ├── diagrama-modelo-conceitual.drawio.png
        └── diagrama-modelo-logico.drawio.png
```

- `start_db.sql` — DDL, restrições e dados de exemplo.
- `docs/Trabalho Final.pdf` — enunciado da atividade e requisitos do professor.
- `docs/Trabalho Final de Banco de Dados — Sistema de Gerenciamento de Academia.pdf` — documentação acadêmica consolidada, com regras, normalização, relatórios e apêndice SQL.
- `docs/diagramas/` — imagens dos modelos conceitual e lógico.

## Contexto acadêmico

| Campo | Informação |
|---|---|
| Instituição | Instituto Federal de Educação, Ciência e Tecnologia do Rio Grande do Norte (IFRN) |
| Campus | Pau dos Ferros |
| Disciplina | Banco de Dados |
| Professor | Thiago Henrique Freire de Oliveira |
| Integrantes | Álvaro, Jandui, Keven e Nicolas |

## Documentação complementar

- [Enunciado e requisitos da atividade](docs/Trabalho%20Final.pdf)
- [Documento final do projeto](docs/Trabalho%20Final%20de%20Banco%20de%20Dados%20%E2%80%94%20Sistema%20de%20Gerenciamento%20de%20Academia.pdf) — inclui minimundo, requisitos e regras, DER, modelo lógico, normalização, relatórios e script SQL.
- [Diagrama conceitual (DER)](docs/diagramas/diagrama-modelo-conceitual.drawio.png)
- [Diagrama lógico](docs/diagramas/diagrama-modelo-logico.drawio.png)
- [Script SQL de criação e carga](start_db.sql)

> Os diagramas e PDFs são os materiais presentes no repositório.
