USE master;
GO

IF EXISTS (SELECT * FROM sys.databases WHERE name = 'EmpresaSQL')
BEGIN
    ALTER DATABASE EmpresaSQL SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE EmpresaSQL;
END
GO

-- 1. Crear la base de datos
CREATE DATABASE EmpresaSQL;
GO

-- 2. Seleccionar la base de datos
USE EmpresaSQL;
GO

-- 3. Crear tabla TDepartamento
CREATE TABLE TDepartamento (
    nDepartamentoID INT           IDENTITY(1,1) PRIMARY KEY,
    cNombreDepartamento NVARCHAR(100) NOT NULL UNIQUE
);
GO

-- 4. Crear tabla TCargo
CREATE TABLE TCargo (
    nCargoID    INT           IDENTITY(1,1) PRIMARY KEY,
    cNombreCargo NVARCHAR(100) NOT NULL UNIQUE
);
GO

-- 5. Crear tabla TEmpleado
CREATE TABLE TEmpleado (
    nEmpleadoID       INT           IDENTITY(1,1) PRIMARY KEY,
    cNIF              VARCHAR(20)   UNIQUE,
    cNombre           NVARCHAR(50),
    cApellido         NVARCHAR(50),
    nDepartamentoID   INT,
    nCargoID          INT,
    dFechaContratacion DATE,
    nSalario          DECIMAL(10,2)
);
GO

-- 6. Restricción CHECK: salario mayor que 300
ALTER TABLE TEmpleado
    ADD CONSTRAINT CHK_Salario CHECK (nSalario > 300);
GO

-- 7. Restricción DEFAULT para fecha de contratación
ALTER TABLE TEmpleado
    ADD CONSTRAINT DF_FechaContratacion DEFAULT (GETDATE()) FOR dFechaContratacion;
GO

-- 8. Llave foránea TEmpleado → TDepartamento
ALTER TABLE TEmpleado
    ADD CONSTRAINT FK_Empleado_Departamento
        FOREIGN KEY (nDepartamentoID) REFERENCES TDepartamento(nDepartamentoID);
GO

-- 9. Llave foránea TEmpleado → TCargo
ALTER TABLE TEmpleado
    ADD CONSTRAINT FK_Empleado_Cargo
        FOREIGN KEY (nCargoID) REFERENCES TCargo(nCargoID);
GO

-- 10. Crear tabla TProyecto
CREATE TABLE TProyecto (
    -- 11. Clave primaria autoincremental
    nProyectoID    INT           IDENTITY(1,1) PRIMARY KEY,
    -- 12. Nombre del proyecto obligatorio
    cNombreProyecto NVARCHAR(150) NOT NULL,
    -- 13. Fecha de inicio obligatoria
    dFechaInicio   DATE          NOT NULL,
    -- 14. Fecha de finalización (opcional)
    dFechaFin      DATE
);
GO

-- 15. Tabla intermedia TEmpleadoProyecto (relación muchos a muchos)
CREATE TABLE TEmpleadoProyecto (
    nEmpleadoID INT NOT NULL,
    nProyectoID INT NOT NULL,
    CONSTRAINT PK_EmpleadoProyecto PRIMARY KEY (nEmpleadoID, nProyectoID),
    CONSTRAINT FK_EP_Empleado FOREIGN KEY (nEmpleadoID) REFERENCES TEmpleado(nEmpleadoID),
    CONSTRAINT FK_EP_Proyecto FOREIGN KEY (nProyectoID) REFERENCES TProyecto(nProyectoID)
);
GO


-- ============================================================
-- PARTE II. MODIFICACIÓN DE ESTRUCTURAS (ALTER)
-- ============================================================

-- 16. Agregar columna cEmail
ALTER TABLE TEmpleado ADD cEmail VARCHAR(150);
GO

-- 17. Agregar columna cTelefono
ALTER TABLE TEmpleado ADD cTelefono VARCHAR(15);
GO

-- 18. Modificar longitud de cNombre a 100 caracteres
ALTER TABLE TEmpleado ALTER COLUMN cNombre NVARCHAR(100);
GO

