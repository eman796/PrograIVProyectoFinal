create database RedTechnologies;
use RedTechnologies;
create table productos(
    idProducto int  primary key,
    Nombre varchar (50) not null,
    descripcion text not null,
    precio double not null,
    stock boolean not null,
    categoriaid int not null
);
create table Users(
    idUser int primary key, nombreCompleto text, email varchar(100), telefono int, contrasenna varchar (500)
);
create table Categorias (categoriaId int not null, nombre varchar(50), descripcion text)
create table ventas (idVenta int primary key ,)