<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mis Prestamos - Biblioteca APEC</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">Biblioteca APEC</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/dashboard-${sessionScope.usuario.rol == 'Estudiante' ? 'estudiante' : 'maestro'}">
                            Volver al Panel
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/logout">Cerrar Sesion</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2>Mis Prestamos de Libros</h2>
            <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#modalSolicitud">
                Solicitar Prestamo
            </button>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                ${error}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:if test="${not empty exito}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                ${exito}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <div class="card">
            <div class="card-body">
                <table class="table table-striped table-hover">
                    <thead>
                        <tr>
                            <th>Libro</th>
                            <th>Fecha Solicitud</th>
                            <th>Fecha Devolucion</th>
                            <th>Estado</th>
                            <th>Comentario</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="prestamo" items="${prestamos}">
                            <tr>
                                <td>
                                    <c:forEach var="libro" items="${libros}">
                                        <c:if test="${libro.id == prestamo.libroId}">
                                            <strong>${libro.descripcion}</strong><br>
                                            <small class="text-muted">ISBN: ${libro.isbn}</small>
                                        </c:if>
                                    </c:forEach>
                                </td>
                                <td>${prestamo.fechaPrestamo}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${prestamo.estadoPrestamo == 'Aprobado'}">
                                            ${prestamo.fechaDevolucion}
                                            <br>
                                            <jsp:useBean id="now" class="java.util.Date"/>
                                            <c:set var="hoy" value="${now.time}"/>
                                            <c:set var="limite" value="${prestamo.fechaDevolucion.time}"/>
                                            <c:set var="diferencia" value="${(limite - hoy) / (1000 * 60 * 60 * 24)}"/>
                                            <c:choose>
                                                <c:when test="${diferencia < 0}">
                                                    <small class="text-danger">VENCIDO</small>
                                                </c:when>
                                                <c:when test="${diferencia <= 2}">
                                                    <small class="text-warning">Quedan ${diferencia} dias</small>
                                                </c:when>
                                                <c:otherwise>
                                                    <small class="text-success">Quedan ${diferencia} dias</small>
                                                </c:otherwise>
                                            </c:choose>
                                        </c:when>
                                        <c:when test="${prestamo.estadoPrestamo == 'Devuelto'}">
                                            ${prestamo.fechaDevolucionReal}
                                        </c:when>
                                        <c:otherwise>
                                            -
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${prestamo.estadoPrestamo == 'Pendiente'}">
                                            <span class="badge bg-warning text-dark">Pendiente de Aprobacion</span>
                                        </c:when>
                                        <c:when test="${prestamo.estadoPrestamo == 'Aprobado'}">
                                            <span class="badge bg-info">Libro Prestado</span>
                                        </c:when>
                                        <c:when test="${prestamo.estadoPrestamo == 'Devuelto'}">
                                            <span class="badge bg-success">Devuelto</span>
                                            <c:if test="${prestamo.diasExcedidos > 0}">
                                                <br><small class="text-danger">Multa: RD$ ${prestamo.diasExcedidos * prestamo.montoDia}</small>
                                            </c:if>
                                        </c:when>
                                        <c:when test="${prestamo.estadoPrestamo == 'Rechazado'}">
                                            <span class="badge bg-danger">Rechazado</span>
                                        </c:when>
                                    </c:choose>
                                </td>
                                <td>${prestamo.comentario}</td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty prestamos}">
                            <tr>
                                <td colspan="5" class="text-center">No tienes prestamos registrados</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="alert alert-info mt-4">
            <h5>Informacion Importante:</h5>
            <ul>
                <li>Puedes solicitar libros de la biblioteca en cualquier momento</li>
                <li>El bibliotecario debe aprobar tu solicitud antes de retirar el libro</li>
                <li>El periodo de prestamo es de 14 dias</li>
                <li>Si devuelves el libro tarde, se aplicara una multa de RD$ 50.00 por dia</li>
                <li>Debes devolver el libro personalmente al bibliotecario</li>
            </ul>
        </div>
    </div>

    <div class="modal fade" id="modalSolicitud" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Solicitar Prestamo de Libro</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form action="${pageContext.request.contextPath}/prestamos" method="post">
                    <div class="modal-body">
                        <input type="hidden" name="action" value="solicitar">

                        <div class="mb-3">
                            <label for="libroId" class="form-label">Libro que deseas solicitar</label>
                            <select class="form-select" id="libroId" name="libroId" required>
                                <option value="">Seleccione un libro</option>
                                <c:forEach var="libro" items="${libros}">
                                    <c:if test="${libro.estado}">
                                        <option value="${libro.id}">
                                            ${libro.descripcion} - ${libro.isbn}
                                        </option>
                                    </c:if>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label for="comentario" class="form-label">Comentario (opcional)</label>
                            <textarea class="form-control" id="comentario" name="comentario" rows="3"
                                      placeholder="Indica el motivo del prestamo o algun comentario adicional"></textarea>
                        </div>

                        <div class="alert alert-warning">
                            <small>
                                <strong>Nota:</strong> Tu solicitud sera enviada al bibliotecario para su aprobacion.
                                Recibiras una respuesta pronto. El periodo de prestamo sera de 14 dias desde la fecha de aprobacion.
                            </small>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-primary">Enviar Solicitud</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