-- 19. Modificar longitud de cApellido a 100 caracteres
ALTER TABLE TEmpleado ALTER COLUMN cApellido NVARCHAR(100);
GO

-- 20. Agregar columna cDireccion
ALTER TABLE TEmpleado ADD cDireccion NVARCHAR(250);
GO

-- 21. Agregar columna nEdad
ALTER TABLE TEmpleado ADD nEdad INT;
GO

-- 22. Restricción CHECK: edad entre 18 y 65
ALTER TABLE TEmpleado
    ADD CONSTRAINT CHK_Edad CHECK (nEdad BETWEEN 18 AND 65);
GO

-- 23. Restricción UNIQUE para cEmail
ALTER TABLE TEmpleado
    ADD CONSTRAINT UQ_Email UNIQUE (cEmail);
GO

-- 24. Agregar columna bActivo BIT con valor por defecto 1
ALTER TABLE TEmpleado ADD bActivo BIT NOT NULL CONSTRAINT DF_bActivo DEFAULT (1);
GO

-- 25. Eliminar la columna cDireccion
ALTER TABLE TEmpleado DROP COLUMN cDireccion;
GO

-- 26. Cambiar tipo de dato de cTelefono a VARCHAR(20)
ALTER TABLE TEmpleado ALTER COLUMN cTelefono VARCHAR(20);
GO

-- 27. Agregar columna cGenero
ALTER TABLE TEmpleado ADD cGenero CHAR(1);
GO

-- 28. Restricción CHECK: género solo permite M o F
ALTER TABLE TEmpleado
    ADD CONSTRAINT CHK_Genero CHECK (cGenero IN ('M', 'F'));
GO

-- 29. Agregar columna dFechaNacimiento
ALTER TABLE TEmpleado ADD dFechaNacimiento DATE;
GO

-- 30. Crear nueva tabla TSucursal
CREATE TABLE TSucursal (
    nSucursalID   INT           IDENTITY(1,1) PRIMARY KEY,
    cNombreSucursal NVARCHAR(100) NOT NULL,
    cCiudad       NVARCHAR(100),
    cDireccion    NVARCHAR(250),
    cTelefono     VARCHAR(20),
    bActivo       BIT           NOT NULL DEFAULT (1)
);
GO


-- ============================================================
-- PARTE III. INSERCIÓN DE DATOS (INSERT)
-- ============================================================

-- 31. Insertar 5 departamentos
INSERT INTO TDepartamento (cNombreDepartamento) VALUES
    ('Recursos Humanos'),
    ('Tecnología'),
    ('Finanzas'),
    ('Marketing'),
    ('Operaciones');
GO

-- 32. Insertar 5 cargos
INSERT INTO TCargo (cNombreCargo) VALUES
    ('Gerente'),
    ('Analista'),
    ('Desarrollador'),
    ('Contador'),
    ('Asistente');
GO

-- 33. Insertar 10 empleados
INSERT INTO TEmpleado (cNIF, cNombre, cApellido, nDepartamentoID, nCargoID, dFechaContratacion, nSalario, cEmail, cTelefono, nEdad, cGenero, dFechaNacimiento) VALUES
    ('001-010101-0001A', 'Carlos',   'García',    1, 1, '2020-01-15', 2500.00, 'cgarcia@empresa.com',    '8888-0001', 35, 'M', '1989-03-10'),
    ('001-020202-0002B', 'María',    'López',     2, 3, '2019-06-01', 1800.00, 'mlopez@empresa.com',     '8888-0002', 28, 'F', '1996-07-22'),
    ('001-030303-0003C', 'Juan',     'Martínez',  3, 4, '2021-03-20', 1500.00, 'jmartinez@empresa.com',  '8888-0003', 40, 'M', '1984-11-05'),
    ('001-040404-0004D', 'Ana',      'González',  4, 2, '2018-09-10', 2000.00, 'agonzalez@empresa.com',  '8888-0004', 32, 'F', '1992-01-18'),
    ('001-050505-0005E', 'Pedro',    'Rodríguez', 5, 5, '2022-02-28', 900.00,  'prodriguez@empresa.com', '8888-0005', 25, 'M', '1999-05-30'),
    ('001-060606-0006F', 'Laura',    'Hernández', 2, 3, '2020-11-01', 1700.00, 'lhernandez@empresa.com', '8888-0006', 30, 'F', '1994-08-14'),
    ('001-070707-0007G', 'Luis',     'Gómez',     1, 5, '2023-01-10', 850.00,  'lgomez@empresa.com',     '8888-0007', 22, 'M', '2002-12-03'),
    ('001-080808-0008H', 'Sofía',    'Díaz',      3, 4, '2017-04-05', 3000.00, 'sdiaz@empresa.com',      '8888-0008', 45, 'F', '1979-09-27'),
    ('001-090909-0009I', 'Andrés',   'Torres',    4, 2, '2021-07-19', 1600.00, 'atorres@empresa.com',    '8888-0009', 38, 'M', '1986-02-11'),
    ('001-101010-0010J', 'Valentina','Ramírez',   5, 1, '2016-12-01', 4000.00, 'vramirez@empresa.com',   '8888-0010', 50, 'F', '1974-06-20');
