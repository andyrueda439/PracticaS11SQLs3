/*Crear una base de datos llamada UniversidadDB la cual maneja dos modulos: academico y seguridad

Modulo academico: Carrera y Estudiante.

Modulo seguridad: Cargo y Usuario.
*/

use master;
go

if exists (select * from sys.databases where name = 'UniversidadDB')
begin
	drop database UniversidadDB
end

create database UniversidadDB

use UniversidadDB
go

--Schema: Es un contenedor logico que srive para organizar objetos dentro de una tabla
create schema Academico
go

create schema Seguridad
go


--Correcciones realizadas en tabla Academico.Carrera: 
-- Se agregan nombres descriptivos a restricciones 
-- NOT NULL en campos importantes 
-- CHECK para precio mayor a cero 
-- DEFAULT para fecha de creación

create table Academico.Carrera(
	id int identity(1,1)
	, nombre varchar(100) not null
	, precio decimal(10,2) not null
	, created_at datetime not null constraint DF_Carrera_CreatedAt default sysdatetime()
	, updated_at datetime null
	, deleted_at datetime
	, constraint PK_Carrera primary key (id)
	, constraint UQ_Carrera_Nombre unique (nombre)
	, constraint CHK_Carrera_Precio check (precio > 0)
)
go


--Correcciones realizadas en tabla Academico.Estudiante: 
-- Validación de correo 
-- Restricción UNIQUE en email 
-- Fecha de nacimiento válida 
-- Llave foránea con nombre personalizado

create table Academico.Estudiante(
	id int identity(1, 1) not null
	, cif varchar(8) not null
	, nombres varchar(60) not null
	, apellidos nvarchar(60) not null
	, fechaNac datetime not null
	, email nvarchar(120) not null
	, idCarrera int not null
	, constraint PK_Estudiante primary key (id)
	, constraint UQ_Estudiante_cif unique (cif)
	, constraint UQ_Estudiante_Email unique (email)
	, constraint CHK_Estudiante_Email check(email like '%_@_%.__%')
	, constraint CHK_Estudiante_FechaNac check(fechaNac < getdate())
	, constraint FK_Estudiante_Carrera foreign key(idCarrera) references Academico.Carrera(id)
)
go


--Correcciones realizadas en Seguridad.Cargo: 
-- NOT NULL en nombre 
-- UNIQUE en nombre

create table Seguridad.Cargo(
	idCargo int identity(1, 1) not null
	, nombre nvarchar(60) not null
	, created_at datetime not null constraint DF_Cargo_CreatedAt default sysdatetime()
	, updated_at datetime null
	, deleted_at datetime null
	, constraint PK_Cargo primary key(idCargo)
	, constraint UQ_Cargo_Nombre unique(nombre)
)
go


--Correcciones realizadas en Seguridad.Usuario: 
-- Se agrega relación con Cargo 
-- Validación de correo 
-- Contraseña obligatoria 
-- Fecha válida

create table Seguridad.Usuario(
	idUsuario int identity(1, 1) not null
	, cif varchar(8) not null
	, nombres varchar(60) not null
	, apellidos nvarchar(60) not null
	, fechaNac datetime null
	, pw varbinary(60) not null
	, email nvarchar(120) null
	, idCargo int not null
	, created_at datetime not null constraint DF_Usuario_CreatedAt default sysdatetime()
	, updated_at datetime null
	, deleted_at datetime null
	, constraint PK_Usuario primary key(idUsuario)
	, constraint UQ_Usuario_CIF unique(cif)
	, constraint UQ_Usuario_Email unique(email)
	, constraint CHK_Usuario_Email check(email like '%_@_%.__%')
	, constraint CHK_Usuario_FechaNac check(fechaNac < getdate())
	, constraint FK_Usuario_Cargo foreign key(idCargo) references Seguridad.Cargo(idCargo)
)
go