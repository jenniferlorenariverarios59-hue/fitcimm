<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="modelo.Socio" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Socios - FitCIMM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f8f9fa; min-height: 100vh; display: flex; flex-direction: column; }
        .badge-vigente { background-color: #198754; color: white; }
        .badge-por-vencer { background-color: #ffc107; color: #212529; }
        .badge-vencida { background-color: #dc3545; color: white; }
        .badge-sin-membresia { background-color: #6c757d; color: white; }
    </style>
</head>
<body>

<jsp:include page="/views/common/navbar.jsp" />

<div class="container my-4 flex-grow-1">
    <jsp:include page="/views/common/alerts.jsp" />

    <div class="d-flex justify-content-between align-items-center mb-3">
        <div>
            <h2 class="fw-bold mb-0 text-dark"><i class="fas fa-users text-primary me-2"></i> Gestión de Socios</h2>
            <p class="text-muted small mb-0">Listado general con estado de membresía calculado en tiempo real (RF-02)</p>
        </div>
        <div>
            <a href="${pageContext.request.contextPath}/socios?accion=nuevo" class="btn btn-primary fw-bold shadow-sm">
                <i class="fas fa-user-plus me-1"></i> Registrar Nuevo Socio
            </a>
        </div>
    </div>

    <!-- Barra de Búsqueda (RF-06) -->
    <div class="card shadow-sm border-0 mb-4">
        <div class="card-body p-3">
            <form action="${pageContext.request.contextPath}/socios" method="get" class="row g-2 align-items-center">
                <input type="hidden" name="accion" value="buscar">
                <div class="col-md-9">
                    <div class="input-group">
                        <span class="input-group-text bg-white"><i class="fas fa-search text-muted"></i></span>
                        <input type="text" name="criterio" class="form-control" placeholder="Buscar socio por número de documento, nombres o apellidos..." value="<%= request.getAttribute("criterio") != null ? request.getAttribute("criterio") : "" %>">
                    </div>
                </div>
                <div class="col-md-3 d-flex gap-2">
                    <button type="submit" class="btn btn-secondary w-100 fw-bold"><i class="fas fa-filter me-1"></i> Buscar</button>
                    <a href="${pageContext.request.contextPath}/socios?accion=listar" class="btn btn-outline-secondary"><i class="fas fa-undo"></i></a>
                </div>
            </form>
        </div>
    </div>

    <!-- Tabla de Socios (RF-02) -->
    <div class="card shadow-sm border-0">
        <div class="card-body p-0">
            <div class="table-responsive">
                <table class="table table-hover align-middle mb-0">
                    <thead class="table-dark">
                        <tr>
                            <th>Documento</th>
                            <th>Socio</th>
                            <th>Teléfono / Correo</th>
                            <th>Edad</th>
                            <th>Estado Membresía</th>
                            <th>Vencimiento</th>
                            <th>Estado Socio</th>
                            <th class="text-center">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            List<Socio> socios = (List<Socio>) request.getAttribute("socios");
                            if (socios != null && !socios.isEmpty()) {
                                for (Socio s : socios) {
                                    String estadoMem = s.getEstadoMembresia();
                                    if (estadoMem == null) estadoMem = "SIN MEMBRESÍA";
                                    String badgeClass = "badge-sin-membresia";
                                    if ("VIGENTE".equals(estadoMem)) badgeClass = "badge-vigente";
                                    else if ("POR VENCER".equals(estadoMem)) badgeClass = "badge-por-vencer";
                                    else if ("VENCIDA".equals(estadoMem)) badgeClass = "badge-vencida";
                        %>
                        <tr>
                            <td class="fw-bold"><%= s.getDocumento() %></td>
                            <td>
                                <div><strong class="text-dark"><%= s.getNombreCompleto() %></strong></div>
                            </td>
                            <td class="small">
                                <div><i class="fas fa-phone text-muted me-1"></i> <%= s.getTelefono() != null ? s.getTelefono() : "N/A" %></div>
                                <div><i class="fas fa-envelope text-muted me-1"></i> <%= s.getCorreo() != null ? s.getCorreo() : "N/A" %></div>
                            </td>
                            <td><%= s.getEdad() %> años</td>
                            <td>
                                <span class="badge <%= badgeClass %> px-2 py-1"><%= estadoMem %></span>
                                <% if ("VIGENTE".equals(estadoMem) || "POR VENCER".equals(estadoMem)) { %>
                                    <div class="small text-muted mt-1"><%= s.getDiasRestantesMembresia() %> días rest.</div>
                                <% } %>
                            </td>
                            <td class="small">
                                <%= s.getFechaFinMembresia() != null ? s.getFechaFinMembresia() : "N/A" %>
                            </td>
                            <td>
                                <% if (s.isActivo()) { %>
                                    <span class="badge bg-success-subtle text-success border border-success">Activo</span>
                                <% } else { %>
                                    <span class="badge bg-danger-subtle text-danger border border-danger">Inactivo</span>
                                <% } %>
                            </td>
                            <td class="text-center">
                                <div class="btn-group btn-group-sm" role="group">
                                    <a href="${pageContext.request.contextPath}/socios?accion=detalle&id=<%= s.getIdSocio() %>" class="btn btn-outline-info" title="Ver Historial y Detalle">
                                        <i class="fas fa-eye"></i>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/socios?accion=editar&id=<%= s.getIdSocio() %>" class="btn btn-outline-warning" title="Editar Socio">
                                        <i class="fas fa-edit"></i>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/membresias?accion=vender&idSocio=<%= s.getIdSocio() %>" class="btn btn-outline-success" title="Vender/Renovar Membresía">
                                        <i class="fas fa-cart-plus"></i>
                                    </a>
                                    <% if (s.isActivo()) { %>
                                        <a href="${pageContext.request.contextPath}/socios?accion=inactivar&id=<%= s.getIdSocio() %>" class="btn btn-outline-danger" title="Inactivar (Borrado Lógico)" onclick="return confirm('¿Está seguro de inactivar a este socio?');">
                                            <i class="fas fa-user-slash"></i>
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
                            <td colspan="8" class="text-center text-muted py-4">No se encontraron socios registrados.</td>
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
