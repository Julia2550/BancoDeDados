CREATE DATABASE Animes;
USE Animes;

-- Tabela Personagens
CREATE TABLE personagens (
id INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(50),
anime_id INT AUTO_INCREMENT
);

-- Tabela Animes
CREATE TABLE animes (
id INT PRIMARY KEY AUTO_INCREMENT,
titulo VARCHAR(50),
genero VARCHAR(50)
);

-- Tabela Habilidades
CREATE TABLE habilidades (
id INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(50),
personagem_id INT AUTO_INCREMENT
);

-- Tabela Batalhas



