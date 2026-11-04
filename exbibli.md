```mermaid
erDiagram

    ALUNOS {
        int id_aluno PK
        string nome
        string matricula UK
        string email
        timestamp data_cad
    }

    LIVROS {
        int id_livro PK
        string titulo
        string autor
        smallint ano_publicacao
        timestamp data_cad
    }

    EMPRESTIMOS {
        int id_emprestimo PK
        int id_aluno FK
        date data_emprestimo
        date data_devolucao
        timestamp data_cad
    }

    ITENS_EMPRESTIMO {
        int id_emprestimo PK, FK
        int id_livro PK, FK
    }
    
ALUNOS ||--o{ EMPRESTIMOS : realiza
EMPRESTIMOS ||--|{ ITENS_EMPRESTIMO : contem
LIVROS ||--o{ ITENS_EMPRESTIMO : inclui
```


#
# Definindo Cardinalidades Simples
| Relacionamento | Cardinalidade  | Explicação |
| --- | --- | --- |
| Aluno → Empréstimo | (0, N) | Um aluno cadastrado pode não ter feito nenhum empréstimo ainda (0) ou pode realizar vários empréstimos ao longo do tempo (N). |
| Empréstimo → Aluno | (1, 1) | Cada registro de empréstimo pertence obrigatoriamente a um único aluno (1). |
| Empréstimo → Item_Empréstimo | (1, N) | Um empréstimo deve conter no mínimo um item (1) e pode conter vários itens/livros no mesmo registro (N). |
| Item_Empréstimo → Empréstimo | (1, 1) | Um item de empréstimo pertence exclusivamente a um registro de empréstimo específico (1). |
| Livro → Item_Empréstimo | (0, N) | Um livro da biblioteca pode nunca ter sido emprestado (0) ou estar registrado em múltiplos itens de empréstimos ao longo da sua existência (N). |
| Item_Empréstimo → Livro | (1, 1) | Cada item de empréstimo faz referência obrigatoriamente a um único livro específico (1). |

---

# Dicionário de dados 

### 1. Tabels alunos


| Campo | Tipo de Dado | Nulo | Chave | Padrão | Descrição |
| --- | --- | --- | --- | --- | --- |
| `id_aluno` | `SERIAL` (`INT`) | NOT NULL | PK | Auto-incremento | Identificador único e sequencial do aluno. |
| `nome` | `VARCHAR(100)` | NOT NULL | - | - | Nome completo do aluno. |
| `matricula` | `VARCHAR(20)` | NOT NULL | UK | - | Número de matrícula. |
| `email` | `VARCHAR(150)` | NULL | - | - | Endereço de e-mail de contato do aluno. |
| `data_cad` | `TIMESTAMP` | NOT NULL| - | `CURRENT_TIMESTAMP` | Data e hora de cadastramento do registro. |

---

### 2. Tabela livros

| Campo | Tipo de Dado | Nulo | Chave | Padrão | Descrição |
| --- | --- | --- | --- | --- | --- |
| `id_livro` | `SERIAL` (`INT`) | NOT NULL | PK | Auto-incremento | Identificador único e sequencial do livro. |
| `titulo` | `VARCHAR(150)` | NOT NULL | - | - | Título principal da obra. |
| `autor` | `VARCHAR(100)` | NOT NULL | - | - | Nome do autor ou organizador da obra. |
| `ano_publicacao` | `SMALLINT` | NOT NULL | - | - | Ano de publicação (validado entre 1500 e 2100). |
| `data_cad` | `TIMESTAMP` | NOT NULL | - | `CURRENT_TIMESTAMP` | Data e hora de inclusão da obra no acervo. |

---

### 3. Tabela emprestimos

Registra as transações de empréstimos realizadas pelos alunos.

| Campo | Tipo de Dado | Nulo | Chave | Padrão | Descrição |
| --- | --- | --- | --- | --- | --- |
| `id_emprestimo` | `SERIAL` (`INT`) | NOT NULL | PK | Auto-incremento | Identificador do empréstimo. |
| `id_aluno` | `INT` | NOT NULL | FK | - | Chave estrangeira referenciando `alunos.id_aluno`. |
| `data_emprestimo` | `DATE` | NOT NULL | - | - | Data em que o empréstimo foi efetuado. |
| `data_devolucao` | `DATE` | NOT NULL | - | `NULL` | Data de devolução (nula enquanto estiver pendente). |
| `data_cad` | `TIMESTAMP` | NOT NULL| - | `CURRENT_TIMESTAMP` | Data e hora de criação do registro no sistema. |

---

### 4. Tabela Itens emprestimo

| Campo | Tipo de Dado | Nulo | Chave | Padrão | Descrição |
| --- | --- | --- | --- | --- | --- |
| `id_emprestimo` | `INT` | Não | PK, FK | - | Chave primária/estrangeira referenciando `emprestimos.id_emprestimo`. |
| `id_livro` | `INT` | Não | PK, FK | - | Chave primária/estrangeira referenciando `livros.id_livro`. |

