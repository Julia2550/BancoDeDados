
create database jogo_batalha;
use jogo_batalha;

-- Tabela de classes
create table classes (
    id int primary key auto_increment,
    nome varchar(50),
    tipo_ataque varchar(50)
);

-- Tabela de personagens
create table personagens (
    id int primary key auto_increment,
    nome varchar(50),
    classe_id int,
    nivel int,
    foreign key (classe_id) references classes(id)
);

-- Tabela de batalhas
create table batalhas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    personagem1_id int,
    personagem2_id int,
    vencedor_id int,
    foreign key (personagem1_id) references personagens(id),
    foreign key (personagem2_id) references personagens(id),
    foreign key (vencedor_id) references personagens(id)
);

-- iNSERTS
insert into classes (nome, tipo_ataque) values
('Guerreiro', 'Corpo a Corpo'),
('Mago', 'Mágico'),
('Arqueiro', 'Distância'),
('Cavaleiro', 'Corpo a Corpo'),
('Curandeiro', 'Suporte');

insert into personagens (nome, classe_id, nivel) values
('Arthur', 1, 10),
('Merlin', 2, 12),
('Robin', 3, 8),
('Lancelot', 4, 11),
('Luna', 5, 9);

insert into batalhas (personagem1_id, personagem2_id, vencedor_id) values
(1, 2, 2),
(3, 4, 4),
(2, 5, 2);

use jogo_batalha;
select
    p.nome as Personagem,
    c.nome as Classe,
    c.tipo_ataque as Tipo_Ataque
from personagens p
inner join classes c on p.classe_id = c.id;


select
    p.nome as Personagem,
    b.id as Batalha_ID
from personagens p
left join batalhas b 
    on p.id = b.personagem1_id or p.id = b.personagem2_id;
    
select
    p.nome as Personagem,
    c.nome as Classe,
    c.tipo_ataque as Tipo_Ataque
from personagens p
right join c on p.classe_id = c.id;
