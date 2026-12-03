create table clientes (
	cod_cliente int primary key,
	nome_cliente varchar(20) not null,
	sobrenome_cliente varchar(40) not null
);

create table produtos (
	cod_produtos int primary key,
	nome_produto varchar(20) not null,
	descricao text null,
	preco numeric check(preco > 0) not null,
	qtde_estoque smallint default 0
);

create table pedidos (
	cod_pedido serial primary key,
	cod_client int not null references clientes(cod_cliente),
	cod_produto int not null,
	qtde smallint not null,
	foreign key (cod_produto) references produtos(cod_produtos)
	
); 


