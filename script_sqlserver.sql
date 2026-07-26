-- =============================================================================
-- BASE DE DATOS Y ESTRUCTURA DE TABLAS PARA EL GIMNASIO «FitCIMM» (SQL SERVER)
-- =============================================================================

IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'fitcimm')
BEGIN
    CREATE DATABASE fitcimm;
END
GO

USE fitcimm;
GO

-- Limpieza de tablas existentes
IF OBJECT_ID('dbo.ingreso', 'U') IS NOT NULL DROP TABLE dbo.ingreso;
IF OBJECT_ID('dbo.membresia', 'U') IS NOT NULL DROP TABLE dbo.membresia;
IF OBJECT_ID('dbo.plan', 'U') IS NOT NULL DROP TABLE dbo.plan;
IF OBJECT_ID('dbo.socio', 'U') IS NOT NULL DROP TABLE dbo.socio;
GO

-- Tabla 1: socio
CREATE TABLE socio (
    id_socio INT IDENTITY(1,1) PRIMARY KEY,
    documento VARCHAR(15) NOT NULL UNIQUE,
    nombres VARCHAR(60) NOT NULL,
    apellidos VARCHAR(60) NOT NULL,
    telefono VARCHAR(15),
    correo VARCHAR(80),
    fecha_nacimiento DATE NOT NULL,
    activo BIT DEFAULT 1
);
GO

-- Tabla 2: plan
CREATE TABLE plan (
    id_plan INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(40) NOT NULL UNIQUE,
    duracion_dias INT NOT NULL CHECK (duracion_dias > 0 AND duracion_dias <= 365),
    valor DECIMAL(10,2) NOT NULL CHECK (valor > 0),
    activo BIT DEFAULT 1
);
GO

-- Tabla 3: membresia
CREATE TABLE membresia (
    id_membresia INT IDENTITY(1,1) PRIMARY KEY,
    id_socio INT NOT NULL,
    id_plan INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    valor_pagado DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_mem_socio FOREIGN KEY (id_socio) REFERENCES socio(id_socio),
    CONSTRAINT fk_mem_plan FOREIGN KEY (id_plan) REFERENCES plan(id_plan)
);
GO

-- Tabla 4: ingreso (con restricción UNIQUE para RN-06)
CREATE TABLE ingreso (
    id_ingreso INT IDENTITY(1,1) PRIMARY KEY,
    id_socio INT NOT NULL,
    fecha_ingreso DATE NOT NULL,
    hora_ingreso TIME NOT NULL,
    CONSTRAINT fk_ingreso_socio FOREIGN KEY (id_socio) REFERENCES socio(id_socio),
    CONSTRAINT uk_socio_fecha UNIQUE (id_socio, fecha_ingreso)
);
GO

-- =============================================================================
-- DATOS DE PRUEBA (SEED DATA PARA SQL SERVER)
-- =============================================================================

-- Inserción de 4 Planes
INSERT INTO plan (nombre, duracion_dias, valor, activo) VALUES
('Dia', 1, 8000.00, 1),
('Mensual', 30, 75000.00, 1),
('Trimestral', 90, 195000.00, 1),
('Anual', 365, 650000.00, 1);
GO

-- Inserción de 8 Socios mayores de 15 años (RN-09)
INSERT INTO socio (documento, nombres, apellidos, telefono, correo, fecha_nacimiento, activo) VALUES
('1049283741', 'Carlos Alberto', 'Gómez Pérez', '3101234567', 'carlos.gomez@gmail.com', '1995-04-12', 1),
('1049283742', 'María Fernanda', 'Rodríguez Silva', '3119876543', 'maria.rodriguez@hotmail.com', '2000-08-25', 1),
('1049283743', 'Juan David', 'López Martínez', '3124567890', 'juan.lopez@yahoo.com', '1988-11-03', 1),
('1049283744', 'Ana Sofía', 'Morales Torres', '3137654321', 'ana.morales@gmail.com', '2002-02-14', 1),
('1049283745', 'Diego Alejandro', 'Vargas Castro', '3146549870', 'diego.vargas@outlook.com', '1992-06-30', 1),
('1049283746', 'Laura Catalina', 'Rojas Benítez', '3153216549', 'laura.rojas@gmail.com', '2004-09-18', 1),
('1049283747', 'Andrés Felipe', 'Herrera Díaz', '3169871234', 'andres.herrera@gmail.com', '1985-01-05', 1),
('1049283748', 'Valeria', 'Castillo Mendoza', '3174561230', 'valeria.castillo@gmail.com', '2005-12-20', 1);
GO

