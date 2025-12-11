<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reportes - Biblioteca APEC</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard-bibliotecario">Biblioteca APEC</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/dashboard-bibliotecario">Volver al Panel</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/logout">Cerrar Sesion</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <h2 class="text-center mb-5">Sistema de Reportes</h2>

        <div class="row">
            <div class="col-md-6 mb-4">
                <div class="card h-100 shadow">
                    <div class="card-body text-center">
                        <div class="display-1 mb-3">
                            <i class="bi bi-file-earmark-text text-primary"></i>
                        </div>
                        <h4 class="card-title">Reporte de Todos los Prestamos</h4>
                        <p class="card-text">Listado completo de todos los prestamos registrados en el sistema</p>
                        <a href="${pageContext.request.contextPath}/reportes?tipo=prestamos"
                           class="btn btn-primary" target="_blank">
                            Generar Reporte
                        </a>
                    </div>
                </div>
            </div>

            <div class="col-md-6 mb-4">
                <div class="card h-100 shadow">
                    <div class="card-body text-center">
                        <div class="display-1 mb-3">
                            <i class="bi bi-clock-history text-warning"></i>
                        </div>
                        <h4 class="card-title">Solicitudes Pendientes</h4>
                        <p class="card-text">Reporte de solicitudes de prestamo que esperan aprobacion</p>
                        <a href="${pageContext.request.contextPath}/reportes?tipo=pendientes"
                           class="btn btn-warning" target="_blank">
                            Generar Reporte
                        </a>
                    </div>
                </div>
            </div>

            <div class="col-md-6 mb-4">
                <div class="card h-100 shadow">
                    <div class="card-body text-center">
                        <div class="display-1 mb-3">
                            <i class="bi bi-book text-info"></i>
                        </div>
                        <h4 class="card-title">Prestamos Activos</h4>
                        <p class="card-text">Libros prestados actualmente que deben ser devueltos</p>
                        <a href="${pageContext.request.contextPath}/reportes?tipo=activos"
                           class="btn btn-info" target="_blank">
                            Generar Reporte
                        </a>
                    </div>
                </div>
            </div>

            <div class="col-md-6 mb-4">
                <div class="card h-100 shadow">
                    <div class="card-body text-center">
                        <div class="display-1 mb-3">
                            <i class="bi bi-check-circle text-success"></i>
                        </div>
                        <h4 class="card-title">Historial de Devoluciones</h4>
                        <p class="card-text">Reporte de todos los libros que han sido devueltos</p>
                        <a href="${pageContext.request.contextPath}/reportes?tipo=devueltos"
                           class="btn btn-success" target="_blank">
                            Generar Reporte
                        </a>
                    </div>
                </div>
            </div>

            <div class="col-md-12 mb-4">
                <div class="card h-100 shadow border-danger">
                    <div class="card-body text-center">
                        <div class="display-1 mb-3">
                            <i class="bi bi-exclamation-triangle text-danger"></i>
                        </div>
                        <h4 class="card-title">Reporte de Multas</h4>
                        <p class="card-text">Detalle de multas generadas por devoluciones tardias con montos totales</p>
                        <a href="${pageContext.request.contextPath}/reportes?tipo=multas"
                           class="btn btn-danger" target="_blank">
                            Generar Reporte
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <div class="alert alert-info mt-4">
            <h5>Instrucciones:</h5>
            <ul>
                <li>Haga clic en "Generar Reporte" para ver el reporte en una nueva ventana</li>
                <li>Una vez abierto el reporte, use el boton "Imprimir/Guardar PDF" para guardarlo</li>
                <li>En el dialogo de impresion, seleccione "Guardar como PDF" como destino</li>
                <li>Los reportes se generan con la informacion actualizada al momento</li>
            </ul>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