GO

-- 34. Insertar 3 proyectos
INSERT INTO TProyecto (cNombreProyecto, dFechaInicio, dFechaFin) VALUES
    ('Sistema ERP',         '2024-01-01', '2024-12-31'),
    ('App Móvil Clientes',  '2024-03-15', NULL),
    ('Migración Cloud',     '2024-06-01', '2025-01-31');
GO

-- 35. Asignar empleados a proyectos
INSERT INTO TEmpleadoProyecto (nEmpleadoID, nProyectoID) VALUES
    (1, 1), (2, 1), (2, 2),
    (3, 3), (4, 2), (5, 3),
    (6, 1), (7, 2), (8, 3), (9, 1);
GO

-- 36. Insertar empleado usando valor por defecto de fecha (no se indica dFechaContratacion)
INSERT INTO TEmpleado (cNIF, cNombre, cApellido, nDepartamentoID, nCargoID, nSalario, nEdad, cGenero)
VALUES ('001-111111-0011K', 'Roberto', 'Castillo', 1, 5, 1200.00, 29, 'M');
GO

-- 37. Insertar empleado con correo electrónico explícito
INSERT INTO TEmpleado (cNIF, cNombre, cApellido, nDepartamentoID, nCargoID, dFechaContratacion, nSalario, cEmail, nEdad, cGenero)
VALUES ('001-121212-0012L', 'Elena', 'Vargas', 2, 2, '2024-05-01', 1900.00, 'evargas@empresa.com', 27, 'F');
GO

-- 38. Insertar empleado sin indicar bActivo (usará el DEFAULT = 1)
INSERT INTO TEmpleado (cNIF, cNombre, cApellido, nDepartamentoID, nCargoID, dFechaContratacion, nSalario, nEdad, cGenero)
VALUES ('001-131313-0013M', 'Diego', 'Morales', 3, 3, '2024-04-15', 2200.00, 33, 'M');
GO

-- 39. Insertar múltiples registros en TDepartamento con VALUES múltiple
INSERT INTO TDepartamento (cNombreDepartamento) VALUES
    ('Logística'),
    ('Legal'),
    ('Compras');
GO

-- 40. Intentar insertar salario negativo (generará error por CHK_Salario)
-- NOTA: Esta instrucción lanzará un error: "The INSERT statement conflicted with the CHECK constraint"
-- Se deja comentada para que el estudiante la pruebe y analice el error.
/*
INSERT INTO TEmpleado (cNIF, cNombre, cApellido, nDepartamentoID, nCargoID, dFechaContratacion, nSalario, nEdad, cGenero)
VALUES ('001-999999-0099Z', 'Error', 'Test', 1, 1, GETDATE(), -500.00, 25, 'M');
*/
GO


-- ============================================================
-- PARTE IV. ACTUALIZACIÓN DE DATOS (UPDATE)
-- ============================================================

-- 41. Incrementar 10% el salario de todos los empleados
UPDATE TEmpleado
SET nSalario = nSalario * 1.10;
GO

-- 42. Incrementar 20% el salario de empleados del departamento 'Tecnología' (ID = 2)
UPDATE TEmpleado
SET nSalario = nSalario * 1.20
WHERE nDepartamentoID = 2;
GO

