# Sistema de Gestión de Gimnasio «FitCIMM» — Paipa (Boyacá)

Sistema web integral de gestión para el Gimnasio **«FitCIMM»**, desarrollado para optimizar la recepción, controlar el ingreso diario de socios, vender y renovar planes de membresía, e informar sobre el estado financiero y operativo del establecimiento.

---

## 📋 Tabla de Contenidos
1. [Descripción del Proyecto](#descripción-del-proyecto)
2. [Arquitectura y Tecnologías](#arquitectura-y-tecnologías)
3. [Ubicación de las Reglas de Negocio en el Código](#ubicación-de-las-reglas-de-negocio-en-el-código)
4. [Estructura del Proyecto](#estructura-del-proyecto)
5. [Requisitos Previos e Instalación](#requisitos-previos-e-instalación)
6. [Instrucciones de Ejecución](#instrucciones-de-ejecución)
7. [Módulos del Sistema y Capturas Conceptualizadas](#módulos-del-sistema-y-capturas-conceptualizadas)
8. [Archivos Entregables Exigidos](#archivos-entregables-exigidos)

---

## 1. Descripción del Proyecto
El gimnasio **«FitCIMM»** administraba el control de socios y recaudos mediante cuadernos físicos y archivos de Excel. Este sistema soluciona tres problemas críticos:
* **Control en Recepción:** Determina con certeza la vigencia de la membresía y bloquea el acceso a personas vencidas o inactivas.
* **Alertas de Vencimiento:** Notifica al administrador sobre membresías próximas a vencer (próximos 5 días) para agilizar renovaciones.
* **Métricas y Reportes:** Proporciona informes consolidados de ingresos diarios, recaudos por plan y socios activos.

---

## 2. Arquitectura y Tecnologías
* **Lenguaje:** Java 17+ (Jakarta EE 10 / Servlets & JSP)
* **Patrón de Arquitectura:** Arquitectura por capas estricta:
  * **Modelo (`modelo`):** Entidades DTO/POJO con API moderna de fechas `java.time` (`LocalDate`, `LocalTime`, `Period`, `ChronoUnit`).
  * **Persistencia (`dao`):** Acceso a datos con JDBC y `PreparedStatement` (cero concatenación directa de cadenas SQL).
  * **Lógica de Negocio (`servicio`):** Capa donde residen todas las validaciones y reglas RN-01 a RN-10.
  * **Controladores (`controller`):** Servlets que gestionan peticiones HTTP, atienden formularios y enrutan a la vista.
  * **Vistas (`webapp/views`):** Páginas JSP dinámicas con interfaz gráfica Bootstrap 5 y FontAwesome.
* **Base de Datos:** MySQL / MariaDB (también configurable para PostgreSQL o SQL Server vía `db.properties`).
* **Seguridad & Credenciales:** Datos de conexión parametrizados mediante `src/main/resources/db.properties`.

---

## 3. Ubicación de las Reglas de Negocio en el Código

| ID Regla | Descripción de la Regla | Clase y Método de Implementación |
| :--- | :--- | :--- |
| **RN-01** | El documento del socio es único. No se admiten duplicados. | [SocioService.java](file:///c:/Users/jenni/Downloads/GymGestion/GymGestion/src/main/java/servicio/SocioService.java#L20-L24) → `guardar()` |
| **RN-02** | Fecha fin = `fecha_inicio` + `duracion_dias` (Calculada automáticamente). | [MembresiaService.java](file:///c:/Users/jenni/Downloads/GymGestion/GymGestion/src/main/java/servicio/MembresiaService.java#L40-L45) → `venderOMembresia()` |
| **RN-03** | Sin membresías vigentes simultáneas. Si compra nueva, inicia al día siguiente de la fecha_fin actual. | [MembresiaService.java](file:///c:/Users/jenni/Downloads/GymGestion/GymGestion/src/main/java/servicio/MembresiaService.java#L31-L38) → `venderOMembresia()` |
| **RN-04** | Estado de membresía calculado (`VIGENTE`, `POR VENCER`, `VENCIDA`). | [Membresia.java](file:///c:/Users/jenni/Downloads/GymGestion/GymGestion/src/main/java/modelo/Membresia.java#L28-L42) → `getEstadoCalculado()` |
| **RN-05** | Socio vencido o inactivo no puede registrar ingreso. | [IngresoService.java](file:///c:/Users/jenni/Downloads/GymGestion/GymGestion/src/main/java/servicio/IngresoService.java#L45-L60) → `registrarIngresoPorDocumento()` |
| **RN-06** | Solo un ingreso por socio por día. Restricción en servicio y BD (`UNIQUE`). | [IngresoService.java](file:///c:/Users/jenni/Downloads/GymGestion/GymGestion/src/main/java/servicio/IngresoService.java#L61-L65) + Constraint en BD `script.sql` |
| **RN-07** | Valor del plan > 0 y duración entre 1 y 365 días. | [PlanService.java](file:///c:/Users/jenni/Downloads/GymGestion/GymGestion/src/main/java/servicio/PlanService.java#L16-L23) → `guardar()` |
| **RN-08** | Plan con membresías asociadas solo se puede inactivar (no eliminar). | [PlanService.java](file:///c:/Users/jenni/Downloads/GymGestion/GymGestion/src/main/java/servicio/PlanService.java#L32-L43) → `inactivar()` |
| **RN-09** | Socio debe ser mayor de 15 años a la fecha de registro. | [SocioService.java](file:///c:/Users/jenni/Downloads/GymGestion/GymGestion/src/main/java/servicio/SocioService.java#L26-L30) → `guardar()` |
| **RN-10** | Registros de membresías e ingresos son históricos y no se eliminan. | [MembresiaDao.java](file:///c:/Users/jenni/Downloads/GymGestion/GymGestion/src/main/java/dao/MembresiaDao.java) & [IngresoDao.java](file:///c:/Users/jenni/Downloads/GymGestion/GymGestion/src/main/java/dao/IngresoDao.java) |

---

## 4. Estructura del Proyecto

```text
GymGestion/
├── consultas.sql                     # Archivo con las 5 consultas del numeral 6.1
├── script.sql                        # Estructura DDL de tablas y datos de prueba
├── modelo-er.md                      # Diagrama Entidad-Relación y diccionario
├── README.md                         # Documentación general y sustentación
├── pom.xml                           # Descriptor Maven con dependencias JDBC y Servlet
└── src/
    └── main/
        ├── java/
        │   ├── controller/           # Servlets (SocioServlet, PlanServlet, etc.)
        │   ├── dao/                  # Data Access Objects (SocioDao, PlanDao, etc.)
        │   ├── modelo/               # Entidades y DTOs
        │   ├── servicio/             # Capa de Servicio con Reglas de Negocio (RN-01 a RN-10)
        │   └── util/                 # ConexionDB y lectura de db.properties
        ├── resources/
        │   └── db.properties         # Configuración de credenciales de BD
        └── webapp/
            ├── index.jsp              # Dashboard principal
            └── views/                # Vistas JSP por módulo (socios, planes, etc.)
```

---

## 5. Requisitos Previos e Instalación

1. **JDK 17 o superior** instalado.
2. **Servidor MySQL 8.0+** (o PostgreSQL / SQL Server).
3. **Apache Tomcat 10+** (compatible con Servlet API 6.0).
4. **IDE Java** (IntelliJ IDEA, Eclipse o NetBeans).

### Pasos de Configuración de Base de Datos:
1. Importar y ejecutar el script [script.sql](file:///c:/Users/jenni/Downloads/GymGestion/GymGestion/script.sql) en MySQL Workbench, phpMyAdmin o terminal:
   ```sql
   SOURCE script.sql;
   ```
2. Verificar las credenciales en `src/main/resources/db.properties`:
   ```properties
   db.driver=com.mysql.cj.jdbc.Driver
   db.url=jdbc:mysql://localhost:3306/fitcimm?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
   db.user=root
   db.password=su_contraseña
   ```

---

## 6. Instrucciones de Ejecución

1. Abrir el proyecto en su IDE preferido.
2. Configurar la ejecución en Tomcat 10+ o mediante Tomcat Maven Plugin (`mvn tomcat7:run` / despliegue WAR).
3. Acceder en el navegador a: `http://localhost:8080/GymGestion/`

---

## 7. Módulos del Sistema y Capturas Conceptualizadas

1. **Control de Ingreso (Recepción - RF-12 & RF-13):**
   - El recepcionista ingresa la cédula del socio.
   - El sistema valida instantáneamente la vigencia e informa los días restantes o deniega el paso con el motivo exacto (Vencido, Inactivo, o Ya ingresó hoy).

2. **Módulo de Socios (RF-01 a RF-06):**
   - Listado completo con estado derivado (`VIGENTE`, `POR VENCER`, `VENCIDA`).
   - Búsqueda dinámica por cédula o apellido (RF-06).
   - Formulario de alta/edición con validación de documento único (RN-01) y edad >= 15 años (RN-09).
   - Historial detallado de membresías por socio (RF-03).

3. **Módulo de Planes y Membresías (RF-07 a RF-11):**
   - Administración CRUD de planes (RF-07).
   - Módulo de venta y renovación con cálculo automático de fecha fin (RN-02) e inicio correlativo (RN-03).
   - Reporte de socios con membresía a vencer en los próximos 5 días (RF-11).

4. **Módulo de Reportes & Consultas SQL (RF-15 a RF-17 & 6.1):**
   - Reporte de socios vigentes (RF-15).
   - Recaudo total por plan agrupado y ordenado en rango de fechas (RF-16 / Q2).
   - Plan más vendido del mes (RF-17).
   - Conteo de accesos por día durante la última semana (Q4).
   - Socios activos sin ingresos registrados (Q5).

---

## 8. Archivos Entregables Exigidos
* `script.sql`: Estructura de tablas y datos de prueba.
* `consultas.sql`: Las 5 consultas requeridas en el numeral 6.1.
* `modelo-er.md`: Diagrama ER y diccionario de datos.
* `README.md`: Documentación formal del proyecto.
