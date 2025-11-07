CREATE DATABASE torneio_luta;
USE torneio_luta;

-- Tabela de academias
CREATE TABLE academias (
id INT PRIMARY KEY AUTO_INCREMENT ,
nome VARCHAR(50),
cidade VARCHAR(50)
);
-- Tabela de lutadores 
CREATE TABLE lutadores (
id INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(50),
estilo VARCHAR(30),
academia_id INT,
FOREIGN KEY (academia_id) REFERENCES academias(id)
);
-- Tabela de lutas 
CREATE TABLE lutas (
id INT PRIMARY KEY AUTO_INCREMENT,
lutador1_id INT,
lutador2_id INT,
vencedor_id INT,
FOREIGN KEY (lutador1_id) REFERENCES lutadores(id),
FOREIGN KEY  (lutador2_id) REFERENCES lutadores(id),
FOREIGN KEY (vencedor_id)  REFERENCES lutadores(id)
);
-- Academias
INSERT INTO academias (nome, cidade) VALUES
('Gracie Barra', 'São Paulo'),
('Dragon Dojo','Curitiba'),
('Konoha Team', 'Rio de Janeiro'),
('Eagle Fight','Salvador');

-- Lutadores
INSERT INTO lutadores (nome, estilo, academia_id) VALUES
('Ryu', 'Karate',1),
('Ken', 'Kickboxing',1),
('Goku','Kung Fu',2),
('Vegeta','Boxe',2),
('Naruto','Ninjutsu',3),
('Sasuke','Ninjutsu',3),
('Baki','GrappLing',NULL), -- ainda sem academia 
('Sakura','Jiu-Jitsu',NULL); -- ainda sem academia

-- Lutas
INSERT INTO lutas (lutador1_id, lutador2_id, vencedor_id) VALUES
(1,2,1), -- Ryu venceu Ken
(3,4,3), -- Goke venceu Vegeta 
(5,6,5); -- Naruto venceu Saduke

SELECT 
l.nome AS Lutador,
l.estilo AS Estilo,
a.nome AS Academia,
a.cidade AS Cidade
FROM lutadores l
INNER JOIN academias a ON l.academia_id = a.id;

SELECT 
l.nome AS Lutador,
l.estilo AS Estilo,
a.nome AS Academia,
a.cidade AS Cidade
FROM lutadores l
LEFT JOIN academias a ON l.academia_id = a.id;

SELECT 
a.nome AS Academia,
a.cidade AS Cidade,
l.nome AS Lutador
FROM lutadores l
RIGHT JOIN academias a ON l.academia_id = a.id;

SELECT 
l.nome AS Lutador,
a.nome AS Academia
FROM lutadores l
LEFT JOIN academias a ON l.academia_id = a.id

UNION

SELECT 
l.nome AS Lutador,
a.nome AS Academia
FROM lutadores l
RIGHT JOIN academias a ON l.academia_id = a.id;

SELECT
l1.nome AS Lutador_1,
l2_nome AS Lutador_2,
v.nome AS Vencedor
FROM lutas l
INNER JOIN lutadores l1 ON l.lutador1_id = l1.id
INNER JOIN lutadores l2 ON l.lutador2_id = l2.id
INNER JOIN lutadores v ON l.vencedor_id = v.id;

SELECT a.nomr AS Academia, COUNT(l.id) AS Total_Lutadores
FROM academais a 
LEFT JOIN lutadores l ON a.id = l.academia_id
GROUP BY a.nome;

SELECT l.nome 
FROM lutadores l
LEFT JOIN lutas lu1 ON l.id = lu1.lutador1_id
LEFT JOIN lutas lu2 ON l.id = lu2.lutador1_id
	WHERE lu1.id IS NULL AND lu2.id IS NULL;

