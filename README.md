crie um banco de dados antes de rodar o script

# Estrutura do Banco de Dados

## Tabelas

### `beneficio`
- `beneficio_id` — Chave primária (PK).
- `caracteristica` — VARCHAR(60), UNIQUE.

### `plano_beneficio` (Tabela intermediária)
- `beneficio_id` — Chave estrangeira (FK).
- `plano_id` — Chave estrangeira (FK).
- **Restrição:** UNIQUE composta (`beneficio_id`, `plano_id`).

### `plano`
- `plano_id` — Chave primária (PK).
- `nome` — NOT NULL.
- `valor` — DECIMAL, NOT NULL.

### `especialidade`
- `especialidade_id` — Chave primária (PK).
- `nome` — NOT NULL.

### `personal`
- `personal_id` — Chave primária (PK).
- `cpf`.
- `especialidade_fk` — FK para `especialidade`, NOT NULL.

### `aluno`
- `aluno_id` — Chave primária (PK).
- `nome` — NOT NULL.
- `plano_fk` — FK para `plano`, opcional (0:1).
- `personal_fk` — FK para `personal`, opcional (0:1).

### `exercicios`
- `exercicio_id` — Chave primária (PK).
- `nome`.

### `treino`
- `treino_id` — Chave primária (PK).
- `aluno_fk` — FK para `aluno`, relação 1:1.

### `treino_exercicio` (Tabela intermediária)
- `treino_exercicio_id` — Chave primária (PK).
- `treino_fk` — FK para `treino`, obrigatório.
- `exercicio_fk` — FK para `exercicios`, obrigatório.
- `series` — INT, NOT NULL.
- `repeticoes` — INT, NOT NULL.

### `pagamentos`
- `pagamento_id` — Chave primária (PK).
- `aluno_fk` — FK para `aluno`, relação 1:N.
- `data_quitacao` — Data de quitação.
- `plano_fk` — FK para `plano`, obrigatório (1:N).
- `valor_pago` — DECIMAL, NOT NULL.

**Restrições de integridade:**
- Deve existir no máximo um pagamento por aluno em cada mês, independentemente do dia da quitação.
- A restrição deve considerar a combinação entre `aluno_fk` e o mês/ano de `data_quitacao`.