-- Inserción de Membresías (casos: VIGENTE, POR VENCER, VENCIDA)
-- Socio 1 (VIGENTE - Anual)
INSERT INTO membresia (id_socio, id_plan, fecha_inicio, fecha_fin, valor_pagado) VALUES
(1, 4, DATEADD(day, -30, CAST(GETDATE() AS DATE)), DATEADD(day, 335, CAST(GETDATE() AS DATE)), 650000.00);

-- Socio 2 (VIGENTE - Mensual)
INSERT INTO membresia (id_socio, id_plan, fecha_inicio, fecha_fin, valor_pagado) VALUES
(2, 2, DATEADD(day, -10, CAST(GETDATE() AS DATE)), DATEADD(day, 20, CAST(GETDATE() AS DATE)), 75000.00);

-- Socio 3 (POR VENCER - Faltan 3 días)
INSERT INTO membresia (id_socio, id_plan, fecha_inicio, fecha_fin, valor_pagado) VALUES
(3, 2, DATEADD(day, -27, CAST(GETDATE() AS DATE)), DATEADD(day, 3, CAST(GETDATE() AS DATE)), 75000.00);

-- Socio 4 (POR VENCER - Faltan 1 día)
INSERT INTO membresia (id_socio, id_plan, fecha_inicio, fecha_fin, valor_pagado) VALUES
(4, 3, DATEADD(day, -89, CAST(GETDATE() AS DATE)), DATEADD(day, 1, CAST(GETDATE() AS DATE)), 195000.00);

-- Socio 5 (VENCIDA - Venció hace 15 días)
INSERT INTO membresia (id_socio, id_plan, fecha_inicio, fecha_fin, valor_pagado) VALUES
(5, 2, DATEADD(day, -45, CAST(GETDATE() AS DATE)), DATEADD(day, -15, CAST(GETDATE() AS DATE)), 75000.00);

-- Socio 6 (VENCIDA - Venció hace 2 meses y Renovó VIGENTE)
INSERT INTO membresia (id_socio, id_plan, fecha_inicio, fecha_fin, valor_pagado) VALUES
(6, 2, DATEADD(day, -90, CAST(GETDATE() AS DATE)), DATEADD(day, -60, CAST(GETDATE() AS DATE)), 75000.00),
(6, 3, DATEADD(day, -10, CAST(GETDATE() AS DATE)), DATEADD(day, 80, CAST(GETDATE() AS DATE)), 195000.00);

-- Socio 7 (Historial múltiple: 2 vencidas, 1 VIGENTE)
INSERT INTO membresia (id_socio, id_plan, fecha_inicio, fecha_fin, valor_pagado) VALUES
(7, 1, DATEADD(day, -60, CAST(GETDATE() AS DATE)), DATEADD(day, -59, CAST(GETDATE() AS DATE)), 8000.00),
(7, 2, DATEADD(day, -40, CAST(GETDATE() AS DATE)), DATEADD(day, -10, CAST(GETDATE() AS DATE)), 75000.00),
(7, 2, DATEADD(day, -5, CAST(GETDATE() AS DATE)), DATEADD(day, 25, CAST(GETDATE() AS DATE)), 75000.00);
GO

-- Inserción de Ingresos de Prueba
INSERT INTO ingreso (id_socio, fecha_ingreso, hora_ingreso) VALUES
(1, CAST(GETDATE() AS DATE), '07:30:00'),
(2, CAST(GETDATE() AS DATE), '08:15:00'),
(3, CAST(GETDATE() AS DATE), '09:00:00'),
(1, DATEADD(day, -1, CAST(GETDATE() AS DATE)), '07:45:00'),
(2, DATEADD(day, -1, CAST(GETDATE() AS DATE)), '08:30:00'),
(6, DATEADD(day, -2, CAST(GETDATE() AS DATE)), '17:00:00'),
(7, DATEADD(day, -3, CAST(GETDATE() AS DATE)), '18:15:00');
GO
