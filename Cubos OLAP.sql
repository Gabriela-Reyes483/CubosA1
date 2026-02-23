create database DatosGenerales
use DatosGenerales

/* Tabla 3: Sucursal */
CREATE TABLE dbo.sucursal (
    ID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    nombre_sucursal NVARCHAR(100) NOT NULL,
    ciudad NVARCHAR(60) NOT NULL,
    direccion NVARCHAR(150) NOT NULL,
    cantidad_ventas_anuales DECIMAL(12,2) NOT NULL
        CHECK (cantidad_ventas_anuales >= 0)
);
GO

/* Tabla 1: datospersonales */
CREATE TABLE dbo.datospersonales (
    ID INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    nombre NVARCHAR(100) NOT NULL,
    direccion NVARCHAR(150) NOT NULL,
    ciudad NVARCHAR(60) NOT NULL,
    num_telefono NVARCHAR(20) NOT NULL,
    email NVARCHAR(120) NOT NULL UNIQUE,
    genero CHAR(1) NOT NULL
        CHECK (genero IN ('M','F'))  -- M=Masculino, F=Femenino
);
GO

/* Tabla 2: datosempleado */
CREATE TABLE dbo.datosempleado (
    codigo INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    fk_datospersonales INT NOT NULL,
    fk_sucursal INT NOT NULL,
    cargo NVARCHAR(60) NOT NULL,
    horario NVARCHAR(60) NOT NULL,
    salario DECIMAL(10,2) NOT NULL
        CHECK (salario >= 0),

    CONSTRAINT FK_datosempleado_datospersonales
        FOREIGN KEY (fk_datospersonales) REFERENCES dbo.datospersonales(ID),

    CONSTRAINT FK_datosempleado_sucursal
        FOREIGN KEY (fk_sucursal) REFERENCES dbo.sucursal(ID)
);
GO

USE datosgenerales;
GO

/* 10 registros: sucursal */

INSERT INTO dbo.sucursal (nombre_sucursal, ciudad, direccion, cantidad_ventas_anuales)
VALUES
(N'Sucursal Gotham Centro',       N'CDMX',     N'Av. Reforma 100, Cuauhtémoc',          9250000.00),
(N'Sucursal Metropolis Norte',    N'Monterrey',N'Av. Universidad 450, San Nicolás',     8700000.00),
(N'Sucursal Wakanda Tech',        N'Guadalajara',N'Av. Vallarta 2100, Zapopan',         9900000.00),
(N'Sucursal Springfield',         N'Puebla',   N'Blvd. Atlixco 300, Centro',            3100000.00),
(N'Sucursal Hogsmeade',           N'Querétaro',N'Av. Constituyentes 777, Centro',       5400000.00),
(N'Sucursal Stars Hollow',        N'Toluca',   N'Av. Independencia 1200, Centro',      2750000.00),
(N'Sucursal Hawkins',             N'Mérida',   N'Calle 60 250, Centro',                 2200000.00),
(N'Sucursal Pandaville',          N'Tijuana',  N'Blvd. Agua Caliente 1500, Zona Río',  4600000.00),
(N'Sucursal Isla Nublar',         N'Cancún',   N'Km 8.5 Zona Hotelera, Plaza Coral',   1200000.00),  
(N'Sucursal Bikini Bottom',       N'León',     N'Blvd. López Mateos 900, Centro',      3850000.00);
GO


/* 10 registros: datospersonales */

INSERT INTO dbo.datospersonales (nombre, direccion, ciudad, num_telefono, email, genero)
VALUES
(N'Tony Stark',        N'Av. Industrias 108',      N'CDMX',       N'55 1000 0001', N'tony.stark@compuventas.com',        'M'),
(N'Hermione Granger',  N'Calle Biblioteca 9',      N'Querétaro',  N'44 2000 0002', N'hermione.granger@compuventas.com',  'F'),
(N'Bruce Wayne',       N'Calle Nocturna 1',        N'Monterrey',  N'81 3000 0003', N'bruce.wayne@compuventas.com',       'M'),
(N'Diana Prince',      N'Av. Amazonas 77',         N'Guadalajara',N'33 4000 0004', N'diana.prince@compuventas.com',      'F'),
(N'Peter Parker',      N'Calle Vecino 21',         N'Puebla',     N'22 5000 0005', N'peter.parker@compuventas.com',      'M'),
(N'Leia Organa',       N'Av. Rebelión 12',         N'Mérida',     N'99 6000 0006', N'leia.organa@compuventas.com',       'F'),
(N'Walter White',      N'Calle Química 308',       N'Toluca',     N'72 7000 0007', N'walter.white@compuventas.com',      'M'),
(N'Ellie Williams',    N'Av. Supervivencia 14',    N'Tijuana',    N'66 8000 0008', N'ellie.williams@compuventas.com',    'F'),
(N'Naruto Uzumaki',    N'Av. Hokage 7',            N'León',       N'47 9000 0009', N'naruto.uzumaki@compuventas.com',    'M'),
(N'Rick Sanchez',      N'Calle Multiverso 404',    N'Cancún',     N'99 1100 0010', N'rick.sanchez@compuventas.com',      'M');
GO

/* 10 registros: datosempleado */

INSERT INTO dbo.datosempleado (fk_datospersonales, fk_sucursal, cargo, horario, salario)
VALUES
(1,  3, N'Director de Ventas',        N'L-V 09:00-18:00', 85000.00), 
(2,  5, N'Analista de Inventario',    N'L-V 10:00-19:00', 32000.00),
(3,  1, N'Gerente de Sucursal',       N'L-S 09:00-17:00', 52000.00),
(4,  3, N'Especialista de Hardware',  N'L-V 11:00-20:00', 41000.00),
(5,  4, N'Asesor de Ventas',          N'L-D 12:00-20:00', 28000.00),
(6,  2, N'Atención a Clientes',       N'L-V 09:00-18:00', 26000.00),
(7,  6, N'Administrador de Sistemas', N'L-V 08:00-17:00', 47000.00),
(8,  8, N'Soporte Técnico',           N'L-S 10:00-18:00', 24000.00),
(9, 10, N'Auxiliar de Almacén',       N'L-S 09:00-17:00', 20000.00),
(10, 9, N'Consultor TI',              N'L-V 12:00-21:00', 60000.00);
GO

