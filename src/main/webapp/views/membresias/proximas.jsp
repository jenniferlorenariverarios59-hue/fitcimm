<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="modelo.Membresia" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Membresías Próximas a Vencer - FitCIMM</title>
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
            <h2 class="fw-bold mb-0 text-dark"><i class="fas fa-exclamation-circle text-warning me-2"></i> Socios con Membresía Próxima a Vencer (RF-11)</h2>
            <p class="text-muted small mb-0">Listado de socios cuya membresía vence dentro de los próximos 5 días para gestión de renovación.</p>
        </div>
        <div>
            <a href="${pageContext.request.contextPath}/membresias?accion=vender" class="btn btn-warning text-dark fw-bold shadow-sm">
                <i class="fas fa-cart-plus me-1"></i> Nueva Renovación
            </a>
        </div>
    </div>

    <!-- Tabla de Próximas a Vencer -->
    <div class="card shadow-sm border-0">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th>Documento</th>
                            <th>Socio</th>
                            <th>Plan Actual</th>
                            <th>Fecha Fin</th>
                            <th>Días Restantes</th>
                            <th>Estado Calculado</th>
                            <th class="text-center">Acción</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Membresia> lista = (List<Membresia>) request.getAttribute("proximasMembresias");
                            if (lista != null && !lista.isEmpty()) {
                                for (Membresia m : lista) {
                        %>
                        <tr>
                            <td class="fw-bold"><%= m.getDocumentoSocio() %></td>
                            <td><strong class="text-dark"><%= m.getNombreSocio() %></strong></td>
                            <td><%= m.getNombrePlan() %></td>
                            <td><i class="fas fa-calendar-alt text-warning me-1"></i> <%= m.getFechaFin() %></td>
                            <td>
                                <span class="badge bg-warning text-dark fs-6 px-3 py-2">
                                    <%= m.getDiasRestantes() %> día(s)
                                </span>
                            </td>
                            <td>
                                <span class="badge bg-warning text-dark px-2 py-1">POR VENCER</span>
                            </td>
                            <td class="text-center">
                                <a href="${pageContext.request.contextPath}/membresias?accion=renovar&idSocio=<%= m.getIdSocio() %>" class="btn btn-success btn-sm fw-bold">
                                    <i class="fas fa-sync-alt me-1"></i> Renovar Plan
                                </a>
                            </td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="7" class="text-center text-muted py-4">No hay membresías que venzan en los próximos 5 días.</td>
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
