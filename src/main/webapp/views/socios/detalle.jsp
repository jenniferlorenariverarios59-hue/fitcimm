<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="modelo.Socio" %>
<%@ page import="modelo.Membresia" %>
<%@ page import="java.util.List" %>
<%
    Socio socio = (Socio) request.getAttribute("socio");
    List<Membresia> historial = (List<Membresia>) request.getAttribute("historialMembresias");
    Membresia ultima = (Membresia) request.getAttribute("ultimaMembresia");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Detalle del Socio - FitCIMM</title>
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

    <% if (socio != null) { %>
    <div class="row g-4">
        <!-- Tarjeta Perfil del Socio (RF-03) -->
        <div class="col-md-4">
            <div class="card shadow-sm border-0 rounded-3">
                <div class="card-body text-center p-4">
                    <div class="mb-3">
                        <i class="fas fa-user-circle fa-5x text-secondary"></i>
                    </div>
                    <h4 class="fw-bold mb-1"><%= socio.getNombreCompleto() %></h4>
                    <p class="text-muted mb-3"><i class="fas fa-id-card me-1"></i> Doc: <%= socio.getDocumento() %></p>

                    <div class="mb-3">
                        <% if (socio.isActivo()) { %>
                            <span class="badge bg-success px-3 py-2">Socio Activo</span>
                        <% } else { %>
                            <span class="badge bg-danger px-3 py-2">Socio Inactivo</span>
                        <% } %>
                    </div>

                    <hr>

                    <div class="text-start">
                        <p class="mb-2"><strong><i class="fas fa-birthday-cake text-warning me-2"></i>Edad:</strong> <%= socio.getEdad() %> años (<%= socio.getFechaNacimiento() %>)</p>
                        <p class="mb-2"><strong><i class="fas fa-phone text-primary me-2"></i>Teléfono:</strong> <%= socio.getTelefono() != null ? socio.getTelefono() : "No registrado" %></p>
                        <p class="mb-2"><strong><i class="fas fa-envelope text-info me-2"></i>Correo:</strong> <%= socio.getCorreo() != null ? socio.getCorreo() : "No registrado" %></p>
                    </div>

                    <div class="d-grid gap-2 mt-4">
                        <a href="${pageContext.request.contextPath}/membresias?accion=vender&idSocio=<%= socio.getIdSocio() %>" class="btn btn-success fw-bold">
                            <i class="fas fa-cart-plus me-1"></i> Vender / Renovar Membresía (RF-10)
                        </a>
                        <a href="${pageContext.request.contextPath}/socios?accion=editar&id=<%= socio.getIdSocio() %>" class="btn btn-outline-warning fw-bold">
                            <i class="fas fa-edit me-1"></i> Editar Socio (RF-04)
                        </a>
                        <a href="${pageContext.request.contextPath}/socios?accion=listar" class="btn btn-outline-secondary">
                            <i class="fas fa-arrow-left me-1"></i> Volver a la Lista
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Historial de Membresías (RF-03 & RN-10) -->
        <div class="col-md-8">
            <!-- Resumen Membresía Actual -->
            <div class="card shadow-sm border-0 rounded-3 mb-4">
                <div class="card-header bg-dark text-white fw-bold">
                    <i class="fas fa-certificate text-warning me-2"></i> Estado Actual de Membresía
                </div>
                <div class="card-body">
                    <% if (ultima != null) {
                        String estado = ultima.getEstadoCalculado();
                        String badgeCls = "bg-secondary";
                        if ("VIGENTE".equals(estado)) badgeCls = "bg-success";
                        else if ("POR VENCER".equals(estado)) badgeCls = "bg-warning text-dark";
                        else if ("VENCIDA".equals(estado)) badgeCls = "bg-danger";
                    %>
                    <div class="row align-items-center">
                        <div class="col-md-6">
                            <h5 class="fw-bold mb-1"><%= ultima.getNombrePlan() %></h5>
                            <p class="text-muted mb-0">Período: <%= ultima.getFechaInicio() %> al <%= ultima.getFechaFin() %></p>
                            <p class="text-muted mb-0">Valor pagado: $<%= String.format("%.2f", ultima.getValorPagado()) %></p>
                        </div>
                        <div class="col-md-6 text-md-end mt-3 mt-md-0">
                            <span class="badge <%= badgeCls %> fs-6 px-3 py-2"><%= estado %></span>
                            <div class="mt-2 text-muted fw-bold">
                                <%= ultima.getDiasRestantes() %> días restantes
                            </div>
                        </div>
                    </div>
                    <% } else { %>
                    <p class="text-muted mb-0">El socio no tiene membresías registradas.</p>
                    <% } %>
                </div>
            </div>

            <!-- Tabla de Historial (RN-10) -->
            <div class="card shadow-sm border-0 rounded-3">
                <div class="card-header bg-secondary text-white fw-bold d-flex justify-content-between align-items-center">
                    <span><i class="fas fa-history me-2"></i> Historial de Membresías (RN-10)</span>
                    <span class="badge bg-light text-dark"><%= historial != null ? historial.size() : 0 %> Registros</span>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-striped align-middle mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th>Plan</th>
                                    <th>Fecha Inicio</th>
                                    <th>Fecha Fin</th>
                                    <th>Valor Pagado</th>
                                    <th>Estado</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    if (historial != null && !historial.isEmpty()) {
                                        for (Membresia m : historial) {
                                            String st = m.getEstadoCalculado();
                                            String bg = "bg-secondary";
                                            if ("VIGENTE".equals(st)) bg = "bg-success";
                                            else if ("POR VENCER".equals(st)) bg = "bg-warning text-dark";
                                            else if ("VENCIDA".equals(st)) bg = "bg-danger";
                                %>
                                <tr>
                                    <td class="fw-bold"><%= m.getNombrePlan() %></td>
                                    <td><%= m.getFechaInicio() %></td>
                                    <td><%= m.getFechaFin() %></td>
                                    <td>$<%= String.format("%.2f", m.getValorPagado()) %></td>
                                    <td><span class="badge <%= bg %>"><%= st %></span></td>
                                </tr>
                                <%
                                        }
                                    } else {
                                %>
                                <tr>
                                    <td colspan="5" class="text-center text-muted py-3">No hay historial registrado.</td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <% } %>
</div>

<jsp:include page="/views/common/footer.jsp" />

</body>
</html>
