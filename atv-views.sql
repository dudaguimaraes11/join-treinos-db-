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

-- Exercício VIEW 

CREATE VIEW Vw_Exercicios_Por_Grupo AS 
SELECT
  nome_exercicio,
  nome_grupo
FROM EXERCICIOS AS E 
INNER JOIN GRUPOS_MUSCULARES AS G
    ON E.grupo_id = G.id_grupo
WHERE grupo_id = 1;

   