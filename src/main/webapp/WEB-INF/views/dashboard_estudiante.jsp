<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Estudiante - Biblioteca APEC</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">Biblioteca APEC</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <span class="navbar-text text-white me-3">
                            Bienvenido, ${sessionScope.usuario.nombre}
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
        <h2>Dashboard - Estudiante</h2>
        <p class="text-muted">Rol: ${sessionScope.usuario.rol} | Carnet: ${sessionScope.usuario.carnet}</p>

        <div class="row mt-4">
            <div class="col-md-6 mb-3">
                <div class="card">
                    <div class="card-header bg-info text-white">
                        <h5 class="mb-0">Consultar Libros Disponibles</h5>
                    </div>
                    <div class="card-body">
                        <p>Busca y consulta los libros disponibles en la biblioteca para solicitar prestamos</p>
                        <a href="${pageContext.request.contextPath}/libros" class="btn btn-info">Ver Catalogo</a>
                    </div>
                </div>
            </div>

            <div class="col-md-6 mb-3">
                <div class="card">
                    <div class="card-header bg-success text-white">
                        <h5 class="mb-0">Mis Prestamos</h5>
                    </div>
                    <div class="card-body">
                        <p>Solicita prestamos de libros y consulta tu historial de transacciones</p>
                        <a href="${pageContext.request.contextPath}/prestamos" class="btn btn-success">Ver Mis Prestamos</a>
                    </div>
                </div>
            </div>
        </div>

        <div class="alert alert-warning mt-4">
            <h5>Informacion de Acceso:</h5>
            <ul>
                <li>Solo puedes ver los libros disponibles en el catalogo</li>
                <li>No puedes agregar, editar o eliminar libros</li>
                <li>Para solicitar un libro, ve a "Mis Prestamos" y haz clic en "Solicitar Prestamo"</li>
                <li>El bibliotecario debe aprobar tu solicitud</li>
                <li>Tienes 14 dias para devolver el libro</li>
            </ul>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
