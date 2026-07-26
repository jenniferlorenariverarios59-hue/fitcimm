# Modelo Entidad-Relación - Sistema de Gestión de Gimnasio «FitCIMM»

## 1. Diagrama Entidad-Relación (Mermaid)

```mermaid
erDiagram
    SOCIO ||--o{ MEMBRESIA : "adquiere (1:N)"
    PLAN ||--o{ MEMBRESIA : "corresponde (1:N)"
    SOCIO ||--o{ INGRESO : "registra (1:N)"

    SOCIO {
        int id_socio PK "Auto Increment"
        string documento UK "NOT NULL, Único"
        string nombres "NOT NULL"
        string apellidos "NOT NULL"
        string telefono "NULL"
        string correo "NULL"
        date fecha_nacimiento "NOT NULL, >15 años"
        boolean activo "DEFAULT TRUE"
    }

    PLAN {
        int id_plan PK "Auto Increment"
        string nombre UK "NOT NULL, Único"
        int duracion_dias "NOT NULL, 1 a 365"
        decimal valor "NOT NULL, > 0"
        boolean activo "DEFAULT TRUE"
    }

    MEMBRESIA {
        int id_membresia PK "Auto Increment"
        int id_socio FK "NOT NULL"
        int id_plan FK "NOT NULL"
        date fecha_inicio "NOT NULL"
        date fecha_fin "NOT NULL (Calculada)"
        decimal valor_pagado "NOT NULL"
    }

    INGRESO {
        int id_ingreso PK "Auto Increment"
        int id_socio FK "NOT NULL"
        date fecha_ingreso "NOT NULL"
        time hora_ingreso "NOT NULL"
    }
```

---

## 2. Descripción del Diccionario de Datos

### Tabla `socio`
| Campo | Tipo | Restricciones | Descripción |
| :--- | :--- | :--- | :--- |
| `id_socio` | `INT` | PK, AUTO_INCREMENT | Identificador interno único del socio. |
| `documento` | `VARCHAR(15)` | NOT NULL, UNIQUE | Cédula o documento de identidad (RN-01). |
| `nombres` | `VARCHAR(60)` | NOT NULL | Nombres del socio. |
| `apellidos` | `VARCHAR(60)` | NOT NULL | Apellidos del socio. |
| `telefono` | `VARCHAR(15)` | NULL | Número telefónico de contacto. |
| `correo` | `VARCHAR(80)` | NULL | Correo electrónico institucional o personal. |
| `fecha_nacimiento` | `DATE` | NOT NULL | Usado para validar edad mínima de 15 años (RN-09). |
| `activo` | `BOOLEAN` | DEFAULT TRUE | Permite el borrado lógico del socio. |

### Tabla `plan`
| Campo | Tipo | Restricciones | Descripción |
| :--- | :--- | :--- | :--- |
| `id_plan` | `INT` | PK, AUTO_INCREMENT | Identificador interno del plan. |
| `nombre` | `VARCHAR(40)` | NOT NULL, UNIQUE | Nombre comercial del plan (Mensual, Anual, etc.). |
| `duracion_dias` | `INT` | NOT NULL, CHECK(1..365) | Días de vigencia otorgados por el plan (RN-07). |
| `valor` | `DECIMAL(10,2)`| NOT NULL, CHECK(>0) | Precio público del plan (RN-07). |
| `activo` | `BOOLEAN` | DEFAULT TRUE | Indica si el plan sigue a la venta (RN-08). |

### Tabla `membresia`
| Campo | Tipo | Restricciones | Descripción |
| :--- | :--- | :--- | :--- |
| `id_membresia` | `INT` | PK, AUTO_INCREMENT | Identificador interno de la transacción. |
| `id_socio` | `INT` | FK -> `socio(id_socio)` | Socio comprador de la membresía. |
| `id_plan` | `INT` | FK -> `plan(id_plan)` | Plan adquirido. |
| `fecha_inicio` | `DATE` | NOT NULL | Fecha de inicio de vigencia. |
| `fecha_fin` | `DATE` | NOT NULL | Calculada automáticamente: `fecha_inicio + duracion_dias` (RN-02). |
| `valor_pagado` | `DECIMAL(10,2)`| NOT NULL | Monto cobrado por la venta. |

### Tabla `ingreso`
| Campo | Tipo | Restricciones | Descripción |
| :--- | :--- | :--- | :--- |
| `id_ingreso` | `INT` | PK, AUTO_INCREMENT | Registro único de acceso diario. |
| `id_socio` | `INT` | FK -> `socio(id_socio)` | Socio que accede a las instalaciones. |
| `fecha_ingreso` | `DATE` | NOT NULL | Fecha calendario del ingreso. |
| `hora_ingreso` | `TIME` | NOT NULL | Hora exacta de marcado. |

> **Restricción Especial:** `UNIQUE (id_socio, fecha_ingreso)` garantiza a nivel de base de datos el cumplimiento de la regla **RN-06** (Solo un ingreso por socio por día).
