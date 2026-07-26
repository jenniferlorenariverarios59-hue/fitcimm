<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="modelo.Socio" %>
<%@ page import="modelo.Plan" %>
<%
    List<Socio> socios = (List<Socio>) request.getAttribute("socios");
    List<Plan> planes = (List<Plan>) request.getAttribute("planes");
    Socio socioSel = (Socio) request.getAttribute("socioSeleccionado");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Venta / Renovación de Membresía - FitCIMM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #f8f9fa; min-height: 100vh; display: flex; flex-direction: column; }
    </style>
</head>
<body>

<jsp:include page="/views/common/navbar.jsp" />

<div class="container my-4 flex-grow-1">
    <div class="row justify-content-center">
        <div class="col-md-8">

            <jsp:include page="/views/common/alerts.jsp" />

            <div class="card shadow border-0 rounded-3">
                <div class="card-header bg-dark text-white py-3">
                    <h4 class="card-title mb-0 fw-bold">
                        <i class="fas fa-cart-plus text-success me-2"></i> Venta / Renovación de Membresía (RF-08 & RF-10)
                    </h4>
                </div>
                <div class="card-body p-4">

                    <div class="alert alert-info border-0 shadow-sm mb-4">
                        <i class="fas fa-info-circle me-2"></i>
                        <strong>Reglas del sistema:</strong>
                        <ul class="mb-0 mt-1 small">
                            <li><strong>RN-02:</strong> La fecha de fin se calcula automáticamente según la duración del plan.</li>
                            <li><strong>RN-03:</strong> Si el socio ya posee una membresía vigente, la nueva membresía comenzará automáticamente el día siguiente a la fecha de vencimiento actual.</li>
                        </ul>
                    </div>

                    <form action="${pageContext.request.contextPath}/membresias" method="post">

                        <!-- Seleccionar Socio -->
                        <div class="mb-3">
                            <label for="idSocio" class="form-label fw-bold">Seleccionar Socio <span class="text-danger">*</span></label>
                            <select class="form-select form-select-lg" id="idSocio" name="idSocio" required>
                                <option value="">-- Seleccionar Socio --</option>
                                <%
                                    if (socios != null) {
                                        for (Socio s : socios) {
                                            boolean sel = socioSel != null && socioSel.getIdSocio() == s.getIdSocio();
                                %>
                                <option value="<%= s.getIdSocio() %>" <%= sel ? "selected" : "" %>>
                                    <%= s.getDocumento() %> - <%= s.getNombreCompleto() %> (<%= s.isActivo() ? "Activo" : "Inactivo" %>)
                                </option>
                                <%
                                        }
                                    }
                                %>
                            </select>
                        </div>

                        <!-- Seleccionar Plan -->
                        <div class="mb-3">
                            <label for="idPlan" class="form-label fw-bold">Seleccionar Plan a Adquirir <span class="text-danger">*</span></label>
                            <select class="form-select form-select-lg" id="idPlan" name="idPlan" required>
                                <option value="">-- Seleccionar Plan --</option>
                                <%
                                    if (planes != null) {
                                        for (Plan p : planes) {
                                %>
                                <option value="<%= p.getIdPlan() %>">
                                    <%= p.getNombre() %> — <%= p.getDuracionDias() %> días — $<%= String.format("%.2f", p.getValor()) %>
                                </option>
                                <%
                                        }
                                    }
                                %>
                            </select>
                        </div>

                        <!-- Fecha de Inicio Deseada (Opcional) -->
                        <div class="mb-4">
                            <label for="fechaInicio" class="form-label fw-bold">Fecha de Inicio Deseada (Opcional)</label>
                            <input type="date" class="form-control" id="fechaInicio" name="fechaInicio" value="<%= java.time.LocalDate.now() %>">
                            <div class="form-text">Si el socio ya tiene membresía vigente, el sistema ajustará automáticamente el inicio para no solapar vigencias (RN-03).</div>
                        </div>

                        <hr class="my-4">

                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/socios?accion=listar" class="btn btn-outline-secondary fw-bold">
                                <i class="fas fa-arrow-left me-1"></i> Volver a Socios
                            </a>
                            <button type="submit" class="btn btn-success fw-bold px-4 py-2">
                                <i class="fas fa-check-circle me-1"></i> Confirmar Venta / Renovación
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/views/common/footer.jsp" />

</body>
</html>
