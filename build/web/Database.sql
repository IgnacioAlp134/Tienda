CREATE DATABASE Tienda;
Use Tienda;

Create table Productos (
id INT auto_increment primary key,
nombre varchar(100) NOT NULL,
precio decimal(10,2) NOT NULL,
stock int NOT NULL
);

Select * from tienda.productos; 

