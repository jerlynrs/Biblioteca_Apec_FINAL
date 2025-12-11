<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Maestro - Biblioteca APEC</title>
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
        <h2>Dashboard - Maestro</h2>
        <p class="text-muted">Rol: ${sessionScope.usuario.rol}</p>

        <div class="row mt-4">
            <div class="col-md-4 mb-3">
                <div class="card">
                    <div class="card-header bg-info text-white">
                        <h5 class="mb-0">Consultar Libros</h5>
                    </div>
                    <div class="card-body">
                        <p>Busca y consulta los libros disponibles en la biblioteca</p>
                        <a href="${pageContext.request.contextPath}/libros" class="btn btn-info">Ver Catalogo</a>
                    </div>
                </div>
            </div>

            <div class="col-md-4 mb-3">
                <div class="card">
                    <div class="card-header bg-success text-white">
                        <h5 class="mb-0">Mis Prestamos</h5>
                    </div>
                    <div class="card-body">
                        <p>Solicita prestamos de libros y consulta tu historial</p>
                        <a href="${pageContext.request.contextPath}/prestamos" class="btn btn-success">Ver Mis Prestamos</a>
                    </div>
                </div>
            </div>

            <div class="col-md-4 mb-3">
                <div class="card">
                    <div class="card-header bg-warning text-dark">
                        <h5 class="mb-0">Recomendar Libro</h5>
                    </div>
                    <div class="card-body">
                        <p>Sugiere nuevos libros para la biblioteca</p>
                        <button type="button" class="btn btn-warning" data-bs-toggle="modal" data-bs-target="#modalRecomendacion">
                            Enviar Recomendacion
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <div class="alert alert-info mt-4">
            <h5>Como Maestro puedes:</h5>
            <ul>
                <li>Ver todos los libros disponibles en el catalogo</li>
                <li>Solicitar prestamos de libros (14 dias de plazo)</li>
                <li>Recomendar nuevos libros para agregar a la coleccion</li>
                <li>El bibliotecario revisa y aprueba las recomendaciones</li>
            </ul>
        </div>
    </div>

    <div class="modal fade" id="modalRecomendacion" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Recomendar Nuevo Libro</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="tituloRecomendacion" class="form-label">Titulo del Libro</label>
                            <input type="text" class="form-control" id="tituloRecomendacion" required>
                        </div>
                        <div class="mb-3">
                            <label for="autorRecomendacion" class="form-label">Autor</label>
                            <input type="text" class="form-control" id="autorRecomendacion" required>
                        </div>
                        <div class="mb-3">
                            <label for="razonRecomendacion" class="form-label">Razon de la Recomendacion</label>
                            <textarea class="form-control" id="razonRecomendacion" rows="3" required></textarea>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-warning">Enviar Recomendacion</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
