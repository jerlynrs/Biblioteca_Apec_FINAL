<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion de Prestamos - Biblioteca APEC</title>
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

    <div class="container mt-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2>Gestion de Prestamos</h2>
            <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#modalPrestamo" onclick="limpiarFormulario()">
                Crear Prestamo Directo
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

        <ul class="nav nav-tabs mb-3" id="prestamosTabs" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link active" id="pendientes-tab" data-bs-toggle="tab" data-bs-target="#pendientes" type="button">
                    Solicitudes Pendientes
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="aprobados-tab" data-bs-toggle="tab" data-bs-target="#aprobados" type="button">
                    Prestamos Activos
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="devueltos-tab" data-bs-toggle="tab" data-bs-target="#devueltos" type="button">
                    Historial de Devoluciones
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="todos-tab" data-bs-toggle="tab" data-bs-target="#todos" type="button">
                    Todos
                </button>
            </li>
        </ul>

        <div class="tab-content" id="prestamosTabContent">
            <div class="tab-pane fade show active" id="pendientes" role="tabpanel">
                <div class="card">
                    <div class="card-body">
                        <div class="table-responsive">
                            <table id="tablaPendientes" class="table table-striped table-hover">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Usuario</th>
                                        <th>Libro</th>
                                        <th>Fecha Solicitud</th>
                                        <th>Fecha Devolucion</th>
                                        <th>Comentario</th>
                                        <th>Acciones</th>
                                    </tr>
                                    <tr class="filters-row">
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaPendientes()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaPendientes()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaPendientes()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaPendientes()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaPendientes()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaPendientes()"></th>
                                        <th></th>
                                    </tr>
                                </thead>
                            <tbody>
                                <c:forEach var="prestamo" items="${prestamos}">
                                    <c:if test="${prestamo.estadoPrestamo == 'Pendiente'}">
                                        <tr>
                                            <td>${prestamo.id}</td>
                                            <td>
                                                <c:forEach var="usuario" items="${usuarios}">
                                                    <c:if test="${usuario.id == prestamo.usuarioId}">
                                                        ${usuario.nombre}
                                                    </c:if>
                                                </c:forEach>
                                            </td>
                                            <td>
                                                <c:forEach var="libro" items="${libros}">
                                                    <c:if test="${libro.id == prestamo.libroId}">
                                                        ${libro.descripcion}
                                                    </c:if>
                                                </c:forEach>
                                            </td>
                                            <td>${prestamo.fechaPrestamo}</td>
                                            <td>${prestamo.fechaDevolucion}</td>
                                            <td>${prestamo.comentario}</td>
                                            <td>
                                                <a href="${pageContext.request.contextPath}/prestamos?action=aprobar&id=${prestamo.id}"
                                                   class="btn btn-sm btn-success"
                                                   onclick="return confirm('Aprobar esta solicitud de prestamo?')">Aprobar</a>
                                                <a href="${pageContext.request.contextPath}/prestamos?action=rechazar&id=${prestamo.id}"
                                                   class="btn btn-sm btn-danger"
                                                   onclick="return confirm('Rechazar esta solicitud?')">Rechazar</a>
                                            </td>
                                        </tr>
                                    </c:if>
                                </c:forEach>
                            </tbody>
                        </table>
                        </div>
                    </div>
                </div>
            </div>

            <div class="tab-pane fade" id="aprobados" role="tabpanel">
                <div class="card">
                    <div class="card-body">
                        <div class="table-responsive">
                            <table id="tablaAprobados" class="table table-striped table-hover">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Usuario</th>
                                        <th>Libro</th>
                                        <th>Fecha Prestamo</th>
                                        <th>Fecha Limite</th>
                                        <th>Dias Restantes</th>
                                        <th>Acciones</th>
                                    </tr>
                                    <tr class="filters-row">
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaAprobados()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaAprobados()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaAprobados()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaAprobados()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaAprobados()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaAprobados()"></th>
                                        <th></th>
                                    </tr>
                                </thead>
                            <tbody>
                                <c:forEach var="prestamo" items="${prestamos}">
                                    <c:if test="${prestamo.estadoPrestamo == 'Aprobado'}">
                                        <tr>
                                            <td>${prestamo.id}</td>
                                            <td>
                                                <c:forEach var="usuario" items="${usuarios}">
                                                    <c:if test="${usuario.id == prestamo.usuarioId}">
                                                        ${usuario.nombre}
                                                    </c:if>
                                                </c:forEach>
                                            </td>
                                            <td>
                                                <c:forEach var="libro" items="${libros}">
                                                    <c:if test="${libro.id == prestamo.libroId}">
                                                        ${libro.descripcion}
                                                    </c:if>
                                                </c:forEach>
                                            </td>
                                            <td>${prestamo.fechaPrestamo}</td>
                                            <td>${prestamo.fechaDevolucion}</td>
                                            <td>
                                                <jsp:useBean id="now" class="java.util.Date"/>
                                                <c:set var="hoy" value="${now.time}"/>
                                                <c:set var="limite" value="${prestamo.fechaDevolucion.time}"/>
                                                <c:set var="diferencia" value="${(limite - hoy) / (1000 * 60 * 60 * 24)}"/>
                                                <c:choose>
                                                    <c:when test="${diferencia < 0}">
                                                        <span class="badge bg-danger">Vencido</span>
                                                    </c:when>
                                                    <c:when test="${diferencia <= 2}">
                                                        <span class="badge bg-warning text-dark">${diferencia} dias</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-success">${diferencia} dias</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>
                                                <a href="${pageContext.request.contextPath}/prestamos?action=devolver&id=${prestamo.id}"
                                                   class="btn btn-sm btn-primary"
                                                   onclick="return confirm('Confirmar devolucion del libro?')">Recibir Devolucion</a>
                                            </td>
                                        </tr>
                                    </c:if>
                                </c:forEach>
                            </tbody>
                        </table>
                        </div>
                    </div>
                </div>
            </div>

            <div class="tab-pane fade" id="devueltos" role="tabpanel">
                <div class="card">
                    <div class="card-body">
                        <div class="table-responsive">
                            <table id="tablaDevueltos" class="table table-striped table-hover">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Usuario</th>
                                        <th>Libro</th>
                                        <th>Fecha Prestamo</th>
                                        <th>Fecha Limite</th>
                                        <th>Fecha Devolucion Real</th>
                                        <th>Dias Excedidos</th>
                                        <th>Multa</th>
                                    </tr>
                                    <tr class="filters-row">
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaDevueltos()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaDevueltos()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaDevueltos()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaDevueltos()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaDevueltos()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaDevueltos()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaDevueltos()"></th>
                                        <th></th>
                                    </tr>
                                </thead>
                            <tbody>
                                <c:forEach var="prestamo" items="${prestamos}">
                                    <c:if test="${prestamo.estadoPrestamo == 'Devuelto'}">
                                        <tr>
                                            <td>${prestamo.id}</td>
                                            <td>
                                                <c:forEach var="usuario" items="${usuarios}">
                                                    <c:if test="${usuario.id == prestamo.usuarioId}">
                                                        ${usuario.nombre}
                                                    </c:if>
                                                </c:forEach>
                                            </td>
                                            <td>
                                                <c:forEach var="libro" items="${libros}">
                                                    <c:if test="${libro.id == prestamo.libroId}">
                                                        ${libro.descripcion}
                                                    </c:if>
                                                </c:forEach>
                                            </td>
                                            <td>${prestamo.fechaPrestamo}</td>
                                            <td>${prestamo.fechaDevolucion}</td>
                                            <td>${prestamo.fechaDevolucionReal}</td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${prestamo.diasExcedidos > 0}">
                                                        <span class="badge bg-danger">${prestamo.diasExcedidos} dias</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-success">A tiempo</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td>RD$ ${prestamo.diasExcedidos * prestamo.montoDia}</td>
                                        </tr>
                                    </c:if>
                                </c:forEach>
                            </tbody>
                        </table>
                        </div>
                    </div>
                </div>
            </div>

            <div class="tab-pane fade" id="todos" role="tabpanel">
                <div class="card">
                    <div class="card-body">
                        <div class="table-responsive">
                            <table id="tablaTodos" class="table table-striped table-hover">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Usuario</th>
                                        <th>Libro</th>
                                        <th>Fecha Prestamo</th>
                                        <th>Estado</th>
                                        <th>Acciones</th>
                                    </tr>
                                    <tr class="filters-row">
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaTodos()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaTodos()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaTodos()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaTodos()"></th>
                                        <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTablaTodos()"></th>
                                        <th></th>
                                    </tr>
                                </thead>
                            <tbody>
                                <c:forEach var="prestamo" items="${prestamos}">
                                    <tr>
                                        <td>${prestamo.id}</td>
                                        <td>
                                            <c:forEach var="usuario" items="${usuarios}">
                                                <c:if test="${usuario.id == prestamo.usuarioId}">
                                                    ${usuario.nombre}
                                                </c:if>
                                            </c:forEach>
                                        </td>
                                        <td>
                                            <c:forEach var="libro" items="${libros}">
                                                <c:if test="${libro.id == prestamo.libroId}">
                                                    ${libro.descripcion}
                                                </c:if>
                                            </c:forEach>
                                        </td>
                                        <td>${prestamo.fechaPrestamo}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${prestamo.estadoPrestamo == 'Pendiente'}">
                                                    <span class="badge bg-warning text-dark">Pendiente</span>
                                                </c:when>
                                                <c:when test="${prestamo.estadoPrestamo == 'Aprobado'}">
                                                    <span class="badge bg-info">Aprobado</span>
                                                </c:when>
                                                <c:when test="${prestamo.estadoPrestamo == 'Devuelto'}">
                                                    <span class="badge bg-success">Devuelto</span>
                                                </c:when>
                                                <c:when test="${prestamo.estadoPrestamo == 'Rechazado'}">
                                                    <span class="badge bg-danger">Rechazado</span>
                                                </c:when>
                                            </c:choose>
                                        </td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/prestamos?action=eliminar&id=${prestamo.id}"
                                               class="btn btn-sm btn-danger"
                                               onclick="return confirm('Esta seguro de eliminar este prestamo?')">Eliminar</a>
                                        </td>
                                    </tr>
                                </c:forEach>
                                <c:if test="${empty prestamos}">
                                    <tr>
                                        <td colspan="6" class="text-center">No hay prestamos registrados</td>
                                    </tr>
                                </c:if>
                            </tbody>
                        </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="modalPrestamo" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Crear Prestamo Directo</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form action="${pageContext.request.contextPath}/prestamos" method="post">
                    <div class="modal-body">
                        <input type="hidden" name="action" value="crear">

                        <div class="mb-3">
                            <label for="usuarioId" class="form-label">Usuario</label>
                            <select class="form-select" id="usuarioId" name="usuarioId" required>
                                <option value="">Seleccione usuario</option>
                                <c:forEach var="usuario" items="${usuarios}">
                                    <option value="${usuario.id}">${usuario.nombre} - ${usuario.carnet}</option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label for="libroId" class="form-label">Libro</label>
                            <select class="form-select" id="libroId" name="libroId" required>
                                <option value="">Seleccione libro</option>
                                <c:forEach var="libro" items="${libros}">
                                    <option value="${libro.id}">${libro.descripcion} - ${libro.isbn}</option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label for="fechaPrestamo" class="form-label">Fecha de Prestamo</label>
                            <input type="date" class="form-control" id="fechaPrestamo" name="fechaPrestamo" required>
                        </div>

                        <div class="mb-3">
                            <label for="fechaDevolucion" class="form-label">Fecha de Devolucion</label>
                            <input type="date" class="form-control" id="fechaDevolucion" name="fechaDevolucion" required>
                        </div>

                        <div class="mb-3">
                            <label for="montoDia" class="form-label">Monto por Dia de Mora (RD$)</label>
                            <input type="number" step="0.01" class="form-control" id="montoDia" name="montoDia" value="50.00" required>
                        </div>

                        <div class="mb-3">
                            <label for="comentario" class="form-label">Comentario</label>
                            <textarea class="form-control" id="comentario" name="comentario" rows="3"></textarea>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-primary">Crear Prestamo</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function limpiarFormulario() {
            document.getElementById('fechaPrestamo').valueAsDate = new Date();
            let fechaDevolucion = new Date();
            fechaDevolucion.setDate(fechaDevolucion.getDate() + 14);
            document.getElementById('fechaDevolucion').valueAsDate = fechaDevolucion;
        }

        window.addEventListener('load', function() {
            limpiarFormulario();
        });

        function filtrarTablaPendientes() {
            const tabla = document.getElementById('tablaPendientes');
            const filasFiltros = tabla.querySelectorAll('.filters-row input');
            const filas = tabla.querySelectorAll('tbody tr');
            const filtros = Array.from(filasFiltros).map(input => input.value.toLowerCase());
            filas.forEach(fila => {
                const celdas = fila.querySelectorAll('td');
                let mostrar = true;
                filtros.forEach((filtro, index) => {
                    if (filtro && celdas[index]) {
                        const textoCelda = celdas[index].textContent.toLowerCase();
                        if (!textoCelda.includes(filtro)) { mostrar = false; }
                    }
                });
                fila.style.display = mostrar ? '' : 'none';
            });
        }

        function filtrarTablaAprobados() {
            const tabla = document.getElementById('tablaAprobados');
            const filasFiltros = tabla.querySelectorAll('.filters-row input');
            const filas = tabla.querySelectorAll('tbody tr');
            const filtros = Array.from(filasFiltros).map(input => input.value.toLowerCase());
            filas.forEach(fila => {
                const celdas = fila.querySelectorAll('td');
                let mostrar = true;
                filtros.forEach((filtro, index) => {
                    if (filtro && celdas[index]) {
                        const textoCelda = celdas[index].textContent.toLowerCase();
                        if (!textoCelda.includes(filtro)) { mostrar = false; }
                    }
                });
                fila.style.display = mostrar ? '' : 'none';
            });
        }

        function filtrarTablaDevueltos() {
            const tabla = document.getElementById('tablaDevueltos');
            const filasFiltros = tabla.querySelectorAll('.filters-row input');
            const filas = tabla.querySelectorAll('tbody tr');
            const filtros = Array.from(filasFiltros).map(input => input.value.toLowerCase());
            filas.forEach(fila => {
                const celdas = fila.querySelectorAll('td');
                let mostrar = true;
                filtros.forEach((filtro, index) => {
                    if (filtro && celdas[index]) {
                        const textoCelda = celdas[index].textContent.toLowerCase();
                        if (!textoCelda.includes(filtro)) { mostrar = false; }
                    }
                });
                fila.style.display = mostrar ? '' : 'none';
            });
        }

        function filtrarTablaTodos() {
            const tabla = document.getElementById('tablaTodos');
            const filasFiltros = tabla.querySelectorAll('.filters-row input');
            const filas = tabla.querySelectorAll('tbody tr');
            const filtros = Array.from(filasFiltros).map(input => input.value.toLowerCase());
            filas.forEach(fila => {
                const celdas = fila.querySelectorAll('td');
                let mostrar = true;
                filtros.forEach((filtro, index) => {
                    if (filtro && celdas[index]) {
                        const textoCelda = celdas[index].textContent.toLowerCase();
                        if (!textoCelda.includes(filtro)) { mostrar = false; }
                    }
                });
                fila.style.display = mostrar ? '' : 'none';
            });
        }
    </script>
    <style>
        .filters-row th { padding: 0.5rem; background-color: #f8f9fa; }
        .filters-row input { width: 100%; font-size: 0.85rem; }
    </style>
</body>
</html>
