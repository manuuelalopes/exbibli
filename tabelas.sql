--  Tabela alunos
CREATE TABLE alunos (
    id_aluno SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    matricula VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(150),
    data_cad TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela livros
CREATE TABLE livros (
    id_livro SERIAL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    ano_publicacao SMALLINT NOT NULL CHECK (ano_publicacao BETWEEN 1500 AND 2100),
    data_cad TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabela emprestimos
CREATE TABLE emprestimos (
    id_emprestimo SERIAL PRIMARY KEY,
    id_aluno INT NOT NULL,
    data_emprestimo DATE NOT NULL,
    data_devolucao DATE DEFAULT NULL,
    data_cad TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_emprestimos_alunos 
        FOREIGN KEY (id_aluno) REFERENCES alunos(id_aluno) 
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- Tabela itens_emprestimo
CREATE TABLE itens_emprestimo (
    id_emprestimo INT NOT NULL,
    id_livro INT NOT NULL,
    PRIMARY KEY (id_emprestimo, id_livro),
    CONSTRAINT fk_itens_emprestimo 
        FOREIGN KEY (id_emprestimo) REFERENCES emprestimos(id_emprestimo) 
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_itens_livros 
        FOREIGN KEY (id_livro) REFERENCES livros(id_livro) 
        ON DELETE RESTRICT ON UPDATE CASCADE
);


-- Inserindo 3 Alunos
INSERT INTO alunos (nome, matricula, email) VALUES ('Ana Silva', '2025001', 'ana.silva@email.com');
INSERT INTO alunos (nome, matricula, email) VALUES ('Bruno Costa', '2025002', 'bruno.costa@email.com');
INSERT INTO alunos (nome, matricula, email) VALUES ('Carla Oliveira', '2025003', 'carla.oliveira@email.com');

-- Inserindo 10 Livros
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Dom Casmurro', 'Machado de Assis', 1899);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('O Cortiço', 'Aluísio Azevedo', 1890);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Vidas Secas', 'Graciliano Ramos', 1938);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Grande Sertão: Veredas', 'Guimarães Rosa', 1956);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Capitães da Areia', 'Jorge Amado', 1937);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('A Hora da Estrela', 'Clarice Lispector', 1977);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Memórias Póstumas de Brás Cubas', 'Machado de Assis', 1881);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Iracema', 'José de Alencar', 1865);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('O Quinze', 'Rachel de Queiroz', 1930);
INSERT INTO livros (titulo, autor, ano_publicacao) VALUES ('Macunaíma', 'Mário de Andrade', 1928);

-- Inserindo 15 Empréstimos distribuídos em 3 meses (Janeiro, Fevereiro e Março) e seus itens

-- Mês 1: Janeiro
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (1, '2026-01-10', '2026-01-20');
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (1, 1);

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (2, '2026-01-12', '2026-01-22');
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (2, 2);

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (3, '2026-01-15', '2026-01-25');
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (3, 3);

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (1, '2026-01-20', '2026-01-30');
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (4, 4);

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (2, '2026-01-25', '2026-02-04');
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (5, 5);

-- Mês 2: Fevereiro
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (3, '2026-02-01', '2026-02-11');
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (6, 6);

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (1, '2026-02-05', '2026-02-15');
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (7, 7);

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (2, '2026-02-10', '2026-02-20');
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (8, 8);

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (3, '2026-02-14', '2026-02-24');
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (9, 9);

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (1, '2026-02-20', '2026-03-02');
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (10, 10);

-- Mês 3: Março
INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (2, '2026-03-01', '2026-03-11');
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (11, 1);

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (3, '2026-03-05', '2026-03-15');
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (12, 2);

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (1, '2026-03-10', NULL); -- Empréstimo pendente
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (13, 3);

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (2, '2026-03-15', NULL); -- Empréstimo pendente
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (14, 4);

INSERT INTO emprestimos (id_aluno, data_emprestimo, data_devolucao) VALUES (3, '2026-03-20', NULL); -- Empréstimo pendente
INSERT INTO itens_emprestimo (id_emprestimo, id_livro) VALUES (15, 5);