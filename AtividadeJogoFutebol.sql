CREATE DATABASE jogo_futebol;
USE jogo_futebol;

-- Jogadores
CREATE TABLE jogadores (
id INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(50),
posicao_id INT AUTO_INCREMENT,
time_id INT AUTO_INCREMENT
);


CREATE TABLE times (
id INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(50),
cidade VARCHAR(50)
);

CREATE TABLE posicoes (
id INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(50)
);

INSERT INTO jogadores (nome) VALUES
('Beatriz'),
('Julia'),
('Guilherme'),
('Lucas'),
('Gabreiela');

INSERT INTO posicoes (nome) VALUES
('posicao1'),
('posicao2'),
('posicao3'),
('posicao4'),
('posicao5');

INSERT INTO times (nome, cidade) VALUES
('Azul','São Paulo'),
('Verde','Rio de Janeiro'),
('Roxa','Brasília'),
('Amarelo','Fortaleza'),
('Rosa','Salvador');