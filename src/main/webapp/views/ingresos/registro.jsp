<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="servicio.IngresoService.ResultadoIngreso" %>
<%
    ResultadoIngreso resultado = (ResultadoIngreso) request.getAttribute("resultado");
    String msjExito = (String) request.getAttribute("mensajeExito");
    String msjError = (String) request.getAttribute("mensajeError");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Recepción - Control de Ingreso - FitCIMM</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <style>
        body { font-family: 'Poppins', sans-serif; background-color: #0f172a; color: white; min-height: 100vh; display: flex; flex-direction: column; }
        .terminal-card { background-color: #1e293b; border: 1px solid #334155; border-radius: 1rem; box-shadow: 0 10px 25px rgba(0,0,0,0.5); }
        .btn-checkin { background: linear-gradient(135deg, #10b981 0%, #49b695 100%); color: white; border: none; font-weight: 700; font-size: 1.2rem; }
        .btn-checkin:hover { background: linear-gradient(135deg, #059669 0%, #047857 100%); color: white; }
    </style>
</head>
<body>

<jsp:include page="/views/common/navbar.jsp" />

<div class="container my-auto py-4 flex-grow-1">
    <div class="row justify-content-center">
        <div class="col-md-7">

            <div class="text-center mb-4">
                <h1 class="fw-bold text-primary"><i class="fas fa-id-card me-2"></i> Recepción FitCIMM</h1>
                <p class="text-light opacity-75">Digite el documento del socio para registrar el acceso diario (RF-12)</p>
            </div>

            <!-- Card Terminal -->
            <div class="terminal-card p-4 p-md-5 mb-4">
                <form action="${pageContext.request.contextPath}/ingresos" method="post" autocomplete="off">
                    <div class="mb-4">
                        <label for="documento" class="form-label text-light fw-bold fs-5 mb-2">Número de Documento del Socio:</label>
                        <div class="input-group input-group-lg">
                            <span class="input-group-text bg-dark border-secondary">
                          <i class="fas fa-barcode fs-4 text-primary"></i>
                           </span>
                            <input type="text" class="form-control bg-dark text-white border-secondary fs-4 text-center fw-bold" id="documento" name="documento" placeholder="Ingrese documento aquí..." autofocus required>
                        </div>
                    </div>
                    <button type="submit" class="btn btn-checkin btn-lg w-100 py-3 rounded-3 shadow">
                        <i class="fas fa-user-check me-2"></i> VERIFICAR Y REGISTRAR INGRESO
                    </button>
                </form>
            </div>

            <!-- Banners de Resultado de Validación (RF-13 & RN-05 / RN-06) -->
            <% if (resultado != null) { %>
                <% if (resultado.isExito()) { %>
                    <div class="card border-0 bg-success text-white shadow-lg rounded-3 mb-4">
                        <div class="card-body p-4 text-center">
                            <i class="fas fa-check-circle fa-4x mb-3 text-white"></i>
                            <h2 class="fw-bold mb-2">¡ACCESO PERMITIDO!</h2>
                            <h4 class="fw-semibold mb-3"><%= resultado.getSocio() != null ? resultado.getSocio().getNombreCompleto() : "" %></h4>
                            <div class="bg-dark bg-opacity-25 rounded-3 p-3 d-inline-block">
                                <span class="fs-5"><i class="fas fa-clock text-warning me-2"></i>Días restantes de membresía: <strong><%= resultado.getDiasRestantes() %> día(s)</strong></span>
                            </div>
                        </div>
                    </div>
                <% } else { %>
                    <div class="card border-0 bg-danger text-white shadow-lg rounded-3 mb-4">
                        <div class="card-body p-4 text-center">
                            <i class="fas fa-times-circle fa-4x mb-3 text-white"></i>
                            <h2 class="fw-bold mb-2">ACCESO RECHAZADO</h2>
                            <p class="fs-5 mb-0"><%= resultado.getMensaje() %></p>
                        </div>
                    </div>
                <% } %>
            <% } else if (msjError != null) { %>
                <div class="card border-0 bg-danger text-white shadow-lg rounded-3 mb-4">
                    <div class="card-body p-4 text-center">
                        <i class="fas fa-exclamation-triangle fa-4x mb-3 text-white"></i>
                        <h3 class="fw-bold mb-2">NO SE PUDO REGISTRAR EL INGRESO</h3>
                        <p class="fs-5 mb-0"><%= msjError %></p>
                    </div>
                </div>
            <% } %>

            <div class="text-center mt-3">
                <a href="${pageContext.request.contextPath}/ingresos?accion=listar" class="btn btn-outline-light btn-sm fw-bold">
                    <i class="fas fa-list me-1"></i> Ver Historial de Ingresos Registrados Hoy (RF-14)
                </a>
            </div>

        </div>
    </div>
</div>

<jsp:include page="/views/common/footer.jsp" />

</body>
</html>
