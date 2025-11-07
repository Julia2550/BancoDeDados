create database pedido_lanche;

use pedido_lanche;
create table clientes (
    id int primary key auto_increment,
    nome varchar(50)
);

use pedido_lanche;
create table pedidos (
    id int primary key auto_increment,
    cliente_id int,
    data DATE,
    foreign key (cliente_id) references clientes(id)
);

use pedido_lanche;
create table produtos (
    id int primary key auto_increment,
    nome varchar(50),
    preco decimal(10,2)
);

use pedido_lanche;
create table itens_pedido (
    id int primary key auto_increment,
    pedido_id int,
    produto_id int,
    quantidade int,
    foreign key (pedido_id) references pedidos(id),
    foreign key (produto_id) references produtos(id)
);

INSERT INTO clientes (nome) values
('João'),
('Maria'),
('Carlos'),
('Ana'),
('Beatriz');  

insert into produtos (nome, preco) values
('Hambúrguer', 25.00),
('Batata Frita', 8.50),
('Refrigerante', 6.00),
('Milkshake', 12.00),
('Sorvete', 10.00),
('Salada', 9.00);  

insert into pedidos (cliente_id, data) values
(1, '2025-10-30'),
(2, '2025-10-30'),
(3, '2025-10-31');

insert into itens_pedido (pedido_id, produto_id, quantidade) values
(1, 1, 2), 
(1, 3, 1), 
(2, 1, 1), 
(2, 2, 1), 
(3, 4, 2); 

use pedido_lanche;

select 
c.nome as Cliente,
p.id as Pedido_ID,
p.data as Data_Pedido
from clientes c
inner join pedidos p on c.id = p.cliente_id;


select 
c.nome as Cliente,
p.id as Pedido_ID,
p.data as Data_Pedido
from clientes c
left join pedidos p on c.id = p.cliente_id;



select 
pr.nome as Produto,
pr.preco as Preço,
ip.quantidade as Quantidade,
p.id as Pedido_ID
from itens_pedido ip
right join produtos pr on ip.produto_id = pr.id
left join pedidos p on ip.pedido_id = p.id;


select 
c.nome as Cliente,
pr.nome as Produto,
ip.quantidade as Quantidade,
p.data as Data_Pedido
from clientes c
inner join pedidos p on c.id = p.cliente_id
inner join itens_pedido ip on p.id = ip.pedido_id
inner join produtos pr on ip.produto_id = pr.id;


select 
c.nome as Cliente, count(p.id) as Total_Pedidos
from clientes c
left join pedidos p on c.id = p.cliente_id
group by c.nome;