-- 43. Actualizar correo electrónico de un empleado específico
UPDATE TEmpleado
SET cEmail = 'carlos.garcia@empresa.com'
WHERE cNIF = '001-010101-0001A';
GO

-- 44. Modificar el cargo de un empleado (cambiar a Gerente = 1)
UPDATE TEmpleado
SET nCargoID = 1
WHERE cNIF = '001-020202-0002B';
GO

-- 45. Cambiar el departamento de dos empleados
UPDATE TEmpleado
SET nDepartamentoID = 3
WHERE cNIF IN ('001-050505-0005E', '001-070707-0007G');
GO

-- 46. Marcar como inactivos empleados con salario inferior a 500
--     (Después de los incrementos del punto 41/42, probablemente no aplique,
--      pero se incluye la lógica correcta)
UPDATE TEmpleado
SET bActivo = 0
WHERE nSalario < 500;
GO

-- 47. Actualizar fecha de finalización de un proyecto
UPDATE TProyecto
SET dFechaFin = '2025-06-30'
WHERE cNombreProyecto = 'App Móvil Clientes';
GO

-- 48. Asignar un nuevo proyecto a un empleado (si aún no está asignado)
INSERT INTO TEmpleadoProyecto (nEmpleadoID, nProyectoID)
VALUES (10, 2);
GO


-- ============================================================
-- PARTE V. ELIMINACIÓN DE DATOS (DELETE)
-- ============================================================

-- 49. Eliminar un empleado específico por su NIF
--     (primero eliminamos sus asignaciones para no violar FK)
DELETE FROM TEmpleadoProyecto WHERE nEmpleadoID = (SELECT nEmpleadoID FROM TEmpleado WHERE cNIF = '001-131313-0013M');
DELETE FROM TEmpleado WHERE cNIF = '001-131313-0013M';
GO

-- 50. Eliminar todos los empleados inactivos
DELETE FROM TEmpleadoProyecto
WHERE nEmpleadoID IN (SELECT nEmpleadoID FROM TEmpleado WHERE bActivo = 0);

DELETE FROM TEmpleado WHERE bActivo = 0;
GO

-- 51. Eliminar un proyecto específico
--     (primero eliminamos sus asignaciones)
DELETE FROM TEmpleadoProyecto WHERE nProyectoID = (SELECT nProyectoID FROM TProyecto WHERE cNombreProyecto = 'Migración Cloud');
DELETE FROM TProyecto WHERE cNombreProyecto = 'Migración Cloud';
GO

-- 52. Eliminar las asignaciones de un empleado en TEmpleadoProyecto
DELETE FROM TEmpleadoProyecto
WHERE nEmpleadoID = (SELECT nEmpleadoID FROM TEmpleado WHERE cNIF = '001-060606-0006F');
GO

-- 53. Eliminar un departamento que no tenga empleados asociados
--     ('Logística' fue insertada pero no tiene empleados)
DELETE FROM TDepartamento
WHERE cNombreDepartamento = 'Logística'
  AND nDepartamentoID NOT IN (SELECT DISTINCT nDepartamentoID FROM TEmpleado WHERE nDepartamentoID IS NOT NULL);
GO


-- ============================================================
-- PARTE VI. CONSULTAS DE VERIFICACIÓN
-- ============================================================

-- 54. Todos los empleados ordenados por apellido
SELECT * FROM TEmpleado ORDER BY cApellido ASC;

-- 55. Empleados con salario mayor a 1,000
SELECT * FROM TEmpleado WHERE nSalario > 1000;

-- 56. Empleados activos
SELECT * FROM TEmpleado WHERE bActivo = 1;

-- 57. Empleados contratados durante el año actual
SELECT * FROM TEmpleado
WHERE YEAR(dFechaContratacion) = YEAR(GETDATE());

-- 58. Empleados con nombre de su departamento
SELECT e.nEmpleadoID, e.cNombre, e.cApellido, d.cNombreDepartamento
FROM TEmpleado e
INNER JOIN TDepartamento d ON e.nDepartamentoID = d.nDepartamentoID;

