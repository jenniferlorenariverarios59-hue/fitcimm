<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="modelo.Membresia" %>
<%@ page import="modelo.Socio" %>
<%@ page import="modelo.dto.RecaudoPlanDTO" %>
<%@ page import="modelo.dto.IngresoDiaDTO" %>
<%
    String tipoActual = (String) request.getAttribute("tipoActual");
    if (tipoActual == null) tipoActual = "dashboard";

    List<RecaudoPlanDTO> recaudos = (List<RecaudoPlanDTO>) request.getAttribute("recaudos");
    List<Membresia> activosVigentes = (List<Membresia>) request.getAttribute("activosVigentes");
    List<Membresia> proximasVencer = (List<Membresia>) request.getAttribute("proximasVencer");
    List<IngresoDiaDTO> ingresosSemana = (List<IngresoDiaDTO>) request.getAttribute("ingresosSemana");
    List<Socio> sociosSinIngreso = (List<Socio>) request.getAttribute("sociosSinIngreso");
    RecaudoPlanDTO planMasVendido = (RecaudoPlanDTO) request.getAttribute("planMasVendido");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Módulo de Reportes & Consultas SQL - FitCIMM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f8f9fa; min-height: 100vh; display: flex; flex-direction: column; }
        .nav-pills .nav-link.active { background-color: #0f172a; color: #ffc107; font-weight: 700; }
        .nav-pills .nav-link { color: #334155; font-weight: 600; }
    </style>
</head>
<body>

<jsp:include page="/views/common/navbar.jsp" />

<div class="container my-4 flex-grow-1">
    <jsp:include page="/views/common/alerts.jsp" />

    <div class="mb-4">
        <h2 class="fw-bold mb-0 text-dark"><i class="fas fa-chart-bar text-info me-2"></i> Módulo de Reportes & Consultas Especiales (Sec. 6.1 & RF-15 a 17)</h2>
        <p class="text-muted small">Panel analítico del gimnasio FitCIMM con consultas SQL agregadas y agrupadas.</p>
    </div>

    <!-- Navegación de Reportes -->
    <ul class="nav nav-pills mb-4 card p-2 border-0 shadow-sm flex-row">
        <li class="nav-item">
            <a class="nav-link <%= "dashboard".equals(tipoActual) ? "active" : "" %>" href="${pageContext.request.contextPath}/reportes?tipo=dashboard">
                <i class="fas fa-tachometer-alt me-1"></i> Resumen General
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link <%= "recaudos".equals(tipoActual) ? "active" : "" %>" href="${pageContext.request.contextPath}/reportes?tipo=recaudos">
                <i class="fas fa-hand-holding-usd me-1"></i> Recaudo por Plan (RF-16 / Q2)
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link <%= "activos".equals(tipoActual) ? "active" : "" %>" href="${pageContext.request.contextPath}/reportes?tipo=activos">
                <i class="fas fa-user-check me-1"></i> Socios Vigentes (RF-15)
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link <%= "planMasVendido".equals(tipoActual) ? "active" : "" %>" href="${pageContext.request.contextPath}/reportes?tipo=planMasVendido">
                <i class="fas fa-trophy me-1"></i> Plan del Mes (RF-17)
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link <%= "ingresosSemana".equals(tipoActual) ? "active" : "" %>" href="${pageContext.request.contextPath}/reportes?tipo=ingresosSemana">
                <i class="fas fa-calendar-week me-1"></i> Ingresos Semana (Q4)
            </a>
        </li>
        <li class="nav-item">
            <a class="nav-link <%= "sinIngresos".equals(tipoActual) ? "active" : "" %>" href="${pageContext.request.contextPath}/reportes?tipo=sinIngresos">
                <i class="fas fa-user-clock me-1"></i> Sin Ingresos (Q5)
            </a>
        </li>
    </ul>

    <!-- SECCIÓN: Dashboard Resumen General -->
    <% if ("dashboard".equals(tipoActual)) { %>
    <div class="row g-4 mb-4">

        <!-- Card Plan Más Vendido del Mes (RF-17) -->
        <div class="col-md-4">
            <div class="card shadow-sm border-0 bg-dark text-white h-100">
                <div class="card-body p-4 text-center">
                    <i class="fas fa-trophy fa-3x text-warning mb-3"></i>
                    <h6 class="text-uppercase text-warning fw-bold mb-1">Plan Más Vendido del Mes (RF-17)</h6>
                    <% if (planMasVendido != null) { %>
                        <h3 class="fw-bold"><%= planMasVendido.getNombrePlan() %></h3>
                        <p class="mb-0 fs-5"><%= planMasVendido.getTotalVentas() %> ventas — Recaudado: $<%= String.format("%.2f", planMasVendido.getTotalRecaudado()) %></p>
                    <% } else { %>
                        <p class="text-muted mb-0">Sin ventas registradas este mes.</p>
                    <% } %>
                </div>
            </div>
        </div>

        <!-- Card Socios Activos Vigentes (RF-15) -->
        <div class="col-md-4">
            <div class="card shadow-sm border-0 bg-success text-white h-100">
                <div class="card-body p-4 text-center">
                    <i class="fas fa-users-check fa-3x text-white mb-3"></i>
                    <h6 class="text-uppercase text-white fw-bold mb-1">Socios Activos con Membresía Vigente (RF-15)</h6>
                    <h2 class="display-5 fw-bold mb-0"><%= activosVigentes != null ? activosVigentes.size() : 0 %></h2>
                    <p class="small mb-0 opacity-75">Socios al día ingresando a las instalaciones</p>
                </div>
            </div>
        </div>

        <!-- Card Próximos Vencimientos (RF-11 / Q3) -->
        <div class="col-md-4">
            <div class="card shadow-sm border-0 bg-warning text-dark h-100">
                <div class="card-body p-4 text-center">
                    <i class="fas fa-clock fa-3x mb-3"></i>
                    <h6 class="text-uppercase fw-bold mb-1">Por Vencer en Próximos 5 Días (Q3 / RF-11)</h6>
                    <h2 class="display-5 fw-bold mb-0"><%= proximasVencer != null ? proximasVencer.size() : 0 %></h2>
                    <p class="small mb-0">Socios candidatos a renovación inmediata</p>
                </div>
            </div>
        </div>
    </div>
    <% } %>

    <!-- SECCIÓN: Recaudo por Plan (RF-16 / Q2) -->
    <% if ("dashboard".equals(tipoActual) || "recaudos".equals(tipoActual)) { %>
    <div class="card shadow-sm border-0 mb-4">
        <div class="card-header bg-dark text-white fw-bold d-flex justify-content-between align-items-center">
            <span><i class="fas fa-coins text-warning me-2"></i> Total Recaudado por Plan (Consulta 6.1 #2 / RF-16)</span>
        </div>
        <div class="card-body">
            <% if ("recaudos".equals(tipoActual)) { %>
            <form action="${pageContext.request.contextPath}/reportes" method="get" class="row g-2 mb-3">
                <input type="hidden" name="tipo" value="recaudos">
                <div class="col-md-4">
                    <label class="form-label fw-bold">Fecha Inicio:</label>
                    <input type="date" name="fechaInicio" class="form-control" value="<%= request.getAttribute("fechaInicio") %>">
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-bold">Fecha Fin:</label>
                    <input type="date" name="fechaFin" class="form-control" value="<%= request.getAttribute("fechaFin") %>">
                </div>
                <div class="col-md-4 d-flex align-items-end">
                    <button type="submit" class="btn btn-primary fw-bold w-100"><i class="fas fa-filter me-1"></i> Filtrar Recaudo</button>
                </div>
            </form>
            <% } %>

            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>ID Plan</th>
                            <th>Nombre del Plan</th>
                            <th>Total Membresías Vendidas</th>
                            <th>Total Recaudado ($)</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (recaudos != null && !recaudos.isEmpty()) {
                                double sumaTotal = 0;
                                for (RecaudoPlanDTO r : recaudos) {
                                    sumaTotal += r.getTotalRecaudado();
                        %>
                        <tr>
                            <td class="fw-bold">#<%= r.getIdPlan() %></td>
                            <td><strong class="text-dark fs-6"><%= r.getNombrePlan() %></strong></td>
                            <td><span class="badge bg-info text-dark fs-6"><%= r.getTotalVentas() %> ventas</span></td>
                            <td class="fw-bold text-success fs-6">$<%= String.format("%.2f", r.getTotalRecaudado()) %></td>
                        </tr>
                        <%
                                }
                        %>
                        <tr class="table-dark fw-bold">
                            <td colspan="3" class="text-end">GRAN TOTAL RECAUDADO:</td>
                            <td class="text-warning fs-5">$<%= String.format("%.2f", sumaTotal) %></td>
                        </tr>
                        <%
                            } else {
                        %>
                        <tr>
                            <td colspan="4" class="text-center text-muted py-3">No hay registros de recaudo para el rango de fechas.</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <% } %>

    <!-- SECCIÓN: Socios Activos Vigentes (RF-15) -->
    <% if ("activos".equals(tipoActual)) { %>
    <div class="card shadow-sm border-0 mb-4">
        <div class="card-header bg-success text-white fw-bold">
            <i class="fas fa-user-check me-2"></i> Reporte de Socios Activos con Membresía Vigente (RF-15)
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-striped align-middle mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th>Documento</th>
                            <th>Socio</th>
                            <th>Plan Vigente</th>
                            <th>Fecha Fin</th>
                            <th>Días Restantes</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (activosVigentes != null && !activosVigentes.isEmpty()) {
                                for (Membresia m : activosVigentes) {
                        %>
                        <tr>
                            <td class="fw-bold"><%= m.getDocumentoSocio() %></td>
                            <td><strong class="text-dark"><%= m.getNombreSocio() %></strong></td>
                            <td><%= m.getNombrePlan() %></td>
                            <td><%= m.getFechaFin() %></td>
                            <td><span class="badge bg-success"><%= m.getDiasRestantes() %> días</span></td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="5" class="text-center text-muted py-3">No hay socios activos con membresía vigente.</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <% } %>

    <!-- SECCIÓN: Ingresos por Día en la Última Semana (Consulta 6.1 #4) -->
    <% if ("dashboard".equals(tipoActual) || "ingresosSemana".equals(tipoActual)) { %>
    <div class="card shadow-sm border-0 mb-4">
        <div class="card-header bg-dark text-white fw-bold">
            <i class="fas fa-chart-line text-info me-2"></i> Ingresos Registrados por Día durante la Última Semana (Consulta 6.1 #4)
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>Fecha</th>
                            <th>Cantidad de Ingresos Registrados</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (ingresosSemana != null && !ingresosSemana.isEmpty()) {
                                for (IngresoDiaDTO idto : ingresosSemana) {
                        %>
                        <tr>
                            <td class="fw-bold"><i class="fas fa-calendar-day text-primary me-2"></i><%= idto.getFecha() %></td>
                            <td><span class="badge bg-primary fs-6 px-3 py-2"><%= idto.getCantidadIngresos() %> accesos</span></td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="2" class="text-center text-muted py-3">No hay registro de ingresos en la última semana.</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <% } %>

    <!-- SECCIÓN: Socios Activos Sin Ingresos (Consulta 6.1 #5) -->
    <% if ("dashboard".equals(tipoActual) || "sinIngresos".equals(tipoActual)) { %>
    <div class="card shadow-sm border-0 mb-4">
        <div class="card-header bg-secondary text-white fw-bold">
            <i class="fas fa-user-clock me-2"></i> Socios Activos que Nunca Han Registrado un Ingreso (Consulta 6.1 #5)
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-light">
                        <tr>
                            <th>Documento</th>
                            <th>Nombre Completo</th>
                            <th>Teléfono</th>
                            <th>Correo Electrónico</th>
                            <th>Acción</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (sociosSinIngreso != null && !sociosSinIngreso.isEmpty()) {
                                for (Socio s : sociosSinIngreso) {
                        %>
                        <tr>
                            <td class="fw-bold"><%= s.getDocumento() %></td>
                            <td><strong class="text-dark"><%= s.getNombreCompleto() %></strong></td>
                            <td><%= s.getTelefono() != null ? s.getTelefono() : "N/A" %></td>
                            <td><%= s.getCorreo() != null ? s.getCorreo() : "N/A" %></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/socios?accion=detalle&id=<%= s.getIdSocio() %>" class="btn btn-outline-info btn-sm fw-bold">
                                    <i class="fas fa-eye"></i> Ver Perfil
                                </a>
                            </td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="5" class="text-center text-muted py-3">Todos los socios activos han registrado al menos un ingreso.</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <% } %>

</div>

<jsp:include page="/views/common/footer.jsp" />

</body>
</html>
