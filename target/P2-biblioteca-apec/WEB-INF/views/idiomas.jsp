<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion de Idiomas - Biblioteca APEC</title>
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
            <h2>Gestion de Idiomas</h2>
            <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#modalIdioma" onclick="limpiarFormulario()">
                Agregar Idioma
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
                <div class="table-responsive">
                    <table id="tablaIdiomas" class="table table-striped table-hover">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Descripcion</th>
                                <th>Estado</th>
                                <th>Acciones</th>
                            </tr>
                            <tr class="filters-row">
                                <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTabla()"></th>
                                <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTabla()"></th>
                                <th><input type="text" class="form-control form-control-sm" placeholder="Buscar..." oninput="filtrarTabla()"></th>
                                <th></th>
                            </tr>
                        </thead>
                    <tbody>
                        <c:forEach var="idioma" items="${idiomas}">
                            <tr>
                                <td>${idioma.id}</td>
                                <td>${idioma.descripcion}</td>
                                <td>
                                    <c:if test="${idioma.estado}">
                                        <span class="badge bg-success">Activo</span>
                                    </c:if>
                                    <c:if test="${!idioma.estado}">
                                        <span class="badge bg-danger">Inactivo</span>
                                    </c:if>
                                </td>
                                <td>
                                    <button class="btn btn-sm btn-warning" data-bs-toggle="modal" data-bs-target="#modalIdioma"
                                            onclick="editarIdioma(${idioma.id}, '${idioma.descripcion}', ${idioma.estado})">
                                        Editar
                                    </button>
                                    <a href="${pageContext.request.contextPath}/idiomas?action=eliminar&id=${idioma.id}"
                                       class="btn btn-sm btn-danger"
                                       onclick="return confirm('Esta seguro de eliminar este idioma?')">Eliminar</a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty idiomas}">
                            <tr>
                                <td colspan="4" class="text-center">No hay idiomas registrados</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="modalIdioma" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="modalTitulo">Agregar Idioma</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form id="formIdioma" action="${pageContext.request.contextPath}/idiomas" method="post">
                    <div class="modal-body">
                        <input type="hidden" name="action" id="action" value="crear">
                        <input type="hidden" name="id" id="id">

                        <div class="mb-3">
                            <label for="descripcion" class="form-label">Descripcion</label>
                            <input type="text" class="form-control" id="descripcion" name="descripcion" required>
                        </div>

                        <div class="mb-3" id="estadoGroup" style="display:none;">
                            <label for="estado" class="form-label">Estado</label>
                            <select class="form-select" id="estado" name="estado">
                                <option value="true">Activo</option>
                                <option value="false">Inactivo</option>
                            </select>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-primary">Guardar</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function limpiarFormulario() {
            document.getElementById('formIdioma').reset();
            document.getElementById('action').value = 'crear';
            document.getElementById('modalTitulo').textContent = 'Agregar Idioma';
            document.getElementById('estadoGroup').style.display = 'none';
        }

        function editarIdioma(id, descripcion, estado) {
            document.getElementById('action').value = 'actualizar';
            document.getElementById('id').value = id;
            document.getElementById('descripcion').value = descripcion;
            document.getElementById('estado').value = estado;
            document.getElementById('modalTitulo').textContent = 'Editar Idioma';
            document.getElementById('estadoGroup').style.display = 'block';
        }

        function filtrarTabla() {
            const tabla = document.getElementById('tablaIdiomas');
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