-- 59. Empleados con nombre de su cargo
SELECT e.nEmpleadoID, e.cNombre, e.cApellido, c.cNombreCargo
FROM TEmpleado e
INNER JOIN TCargo c ON e.nCargoID = c.nCargoID;

-- 60. Empleados asignados a proyectos
SELECT DISTINCT e.nEmpleadoID, e.cNombre, e.cApellido, p.cNombreProyecto
FROM TEmpleado e
INNER JOIN TEmpleadoProyecto ep ON e.nEmpleadoID = ep.nEmpleadoID
INNER JOIN TProyecto p ON ep.nProyectoID = p.nProyectoID;

-- 61. Cantidad de empleados por departamento
SELECT d.cNombreDepartamento, COUNT(e.nEmpleadoID) AS TotalEmpleados
FROM TDepartamento d
LEFT JOIN TEmpleado e ON d.nDepartamentoID = e.nDepartamentoID
GROUP BY d.cNombreDepartamento;

-- 62. Salario promedio por departamento
SELECT d.cNombreDepartamento, AVG(e.nSalario) AS SalarioPromedio
FROM TDepartamento d
INNER JOIN TEmpleado e ON d.nDepartamentoID = e.nDepartamentoID
GROUP BY d.cNombreDepartamento;

-- 63. Salario máximo y mínimo por departamento
SELECT d.cNombreDepartamento,
       MAX(e.nSalario) AS SalarioMaximo,
       MIN(e.nSalario) AS SalarioMinimo
FROM TDepartamento d
INNER JOIN TEmpleado e ON d.nDepartamentoID = e.nDepartamentoID
GROUP BY d.cNombreDepartamento;

-- 64. Proyectos con más de dos empleados asignados
SELECT p.cNombreProyecto, COUNT(ep.nEmpleadoID) AS TotalEmpleados
FROM TProyecto p
INNER JOIN TEmpleadoProyecto ep ON p.nProyectoID = ep.nProyectoID
GROUP BY p.cNombreProyecto
HAVING COUNT(ep.nEmpleadoID) > 2;

-- 65. Empleados cuyo apellido inicia con "G"
SELECT * FROM TEmpleado WHERE cApellido LIKE 'G%';

-- 66. Empleados ordenados por salario descendente
SELECT * FROM TEmpleado ORDER BY nSalario DESC;

-- 67. Los tres salarios más altos
SELECT TOP 3 * FROM TEmpleado ORDER BY nSalario DESC;

-- 68. Empleados con edad entre 25 y 40 años
SELECT * FROM TEmpleado WHERE nEdad BETWEEN 25 AND 40;

-- 69. Cantidad total de empleados activos
SELECT COUNT(*) AS TotalActivos FROM TEmpleado WHERE bActivo = 1;

-- 70. Total de proyectos registrados
SELECT COUNT(*) AS TotalProyectos FROM TProyecto;


-- ============================================================
-- PARTE VII. ADMINISTRACIÓN DE OBJETOS
-- ============================================================

-- 71. Eliminar restricción CHECK de edad
ALTER TABLE TEmpleado DROP CONSTRAINT CHK_Edad;
GO

-- 72. Eliminar restricción UNIQUE del correo
ALTER TABLE TEmpleado DROP CONSTRAINT UQ_Email;
GO

-- 73. Agregar nuevamente ambas restricciones
ALTER TABLE TEmpleado ADD CONSTRAINT CHK_Edad  CHECK (nEdad BETWEEN 18 AND 65);
ALTER TABLE TEmpleado ADD CONSTRAINT UQ_Email  UNIQUE (cEmail);
GO

-- 74. Eliminar tabla TEmpleadoProyecto
DROP TABLE TEmpleadoProyecto;
GO

-- 75. Eliminar tabla TProyecto
DROP TABLE TProyecto;
GO

-- 76. Eliminar tabla TEmpleado
DROP TABLE TEmpleado;
GO

-- 77. Eliminar tabla TCargo
DROP TABLE TCargo;
GO

-- 78. Eliminar tabla TDepartamento
DROP TABLE TDepartamento;
GO

