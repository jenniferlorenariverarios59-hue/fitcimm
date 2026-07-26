<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="modelo.Ingreso" %>
<%@ page import="java.time.LocalDate" %>
<%
    List<Ingreso> lista = (List<Ingreso>) request.getAttribute("ingresos");
    LocalDate fechaFiltro = (LocalDate) request.getAttribute("fechaFiltro");
    if (fechaFiltro == null) fechaFiltro = LocalDate.now();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Consulta de Ingresos por Fecha - FitCIMM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f8f9fa; min-height: 100vh; display: flex; flex-direction: column; }
    </style>
</head>
<body>

<jsp:include page="/views/common/navbar.jsp" />

<div class="container my-4 flex-grow-1">
    <jsp:include page="/views/common/alerts.jsp" />

    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h2 class="fw-bold mb-0 text-dark"><i class="fas fa-history text-success me-2"></i> Consulta de Ingresos por Fecha (RF-14)</h2>
            <p class="text-muted small mb-0">Listado de accesos diarios registrados en las instalaciones del gimnasio FitCIMM.</p>
        </div>
        <div>
            <a href="${pageContext.request.contextPath}/ingresos?accion=registro" class="btn btn-success fw-bold shadow-sm">
                <i class="fas fa-id-card me-1"></i> Nueva Verificación de Ingreso
            </a>
        </div>
    </div>

    <!-- Filtro de Fecha (RF-14) -->
    <div class="card shadow-sm border-0 mb-4">
        <div class="card-body p-3">
            <form action="${pageContext.request.contextPath}/ingresos" method="get" class="row g-2 align-items-center">
                <input type="hidden" name="accion" value="listar">
                <div class="col-md-8">
                    <div class="input-group">
                        <span class="input-group-text bg-white fw-bold"><i class="fas fa-calendar me-2"></i>Seleccionar Fecha:</span>
                        <input type="date" name="fecha" class="form-control" value="<%= fechaFiltro %>">
                    </div>
                </div>
                <div class="col-md-4 d-flex gap-2">
                    <button type="submit" class="btn btn-primary w-100 fw-bold"><i class="fas fa-filter me-1"></i> Filtrar Ingresos</button>
                    <a href="${pageContext.request.contextPath}/ingresos?accion=listar" class="btn btn-outline-secondary" title="Hoy"><i class="fas fa-clock"></i> Hoy</a>
                </div>
            </form>
        </div>
    </div>

    <!-- Tabla de Ingresos -->
    <div class="card shadow-sm border-0">
        <div class="card-header bg-dark text-white d-flex justify-content-between align-items-center">
            <span class="fw-bold">Ingresos del <%= fechaFiltro %></span>
            <span class="badge bg-success"><%= lista != null ? lista.size() : 0 %> Registros</span>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-light">
                        <tr>
                            <th># ID</th>
                            <th>Documento</th>
                            <th>Socio</th>
                            <th>Fecha de Ingreso</th>
                            <th>Hora de Ingreso</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            if (lista != null && !lista.isEmpty()) {
                                for (Ingreso ing : lista) {
                        %>
                        <tr>
                            <td class="fw-bold text-muted">#<%= ing.getIdIngreso() %></td>
                            <td class="fw-bold"><%= ing.getDocumentoSocio() %></td>
                            <td><strong class="text-dark"><%= ing.getNombreSocio() %></strong></td>
                            <td><i class="fas fa-calendar-day text-primary me-1"></i> <%= ing.getFechaIngreso() %></td>
                            <td><span class="badge bg-secondary fs-6"><i class="fas fa-clock me-1"></i> <%= ing.getHoraIngreso() %></span></td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="5" class="text-center text-muted py-4">No se registraron ingresos en la fecha seleccionada.</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/views/common/footer.jsp" />

</body>
</html>
