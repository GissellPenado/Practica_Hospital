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
id_paciente int constraint pk_paciente primary key identity(1,1),
nombre_paciente varchar(50) constraint nn_nombre_paciente not null,
apellido varchar(50),
edad int constraint chk_edad_paciente check (edad >= 0),
correo varchar(100) constraint uq_correo_paciente unique,
fecha_registro date constraint df_fecha_registro default getdate()
)

--Crear la Tabla Habitaciones
create table Pacientes.Habitaciones(
id_habitaciones int constraint pk_habitacion primary key identity(1,1),
numero int constraint uq_numero_habitacion unique null,
tipo varchar (50),
estado varchar(20) constraint chk_estado_habitacion check (estado in ('Disponible', 'Ocupada')),
id_paciente int,
constraint fk_habitacion_paciente foreign key (id_paciente) references Pacientes.Pacientes(id_paciente)
)


--ESQUEMA MEDICOS

--Crear la Tabla Especialidades
create table Medicos.Especialidades (
id_especialidad int constraint pk_especialidad primary key identity(1,1),
nombre_especialidad varchar(50) constraint uq_nombre_especialidad unique not null
)

--Crear Tabla Medicos 
Create table Medicos.Medicos(
id_medico int constraint pk_medico primary key identity(1,1),
nombre varchar(50) constraint nn_nombre_medico not null,
apellido varchar(50),
correo varchar(100) constraint uq_correo_medico unique,
salario decimal (10,2) constraint chk_salario_medico check (salario > 0),
id_especialidad int,
constraint fk_medico_especialidad foreign key (id_especialidad) references Medicos.Especialidades(id_especialidad)
)


--ESQUEMA ADMINISTRACION

--Crear la Tabla Citas
create table Administracion.Citas (
id_cita int constraint pk_cita primary key identity(1,1),
id_paciente int,
id_medico int,
fecha date not null,
hora time not null,
motivo varchar(200),
constraint fk_cita_paciente foreign key (id_paciente) references Pacientes.Pacientes(id_paciente),
constraint fk_cita_medico foreign key (id_medico) references Medicos.Medicos (id_medico)
)

--Crear la tabla Medicamentos
create table Administracion.Medicamentos(
id_medicamento int constraint pk_medicamento primary key identity(1,1),
nombre varchar (50) constraint uq_nombre_medicamento unique not null,
descripcion varchar(200),
stock int constraint chk_stock_medicamento check (stock >=0)
)

--Crear la tabla Tratamientos
create table Administracion.Tratamientos (
id_tratamiento int constraint pk_tratamiento primary key identity (1,1),
id_paciente int,
id_medicamento int,
descripcion varchar (200),
fecha_inicio date,
fecha_fin date,
constraint fk_tratamiento_paciente foreign key (id_paciente) references Pacientes.Pacientes(id_paciente),
constraint fk_tratamiento_medicamento foreign key (id_medicamento) references Administracion.Medicamentos(id_medicamento)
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