-- 79. Eliminar tabla TSucursal
DROP TABLE TSucursal;
GO

-- 80. Eliminar la base de datos
USE master;
GO
DROP DATABASE EmpresaSQL;
GO


-- ============================================================
-- DESAFÍOS ADICIONALES (81 – 90)
-- ============================================================

-- Recreamos la base de datos para los desafíos
CREATE DATABASE EmpresaSQL;
GO
USE EmpresaSQL;
GO

-- 81. Tabla TCliente con al menos 8 campos y restricciones
CREATE TABLE TCliente (
    nClienteID    INT           IDENTITY(1,1) PRIMARY KEY,
    cNIF          VARCHAR(20)   NOT NULL UNIQUE,
    cNombre       NVARCHAR(100) NOT NULL,
    cApellido     NVARCHAR(100) NOT NULL,
    cEmail        VARCHAR(150)  UNIQUE,
    cTelefono     VARCHAR(20),
    cDireccion    NVARCHAR(250),
    dFechaRegistro DATE         NOT NULL DEFAULT (GETDATE()),
    nLimiteCredito DECIMAL(12,2) CONSTRAINT CHK_LimiteCredito CHECK (nLimiteCredito >= 0),
    bActivo       BIT           NOT NULL DEFAULT (1),
    cGenero       CHAR(1)       CONSTRAINT CHK_GeneroCliente CHECK (cGenero IN ('M','F'))
);
GO

-- 82. Tabla TVenta relacionada con TCliente
CREATE TABLE TVenta (
    nVentaID      INT           IDENTITY(1,1) PRIMARY KEY,
    nClienteID    INT           NOT NULL,
    dFechaVenta   DATE          NOT NULL DEFAULT (GETDATE()),
    nMontoTotal   DECIMAL(12,2) NOT NULL CONSTRAINT CHK_Monto CHECK (nMontoTotal > 0),
    cDescripcion  NVARCHAR(250),
    cEstado       VARCHAR(20)   NOT NULL DEFAULT 'Pendiente'
                                CONSTRAINT CHK_EstadoVenta CHECK (cEstado IN ('Pendiente','Pagada','Cancelada')),
    CONSTRAINT FK_Venta_Cliente FOREIGN KEY (nClienteID) REFERENCES TCliente(nClienteID)
);
GO

-- 83. Registrar 20 clientes
INSERT INTO TCliente (cNIF, cNombre, cApellido, cEmail, cTelefono, cDireccion, nLimiteCredito, cGenero) VALUES
    ('C001','Ana',       'Pérez',     'aperez@mail.com',     '2222-0001','Calle 1 #101',  5000.00,'F'),
    ('C002','Luis',      'Sánchez',   'lsanchez@mail.com',   '2222-0002','Calle 2 #102',  3000.00,'M'),
    ('C003','María',     'Torres',    'mtorres@mail.com',    '2222-0003','Calle 3 #103',  7000.00,'F'),
    ('C004','Carlos',    'Ruiz',      'cruiz@mail.com',      '2222-0004','Calle 4 #104',  2000.00,'M'),
    ('C005','Sofía',     'Herrera',   'sherrera@mail.com',   '2222-0005','Calle 5 #105',  8000.00,'F'),
    ('C006','Andrés',    'Castro',    'acastro@mail.com',    '2222-0006','Calle 6 #106',  1500.00,'M'),
    ('C007','Elena',     'Vargas',    'evargas@mail.com',    '2222-0007','Calle 7 #107',  4000.00,'F'),
    ('C008','Miguel',    'Ortiz',     'mortiz@mail.com',     '2222-0008','Calle 8 #108',  6000.00,'M'),
    ('C009','Laura',     'Mendoza',   'lmendoza@mail.com',   '2222-0009','Calle 9 #109',  9000.00,'F'),
    ('C010','Diego',     'Silva',     'dsilva@mail.com',     '2222-0010','Calle 10 #110', 3500.00,'M'),
    ('C011','Valeria',   'Ríos',      'vrios@mail.com',      '2222-0011','Calle 11 #111', 2500.00,'F'),
    ('C012','Roberto',   'Mora',      'rmora@mail.com',      '2222-0012','Calle 12 #112', 1000.00,'M'),
    ('C013','Patricia',  'Flores',    'pflores@mail.com',    '2222-0013','Calle 13 #113', 5500.00,'F'),
    ('C014','Fernando',  'Gutiérrez', 'fgutierrez@mail.com', '2222-0014','Calle 14 #114', 4500.00,'M'),
    ('C015','Gabriela',  'Núñez',     'gnunez@mail.com',     '2222-0015','Calle 15 #115', 7500.00,'F'),
    ('C016','Héctor',    'Arias',     'harias@mail.com',     '2222-0016','Calle 16 #116', 3000.00,'M'),
    ('C017','Verónica',  'Lara',      'vlara@mail.com',      '2222-0017','Calle 17 #117', 6500.00,'F'),
    ('C018','Julián',    'Reyes',     'jreyes@mail.com',     '2222-0018','Calle 18 #118', 2000.00,'M'),
    ('C019','Natalia',   'Vega',      'nvega@mail.com',      '2222-0019','Calle 19 #119', 8500.00,'F'),
    ('C020','Sebastián', 'Campos',    'scampos@mail.com',    '2222-0020','Calle 20 #120', 1200.00,'M');
