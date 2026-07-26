-- =============================================================================
-- CONSULTAS DE EVALUACIÓN - GIMNASIO «FitCIMM» (SQL SERVER - T-SQL)
-- =============================================================================

USE fitcimm;
GO

-- -----------------------------------------------------------------------------
-- CONSULTA 1: Listar cada socio con la fecha de fin de su membresía más reciente y los días que le restan.
-- -----------------------------------------------------------------------------
SELECT 
    s.id_socio,
    s.documento,
    CONCAT(s.nombres, ' ', s.apellidos) AS socio,
    m.fecha_fin AS fecha_fin_ultima_membresia,
    DATEDIFF(day, CAST(GETDATE() AS DATE), m.fecha_fin) AS dias_restantes,
    CASE 
        WHEN m.fecha_fin IS NULL THEN 'SIN MEMBRESÍA'
        WHEN m.fecha_fin < CAST(GETDATE() AS DATE) THEN 'VENCIDA'
        WHEN DATEDIFF(day, CAST(GETDATE() AS DATE), m.fecha_fin) <= 5 THEN 'POR VENCER'
        ELSE 'VIGENTE'
    END AS estado_membresia
FROM socio s
LEFT JOIN (
    SELECT m1.*
    FROM membresia m1
    INNER JOIN (
        SELECT id_socio, MAX(id_membresia) AS max_id
        FROM membresia
        GROUP BY id_socio
    ) max_m ON m1.id_membresia = max_m.max_id
) m ON s.id_socio = m.id_socio
ORDER BY s.apellidos ASC, s.nombres ASC;
GO

-- -----------------------------------------------------------------------------
-- CONSULTA 2: Obtener el total recaudado por plan en un rango de fechas, ordenado de mayor a menor.
-- (Ejemplo de rango: últimos 30 días a la fecha actual)
-- -----------------------------------------------------------------------------
SELECT 
    p.id_plan,
    p.nombre AS nombre_plan,
    COUNT(m.id_membresia) AS total_membresias_vendidas,
    COALESCE(SUM(m.valor_pagado), 0.00) AS total_recaudado
FROM plan p
LEFT JOIN membresia m ON p.id_plan = m.id_plan 
    AND m.fecha_inicio BETWEEN DATEADD(day, -30, CAST(GETDATE() AS DATE)) AND CAST(GETDATE() AS DATE)
GROUP BY p.id_plan, p.nombre
ORDER BY total_recaudado DESC;
GO

-- -----------------------------------------------------------------------------
-- CONSULTA 3: Identificar los socios cuya membresía vence dentro de los próximos 5 días.
-- -----------------------------------------------------------------------------
SELECT 
    s.documento,
    CONCAT(s.nombres, ' ', s.apellidos) AS socio,
    p.nombre AS plan_actual,
    m.fecha_inicio,
    m.fecha_fin,
    DATEDIFF(day, CAST(GETDATE() AS DATE), m.fecha_fin) AS dias_restantes
FROM membresia m
INNER JOIN plan p ON m.id_plan = p.id_plan
INNER JOIN socio s ON m.id_socio = s.id_socio
INNER JOIN (
    SELECT id_socio, MAX(id_membresia) AS max_id 
    FROM membresia 
    GROUP BY id_socio
) ult ON m.id_membresia = ult.max_id
WHERE s.activo = 1 
  AND m.fecha_fin >= CAST(GETDATE() AS DATE) 
  AND DATEDIFF(day, CAST(GETDATE() AS DATE), m.fecha_fin) <= 5
ORDER BY m.fecha_fin ASC;
GO

-- -----------------------------------------------------------------------------
-- CONSULTA 4: Contar cuántos ingresos se registraron por día durante la última semana.
-- -----------------------------------------------------------------------------
SELECT 
    fecha_ingreso,
    COUNT(*) AS cantidad_ingresos
FROM ingreso
WHERE fecha_ingreso >= DATEADD(day, -7, CAST(GETDATE() AS DATE))
GROUP BY fecha_ingreso
ORDER BY fecha_ingreso DESC;
GO

-- -----------------------------------------------------------------------------
-- CONSULTA 5: Encontrar los socios activos que nunca han registrado un ingreso.
-- -----------------------------------------------------------------------------
SELECT 
    s.id_socio,
    s.documento,
    CONCAT(s.nombres, ' ', s.apellidos) AS socio,
    s.telefono,
    s.correo,
    s.fecha_nacimiento
FROM socio s
LEFT JOIN ingreso i ON s.id_socio = i.id_socio
WHERE s.activo = 1 
  AND i.id_ingreso IS NULL
ORDER BY s.apellidos ASC, s.nombres ASC;
GO
