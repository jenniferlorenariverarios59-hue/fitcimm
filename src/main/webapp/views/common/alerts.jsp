<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<% if (request.getAttribute("error") != null) { %>
    <div class="alert alert-danger alert-dismissible fade show shadow-sm my-3" role="alert">
        <i class="fas fa-exclamation-triangle me-2"></i>
        <strong>Error:</strong> <%= request.getAttribute("error") %>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } %>

<% if (request.getAttribute("mensaje") != null) { %>
    <div class="alert alert-success alert-dismissible fade show shadow-sm my-3" role="alert">
        <i class="fas fa-check-circle me-2"></i>
        <%= request.getAttribute("mensaje") %>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } %>

<% if (request.getAttribute("mensajeInfo") != null) { %>
    <div class="alert alert-info alert-dismissible fade show shadow-sm my-3" role="alert">
        <i class="fas fa-info-circle me-2"></i>
        <%= request.getAttribute("mensajeInfo") %>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } %>
