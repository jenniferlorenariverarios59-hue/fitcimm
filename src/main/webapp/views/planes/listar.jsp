<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="modelo.Plan" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Planes de Membresía - FitCIMM</title>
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
            <h2 class="fw-bold mb-0 text-dark"><i class="fas fa-tags text-warning me-2"></i> Administración de Planes (RF-07)</h2>
            <p class="text-muted small mb-0">Catálogo de planes ofertados, duración en días y tarifas vigentes.</p>
        </div>
        <div>
            <a href="${pageContext.request.contextPath}/planes?accion=nuevo" class="btn btn-warning text-dark fw-bold shadow-sm">
                <i class="fas fa-plus-circle me-1"></i> Crear Nuevo Plan
            </a>
        </div>
    </div>

    <!-- Tabla de Planes -->
    <div class="card shadow-sm border-0">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Nombre del Plan</th>
                            <th>Duración (Días)</th>
                            <th>Valor ($)</th>
                            <th>Estado</th>
                            <th class="text-center">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Plan> planes = (List<Plan>) request.getAttribute("planes");
                            if (planes != null && !planes.isEmpty()) {
                                for (Plan p : planes) {
                        %>
                        <tr>
                            <td class="fw-bold"><%= p.getIdPlan() %></td>
                            <td><strong class="fs-6 text-dark"><%= p.getNombre() %></strong></td>
                            <td><span class="badge bg-light text-dark border px-3 py-2"><%= p.getDuracionDias() %> días</span></td>
                            <td class="fw-bold text-success fs-6">$<%= String.format("%.2f", p.getValor()) %></td>
                            <td>
                                <% if (p.isActivo()) { %>
                                    <span class="badge bg-success">A la venta</span>
                                <% } else { %>
                                    <span class="badge bg-secondary">Inactivo</span>
                                <% } %>
                            </td>
                            <td class="text-center">
                                <div class="btn-group btn-group-sm">
                                    <a href="${pageContext.request.contextPath}/planes?accion=editar&id=<%= p.getIdPlan() %>" class="btn btn-outline-warning" title="Editar Plan">
                                        <i class="fas fa-edit"></i> Editar
                                    </a>
                                    <% if (p.isActivo()) { %>
                                        <a href="${pageContext.request.contextPath}/planes?accion=inactivar&id=<%= p.getIdPlan() %>" class="btn btn-outline-danger" title="Inactivar Plan (RN-08)" onclick="return confirm('¿Desea inactivar este plan?');">
                                            <i class="fas fa-ban"></i> Inactivar
                                        </a>
                                    <% } %>
                                </div>
                            </td>
                        </tr>
                        <%
                                }
                            } else {
                        %>
                        <tr>
                            <td colspan="6" class="text-center text-muted py-4">No se han creado planes aún.</td>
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
