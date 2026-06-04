use master
go

if exists (select * from sys.databases where name = 'HospitalDB')
begin
    drop database HospitalDB
end
go

--Crear una base de datos llamada HospitalDB.
create database HospitalDB
go

--Mostrar todas las bases de datos existentes.
select * from sys.databases

--Seleccionar HospitalDB para trabajar.
use HospitalDB
go

--Esquemas
create schema Pacientes;
go
create schema Medicos;
go
create schema Administracion;
go


--ESQUEMA PACIENTES

--Crear la tabla Pacientes
create table Pacientes.Pacientes (
id_paciente int primary key identity(1,1),
nombre_paciente varchar(50) not null,
apellido varchar(50),
edad int check (edad >= 0),
correo varchar(100) unique,
fecha_registro date default getdate()
)

--Crear la Tabla Habitaciones
create table Pacientes.Habitaciones(
id_habitaciones int primary key identity(1,1),
numero int unique null,
tipo varchar (50),
estado varchar(20) check (estado in ('Disponible', 'Ocupada')),
id_paciente int,
foreign key (id_paciente) references Pacientes.Pacientes(id_paciente)
)


--ESQUEMA MEDICOS

--Crear la Tabla Especialidades
create table Medicos.Especialidades (
id_especialidad int primary key identity(1,1),
nombre_especialidad varchar(50) unique not null
)

--Crear Tabla Medicos 
Create table Medicos.Medicos(
id_medico int primary key identity(1,1),
nombre varchar(50) not null,
apellido varchar(50),
correo varchar(100) unique,
salario decimal (10,2) check (salario > 0),
id_especialidad int,
foreign key (id_especialidad) references Medicos.Especialidades(id_especialidad)
)


--ESQUEMA ADMINISTRACION

--Crear la Tabla Citas
create table Administracion.Citas (
id_cita int primary key identity(1,1),
id_paciente int,
id_medico int,
fecha date not null,
hora time not null,
motivo varchar(200),
foreign key (id_paciente) references Pacientes.Pacientes(id_paciente),
foreign key (id_medico) references Medicos.Medicos (id_medico)
)

--Crear la tabla Medicamentos
create table Administracion.Medicamentos(
id_medicamento int primary key identity(1,1),
nombre varchar (50) not null,
descripcion varchar(200),
stock int check (stock >=0)
)

--Crear la tabla Tratamientos
create table Administracion.Tratamientos (
id_tratamiento int primary key identity (1,1),
id_paciente int,
id_medicamento int,
descripcion varchar (200),
fecha_inicio date,
fecha_fin date,
foreign key (id_paciente) references Pacientes.Pacientes(id_paciente),
foreign key (id_medicamento) references Administracion.Medicamentos(id_medicamento)
)

--MODIFICACION DE ESTRUCTURAS (ALTER)
alter table Pacientes.Pacientes
add telefono varchar(20);

alter table Pacientes.Pacientes
add direccion varchar(100);

alter table Pacientes.Pacientes
add genero char(1) constraint chk_genero check (genero in ('m','f'));

alter table Pacientes.Pacientes
add tipo_sangre varchar(5);

alter table Pacientes.Pacientes
add fecha_nacimiento date;

alter table Pacientes.Pacientes
alter column nombre_paciente varchar(100) not null;

alter table Pacientes.Pacientes 
alter column direccion varchar(150);

alter table Medicos.Medicos
add experiencia int constraint chk_experiencia check (experiencia >= 0);

alter table Medicos.Medicos
add turno varchar(20);

alter table Medicos.Medicos
add observaciones varchar(200);

alter table Medicos.Medicos
drop column observaciones;

alter table Administracion.Citas
add estado varchar(20) constraint chk_estado_cita check (estado in ('pendiente','confirmada','cancelada'));

alter table Administracion.Citas
add costo_consulta decimal(10,2);

alter table Administracion.Citas
alter column costo_consulta money;

alter table Pacientes.Habitaciones
add disponibilidad bit constraint df_disponibilidad default 1;