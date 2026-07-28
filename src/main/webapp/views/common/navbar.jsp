<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark sticky-top shadow-sm border-bottom border-primary">
    <div class="container-fluid px-4">
        <a class="navbar-brand font-weight-bold d-flex items-center gap-2" href="${pageContext.request.contextPath}/index.jsp">
            <i class="fas fa-dumbbell text-primary me-2"></i>
            <span class="fw-bold tracking-wide">FitCIMM</span>
            <span class="badge bg-primary text-white fs-7 ms-1">Gimnasio</span>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarMain">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarMain">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link text-uppercase font-weight-bold" href="${pageContext.request.contextPath}/ingresos?accion=registro">
                        <i class="fas fa-id-card text-success me-1"></i> Control de Ingreso
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/socios?accion=listar">
                        <i class="fas fa-users me-1"></i> Socios
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/planes?accion=listar">
                        <i class="fas fa-tags me-1"></i> Planes
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/membresias?accion=proximas">
                        <i class="fas fa-clock text-warning me-1"></i> Vencimientos
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/reportes?tipo=dashboard">
                        <i class="fas fa-chart-line text-info me-1"></i> Reportes
                    </a>
                </li>
            </ul>
            <div class="d-flex align-items-center gap-2">
                <a href="${pageContext.request.contextPath}/membresias?accion=vender" class="btn btn-primary text-white btn-sm fw-bold shadow-sm">
                    <i class="fas fa-cart-plus me-1"></i> Vender Membresía
                </a>
            </div>
        </div>
    </div>
</nav>