<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="modelo.Socio" %>
<%
    Socio socio = (Socio) request.getAttribute("socio");
    if (socio == null) socio = new Socio();
    boolean esEdicion = socio.getIdSocio() > 0;
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title><%= esEdicion ? "Editar Socio" : "Registro de Nuevo Socio" %> - FitCIMM</title>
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
                        <i class="fas <%= esEdicion ? "fa-user-edit text-warning" : "fa-user-plus text-success" %> me-2"></i>
                        <%= esEdicion ? "Modificar Datos del Socio" : "Registro de Nuevo Socio (RF-01)" %>
                    </h4>
                </div>
                <div class="card-body p-4">
                    <form action="${pageContext.request.contextPath}/socios" method="post">
                        <input type="hidden" name="idSocio" value="<%= socio.getIdSocio() %>">

                        <div class="row g-3">
                            <!-- Documento (RN-01) -->
                            <div class="col-md-6">
                                <label for="documento" class="form-label fw-bold">Número de Documento <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-id-card"></i></span>
                                    <input type="text" class="form-control" id="documento" name="documento" required placeholder="Ej: 1049283746" value="<%= socio.getDocumento() != null ? socio.getDocumento() : "" %>">
                                </div>
                                <div class="form-text">Debe ser único en el sistema (RN-01).</div>
                            </div>

                            <!-- Fecha de Nacimiento (RN-09) -->
                            <div class="col-md-6">
                                <label for="fechaNacimiento" class="form-label fw-bold">Fecha de Nacimiento <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-calendar-alt"></i></span>
                                    <input type="date" class="form-control" id="fechaNacimiento" name="fechaNacimiento" required value="<%= socio.getFechaNacimiento() != null ? socio.getFechaNacimiento() : "" %>">
                                </div>
                                <div class="form-text">El socio debe ser mayor de 15 años (RN-09).</div>
                            </div>

                            <!-- Nombres -->
                            <div class="col-md-6">
                                <label for="nombres" class="form-label fw-bold">Nombres <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" id="nombres" name="nombres" required placeholder="Ingresar nombres" value="<%= socio.getNombres() != null ? socio.getNombres() : "" %>">
                            </div>

                            <!-- Apellidos -->
                            <div class="col-md-6">
                                <label for="apellidos" class="form-label fw-bold">Apellidos <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" id="apellidos" name="apellidos" required placeholder="Ingresar apellidos" value="<%= socio.getApellidos() != null ? socio.getApellidos() : "" %>">
                            </div>

                            <!-- Teléfono -->
                            <div class="col-md-6">
                                <label for="telefono" class="form-label fw-bold">Teléfono de Contacto</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-phone"></i></span>
                                    <input type="tel" class="form-control" id="telefono" name="telefono" placeholder="Ej: 3101234567" value="<%= socio.getTelefono() != null ? socio.getTelefono() : "" %>">
                                </div>
                            </div>

                            <!-- Correo Electrónico -->
                            <div class="col-md-6">
                                <label for="correo" class="form-label fw-bold">Correo Electrónico</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-envelope"></i></span>
                                    <input type="email" class="form-control" id="correo" name="correo" placeholder="correo@ejemplo.com" value="<%= socio.getCorreo() != null ? socio.getCorreo() : "" %>">
                                </div>
                            </div>
                        </div>

                        <hr class="my-4">

                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/socios?accion=listar" class="btn btn-outline-secondary fw-bold">
                                <i class="fas fa-arrow-left me-1"></i> Cancelar
                            </a>
                            <button type="submit" class="btn btn-primary fw-bold px-4">
                                <i class="fas fa-save me-1"></i> <%= esEdicion ? "Guardar Cambios" : "Registrar Socio" %>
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
