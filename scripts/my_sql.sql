drop table produto; 

create table produto(
id_produto int not null auto_increment,
nome varchar(30) not null,
preco double not null,
descricao text not null,
primary key (id_produto)
); 

desc  produto; 

insert into produto
(nome,preco,descricao)
values 
('Core i5', '500', 'Processador'),
('Core i7', '90', 'Processador Novo'),
('Core i5', '1000', 'Processador Usado'),
('Core i3', '580.99', 'Processador'),
('Core i5', '500', 'Processador');

desc produto

select * from produto

select * from produto where descricao = 'Processador' and preco >= '500';

SET SQL_SAFE_UPDATES = 0;

update produto set descricao = 'Processador caro'
where preco >=500;

select * from produto

delete from produto where preco = 1000; 

alter table produto 
add column codigo int not null;

update produto set codigo = '400' where id_produto = '1';
update produto set codigo = '300' where id_produto = '2';
update produto set codigo = '900' where id_produto = '3';
update produto set codigo = '600' where id_produto = '4';
update produto set codigo = '500' where id_produto = '5';

select * from produto;

alter table produto 
drop descricao;

select * from produto;

truncate produto;

select * from produto;

drop table produto

drop database aula