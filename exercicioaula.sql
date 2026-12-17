create table pessoa(
	codigo serial primary key,
	nome varchar (50),
	idade integer,
	peso numeric
);

insert into pessoa(nome,idade,peso)values('João Pedro', 45, 180);
insert into pessoa(nome,idade,peso)values('Maria Bernadete', 18, 35);
insert into pessoa(nome,idade,peso)values('Pafonsio', 99, 70);

select * from cliente;

/* para adicionar - SEMPRE USAR WHERE*/
update pessoa set nome = 'Pafonsio Fernando' where codigo=3;

update pessoa set nome = 'Maria Fernanda', idade=30, peso=77.6 where codigo=2;

/* para deletar- SEMPRE USAR WHERE*/
delete from pessoa where codigo = 3;

alter table pessoa add column data_nasc date;
alter table pessoa add column email varchar(50) default 'email@gmail.com';
alter table pessoa add column cpf varchar(20) not null default '123';

alter table pessoa drop column cpf;
alter table pessoa rename e_mail to caixapostal;
alter table pessoa rename to cliente;

alter table cliente alter column peso type integer;

update pessoa set data_nasc = '2000-06-14' where codigo = 6;