<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="modelo.Plan" %>
<%
    Plan plan = (Plan) request.getAttribute("plan");
    if (plan == null) plan = new Plan();
    boolean esEdicion = plan.getIdPlan() > 0;
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title><%= esEdicion ? "Editar Plan" : "Crear Nuevo Plan" %> - FitCIMM</title>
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
        <div class="col-md-6">

            <jsp:include page="/views/common/alerts.jsp" />

            <div class="card shadow border-0 rounded-3">
                <div class="card-header bg-dark text-white py-3">
                    <h4 class="card-title mb-0 fw-bold">
                        <i class="fas <%= esEdicion ? "fa-edit text-warning" : "fa-plus-circle text-warning" %> me-2"></i>
                        <%= esEdicion ? "Modificar Plan" : "Crear Nuevo Plan de Membresía" %>
                    </h4>
                </div>
                <div class="card-body p-4">
                    <form action="${pageContext.request.contextPath}/planes" method="post">
                        <input type="hidden" name="idPlan" value="<%= plan.getIdPlan() %>">

                        <!-- Nombre del Plan -->
                        <div class="mb-3">
                            <label for="nombre" class="form-label fw-bold">Nombre del Plan <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" id="nombre" name="nombre" required placeholder="Ej: Mensual, Trimestral, Anual, Día" value="<%= plan.getNombre() != null ? plan.getNombre() : "" %>">
                        </div>

                        <!-- Duración en Días (RN-07) -->
                        <div class="mb-3">
                            <label for="duracionDias" class="form-label fw-bold">Duración en Días (1 a 365) <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fas fa-clock"></i></span>
                                <input type="number" class="form-control" id="duracionDias" name="duracionDias" required min="1" max="365" placeholder="Ej: 30" value="<%= plan.getDuracionDias() > 0 ? plan.getDuracionDias() : "" %>">
                                <span class="input-group-text">Días</span>
                            </div>
                            <div class="form-text">Debe estar comprendido entre 1 y 365 días (RN-07).</div>
                        </div>

                        <!-- Valor del Plan (RN-07) -->
                        <div class="mb-3">
                            <label for="valor" class="form-label fw-bold">Valor del Plan ($) <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="fas fa-dollar-sign"></i></span>
                                <input type="number" step="0.01" class="form-control" id="valor" name="valor" required min="1" placeholder="Ej: 75000.00" value="<%= plan.getValor() > 0 ? plan.getValor() : "" %>">
                            </div>
                            <div class="form-text">Debe ser mayor que cero (RN-07).</div>
                        </div>

                        <!-- Estado A la venta -->
                        <div class="form-check mb-4">
                            <input class="form-check-input" type="checkbox" id="activo" name="activo" value="true" <%= plan.isActivo() ? "checked" : "" %>>
                            <label class="form-check-label fw-bold" for="activo">
                                Activo / Disponible para la venta
                            </label>
                        </div>

                        <hr>

                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/planes?accion=listar" class="btn btn-outline-secondary fw-bold">
                                <i class="fas fa-arrow-left me-1"></i> Cancelar
                            </a>
                            <button type="submit" class="btn btn-warning text-dark fw-bold px-4">
                                <i class="fas fa-save me-1"></i> <%= esEdicion ? "Guardar Cambios" : "Crear Plan" %>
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