GO

-- 84. Registrar 50 ventas (distribuidas entre los 20 clientes)
INSERT INTO TVenta (nClienteID, dFechaVenta, nMontoTotal, cDescripcion, cEstado) VALUES
    (1,  '2024-01-05',  150.00,'Compra productos','Pagada'),
    (1,  '2024-02-10',  320.00,'Compra servicios','Pagada'),
    (2,  '2024-01-12',   80.00,'Papelería',        'Pagada'),
    (2,  '2024-03-18',  500.00,'Electrónica',      'Pendiente'),
    (3,  '2024-01-20', 1200.00,'Muebles',          'Pagada'),
    (3,  '2024-04-05',  250.00,'Ropa',             'Pagada'),
    (4,  '2024-02-14',  430.00,'Herramientas',     'Pendiente'),
    (4,  '2024-05-01',   90.00,'Alimentos',        'Pagada'),
    (5,  '2024-01-08', 2000.00,'Computadoras',     'Pagada'),
    (5,  '2024-03-25',  175.00,'Accesorios',       'Pagada'),
    (6,  '2024-02-20',  640.00,'Electrodomésticos','Pendiente'),
    (6,  '2024-06-01',  300.00,'Decoración',       'Pagada'),
    (7,  '2024-01-30',  520.00,'Calzado',          'Pagada'),
    (7,  '2024-04-18',   65.00,'Útiles',           'Cancelada'),
    (8,  '2024-02-05',  980.00,'Celulares',        'Pagada'),
    (8,  '2024-05-15',  210.00,'Repuestos',        'Pendiente'),
    (9,  '2024-03-10', 1500.00,'Joyas',            'Pagada'),
    (9,  '2024-06-20',  400.00,'Cosméticos',       'Pagada'),
    (10, '2024-01-22',  750.00,'Deportes',         'Pagada'),
    (10, '2024-04-30',  125.00,'Libros',           'Pagada'),
    (11, '2024-02-28',  890.00,'Juguetes',         'Pendiente'),
    (11, '2024-05-08',  560.00,'Musicales',        'Pagada'),
    (12, '2024-03-15',  230.00,'Artículos limpieza','Pagada'),
    (12, '2024-06-10',   45.00,'Snacks',           'Pagada'),
    (13, '2024-01-18', 1800.00,'Televisores',      'Pagada'),
    (13, '2024-04-22',  370.00,'Cámaras',          'Pendiente'),
    (14, '2024-02-09',  610.00,'Tablets',          'Pagada'),
    (14, '2024-05-27',  190.00,'Cables',           'Pagada'),
    (15, '2024-03-03', 2500.00,'Software',         'Pagada'),
    (15, '2024-06-15',  480.00,'Cursos',           'Pendiente'),
    (16, '2024-01-25',  340.00,'Servicios IT',     'Pagada'),
    (16, '2024-04-12',  720.00,'Hosting',          'Pagada'),
    (17, '2024-02-16',  950.00,'Dominio+Web',      'Pagada'),
    (17, '2024-05-20',  155.00,'Marketing',        'Pendiente'),
    (18, '2024-03-07',  415.00,'Publicidad',       'Pagada'),
    (18, '2024-06-25',  280.00,'Impresión',        'Pagada'),
    (19, '2024-01-14', 3000.00,'Consultoría',      'Pagada'),
    (19, '2024-04-08',  670.00,'Auditoría',        'Pagada'),
    (20, '2024-02-23',  130.00,'Transporte',       'Pagada'),
    (20, '2024-05-31',  490.00,'Fletes',           'Pendiente'),
    (1,  '2024-07-01',  220.00,'Compra julio',     'Pagada'),
    (3,  '2024-07-05',  880.00,'Compra julio',     'Pendiente'),
    (5,  '2024-07-10', 1100.00,'Compra julio',     'Pagada'),
    (7,  '2024-07-15',  360.00,'Compra julio',     'Pagada'),
    (9,  '2024-07-20', 1400.00,'Compra julio',     'Pagada'),
    (11, '2024-07-25',  530.00,'Compra julio',     'Pendiente'),
    (13, '2024-07-28',  810.00,'Compra julio',     'Pagada'),
    (15, '2024-08-01', 2200.00,'Compra agosto',    'Pagada'),
    (17, '2024-08-05',  470.00,'Compra agosto',    'Pagada'),
    (19, '2024-08-10', 3100.00,'Compra agosto',    'Pagada');
