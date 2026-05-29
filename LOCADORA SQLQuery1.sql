create database LocadoraDB;

use LocadoraDB;

create table diretores (
id int primary key identity,
Nome varchar(200) not null
);

create table generos (
id int primary key identity,
Nome varchar(200) not null unique
);

create table filmes(
id int primary key identity,
titulo varchar(150) not null,
ano int,
iddiretor int,
foreign key (iddiretor) references diretores (id)
);

create table filmesgenero (
id int primary key identity,
idfilme int,
idgenero int,
foreign key(idfilme) references filmes(id),
foreign key (idgenero)references generos(id)
);
