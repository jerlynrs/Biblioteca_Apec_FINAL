<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Bibliotecario - Biblioteca APEC</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">Biblioteca APEC - Administracion</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <span class="navbar-text text-white me-3">
                            Bienvenido, ${sessionScope.usuario.nombre} (${sessionScope.usuario.rol})
                        </span>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/logout">Cerrar Sesion</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <h2>Panel de Administracion - Bibliotecario</h2>
        <p class="text-muted">Acceso completo a todos los modulos del sistema</p>

        <div class="row mt-4">
            <div class="col-md-3 mb-3">
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <h6 class="mb-0">Libros</h6>
                    </div>
                    <div class="card-body">
                        <a href="${pageContext.request.contextPath}/libros" class="btn btn-sm btn-primary w-100">Gestionar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-3 mb-3">
                <div class="card">
                    <div class="card-header bg-success text-white">
                        <h6 class="mb-0">Usuarios</h6>
                    </div>
                    <div class="card-body">
                        <a href="${pageContext.request.contextPath}/usuarios" class="btn btn-sm btn-success w-100">Gestionar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-3 mb-3">
                <div class="card">
                    <div class="card-header bg-info text-white">
                        <h6 class="mb-0">Prestamos</h6>
                    </div>
                    <div class="card-body">
                        <a href="${pageContext.request.contextPath}/prestamos" class="btn btn-sm btn-info w-100">Gestionar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-3 mb-3">
                <div class="card">
                    <div class="card-header bg-warning text-dark">
                        <h6 class="mb-0">Autores</h6>
                    </div>
                    <div class="card-body">
                        <a href="${pageContext.request.contextPath}/autores" class="btn btn-sm btn-warning w-100">Gestionar</a>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-md-3 mb-3">
                <div class="card">
                    <div class="card-header bg-secondary text-white">
                        <h6 class="mb-0">Editoras</h6>
                    </div>
                    <div class="card-body">
                        <a href="${pageContext.request.contextPath}/editoras" class="btn btn-sm btn-secondary w-100">Gestionar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-3 mb-3">
                <div class="card">
                    <div class="card-header bg-dark text-white">
                        <h6 class="mb-0">Idiomas</h6>
                    </div>
                    <div class="card-body">
                        <a href="${pageContext.request.contextPath}/idiomas" class="btn btn-sm btn-dark w-100">Gestionar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-3 mb-3">
                <div class="card">
                    <div class="card-header bg-danger text-white">
                        <h6 class="mb-0">Ciencias</h6>
                    </div>
                    <div class="card-body">
                        <a href="${pageContext.request.contextPath}/ciencias" class="btn btn-sm btn-danger w-100">Gestionar</a>
                    </div>
                </div>
            </div>

            <div class="col-md-3 mb-3">
                <div class="card">
                    <div class="card-header" style="background-color: #6c757d; color: white;">
                        <h6 class="mb-0">Reportes</h6>
                    </div>
                    <div class="card-body">
                        <a href="${pageContext.request.contextPath}/reportes" class="btn btn-sm w-100" style="background-color: #6c757d; color: white;">Ver</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