GO

-- 85. Actualizar montos de ventas según condición
--     (incrementar 5% las ventas en estado 'Pendiente')
UPDATE TVenta
SET nMontoTotal = nMontoTotal * 1.05
WHERE cEstado = 'Pendiente';
GO

-- 86. Eliminar clientes sin ventas
DELETE FROM TCliente
WHERE nClienteID NOT IN (SELECT DISTINCT nClienteID FROM TVenta);
GO

-- 87. Los 5 clientes con mayores compras (suma de ventas pagadas)
SELECT TOP 5
    c.nClienteID,
    c.cNombre + ' ' + c.cApellido AS NombreCliente,
    SUM(v.nMontoTotal)            AS TotalCompras
FROM TCliente c
INNER JOIN TVenta v ON c.nClienteID = v.nClienteID
WHERE v.cEstado = 'Pagada'
GROUP BY c.nClienteID, c.cNombre, c.cApellido
ORDER BY TotalCompras DESC;

-- 88. Ventas por mes
SELECT
    YEAR(dFechaVenta)  AS Año,
    MONTH(dFechaVenta) AS Mes,
    COUNT(*)           AS TotalVentas,
    SUM(nMontoTotal)   AS MontoTotal
FROM TVenta
GROUP BY YEAR(dFechaVenta), MONTH(dFechaVenta)
ORDER BY Año, Mes;

-- 89. Promedio de ventas por cliente
SELECT
    c.cNombre + ' ' + c.cApellido AS NombreCliente,
    COUNT(v.nVentaID)              AS NumeroVentas,
    AVG(v.nMontoTotal)             AS PromedioVenta
FROM TCliente c
INNER JOIN TVenta v ON c.nClienteID = v.nClienteID
GROUP BY c.nClienteID, c.cNombre, c.cApellido
ORDER BY PromedioVenta DESC;

-- 90. Reporte consolidado con JOIN entre tres tablas:
--     Cliente → Venta → Estado (se usa una subconsulta de resumen como tercera "tabla")
SELECT
    c.nClienteID,
    c.cNombre + ' ' + c.cApellido  AS NombreCliente,
    c.cEmail,
    v.nVentaID,
    v.dFechaVenta,
    v.nMontoTotal,
    v.cEstado,
    r.TotalVentasCliente
FROM TCliente c
INNER JOIN TVenta v
    ON c.nClienteID = v.nClienteID
INNER JOIN (
    SELECT nClienteID,
           SUM(nMontoTotal) AS TotalVentasCliente
    FROM TVenta
    GROUP BY nClienteID
) AS r ON c.nClienteID = r.nClienteID
ORDER BY c.nClienteID, v.dFechaVenta;
GO