CREATE DATABASE academiadb; 

CREATE TABLE GRUPOS_MUSCULARES (
    id_grupo SERIAL PRIMARY KEY,
    nome_grupo VARCHAR(100) NOT NULL,
    descricao VARCHAR(225) NOT NULL
); 

INSERT INTO GRUPOS_MUSCULARES (nome_grupo, descricao)
VALUES 
('Peito', 'Músculos da região torácica'),
('Costas', 'Músculos dorsais e lombares'),
('Pernas', 'Quadríceps, posteriores e panturrilhas'),
('Bíceps', 'Músculo anterior do braço'),
('Tríceps', 'Músculo posterior do braço');


CREATE TABLE EXERCICIOS (
    id_exercicio SERIAL PRIMARY KEY,
    nome_exercicio VARCHAR(100) NOT NULL,
    series INT NOT NULL, 
    repeticoes INT NOT NULL, 
    grupo_id INT,

    CONSTRAINT fk_exercicio_grupo 
    FOREIGN KEY (grupo_id) REFERENCES GRUPOS_MUSCULARES(id_grupo)
); 

INSERT INTO EXERCICIOS (nome_exercicio, series, repeticoes, grupo_id)
VALUES 
('Supino reto', 4, 10, 1), 
('Agachamento livre', 4, 12, 2), 
('Leg press', 4, 15, 3), 
('Cadeira flexora', 4, 15, 3), 
('Tríceps corda', 3, 12, 5); 

CREATE TABLE TREINOS (
    id_treino SERIAL PRIMARY KEY,
    nome_treino VARCHAR(50),
    nome_aluno VARCHAR(100) NOT NULL,
    exercicio_id INT NOT NULL,
    data_treino DATE NOT NULL,
    carga_kg INT NOT NULL,

    CONSTRAINT fk_treino_exercicio
    FOREIGN KEY (exercicio_id) REFERENCES EXERCICIOS(id_exercicio)
);

INSERT INTO TREINOS (nome_treino, nome_aluno, exercicio_id, data_treino, carga_kg)
VALUES
('Treino A', 'Maria Eduarda', 1, '2025-10-24', 30), 
('Treino B', 'João Pedro', 2, '2025-10-24', 25), 
('Treino C', 'Fernanda Souza', 3, '2025-10-24', 80); 

SELECT
    T.nome_aluno, 
    E.nome_exercicio, 
    E.series,
    E.repeticoes,
    G.nome_grupo AS grupo_muscular, 
    T.carga_kg,
    T.data_treino
FROM TREINOS AS T
INNER JOIN EXERCICIOS AS E ON T.exercicio_id = E.id_exercicio
INNER JOIN GRUPOS_MUSCULARES AS G ON E.grupo_id = G.id_grupo; 

-- Exercício 1: Listando Exercícios e Seus Grupos

SELECT
    E.nome_exercicio AS "Exercício",
    G.nome_grupo AS "Grupo Muscular"
FROM EXERCICIOS AS E
INNER JOIN GRUPOS_MUSCULARES AS G
    ON E.grupo_id = G.id_grupo;


-- Exercício 2: Filtrando por Grupo Muscular

SELECT 
    E.nome_exercicio AS "Exercício",
    G.nome_grupo AS "Grupo Muscular" 
FROM EXERCICIOS AS E 
INNER JOIN GRUPOS_MUSCULARES AS G
    ON E.grupo_id = G.id_grupo
WHERE G.nome_grupo = 'Costas'; 


-- Exercício 3: Mostrando a Ficha de Treino (Básico)

SELECT 
    E.nome_exercicio AS "Exercício",
    E.series AS "Séries"
FROM TREINOS AS T
INNER JOIN EXERCICIOS AS E
    ON T.exercicio_id = E.id_exercicio
WHERE T.nome_aluno = 'Maria Eduarda';


-- Exercício 4: Verificando Todos os Exercícios

SELECT 
    E.nome_exercicio AS "Exercício", 
    T.nome_treino AS "Treino"
FROM EXERCICIOS AS E 
LEFT JOIN TREINOS AS T
    ON E.id_exercicio = T.exercicio_id; 

-- Exercício 5: Descobrindo o Exercício “Esquecido”

SELECT 
    E.nome_exercicio AS "Exercício sem Treino"
FROM EXERCICIOS AS E
LEFT JOIN TREINOS AS T
    ON E.id_exercicio = T.exercicio_id
WHERE T.exercicio_id IS NULL; 

-- Exercício 6: A Ficha Completa do Aluno

SELECT 
    E.nome_exercicio AS "Exercícios", 
    G.nome_grupo AS "Grupo Muscular", 
    E.series AS "Séries", 
    E.repeticoes AS "Repetições"
FROM EXERCICIOS AS E 
INNER JOIN GRUPOS_MUSCULARES AS G   
    ON E.grupo_id = G.id_grupo;
