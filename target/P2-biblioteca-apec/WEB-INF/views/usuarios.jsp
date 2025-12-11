<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion de Usuarios - Biblioteca APEC</title>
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
            <h2>Gestion de Usuarios</h2>
            <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#modalUsuario" onclick="limpiarFormulario()">
                Agregar Usuario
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
                    <table class="table table-striped table-hover" id="tablaUsuarios">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Nombre</th>
                                <th>Cedula</th>
                                <th>Carnet</th>
                                <th>Rol</th>
                                <th>Estado</th>
                                <th>Acciones</th>
                            </tr>
                            <tr class="filters-row">
                                <th><input type="text" class="form-control form-control-sm" placeholder="Buscar ID..." oninput="filtrarTabla()"></th>
                                <th><input type="text" class="form-control form-control-sm" placeholder="Buscar nombre..." oninput="filtrarTabla()"></th>
                                <th><input type="text" class="form-control form-control-sm" placeholder="Buscar cedula..." oninput="filtrarTabla()"></th>
                                <th><input type="text" class="form-control form-control-sm" placeholder="Buscar carnet..." oninput="filtrarTabla()"></th>
                                <th><input type="text" class="form-control form-control-sm" placeholder="Buscar rol..." oninput="filtrarTabla()"></th>
                                <th><input type="text" class="form-control form-control-sm" placeholder="Buscar estado..." oninput="filtrarTabla()"></th>
                                <th></th>
                            </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="usuario" items="${usuarios}">
                            <tr>
                                <td>${usuario.id}</td>
                                <td>${usuario.nombre}</td>
                                <td>${usuario.cedula}</td>
                                <td>${usuario.carnet}</td>
                                <td>${usuario.rol}</td>
                                <td>
                                    <c:if test="${usuario.estado}">
                                        <span class="badge bg-success">Activo</span>
                                    </c:if>
                                    <c:if test="${!usuario.estado}">
                                        <span class="badge bg-danger">Inactivo</span>
                                    </c:if>
                                </td>
                                <td>
                                    <button class="btn btn-sm btn-warning" data-bs-toggle="modal" data-bs-target="#modalUsuario"
                                            onclick="editarUsuario(${usuario.id}, '${usuario.nombre}', '${usuario.cedula}', '${usuario.carnet}', '${usuario.tipopersona}', '${usuario.rol}', ${usuario.estado})">
                                        Editar
                                    </button>
                                    <a href="${pageContext.request.contextPath}/usuarios?action=eliminar&id=${usuario.id}"
                                       class="btn btn-sm btn-danger"
                                       onclick="return confirm('Esta seguro de eliminar este usuario?')">Eliminar</a>
                                </td>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty usuarios}">
                            <tr>
                                <td colspan="7" class="text-center">No hay usuarios registrados</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="modalUsuario" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="modalTitulo">Agregar Usuario</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form id="formUsuario" action="${pageContext.request.contextPath}/usuarios" method="post">
                    <div class="modal-body">
                        <input type="hidden" name="action" id="action" value="crear">
                        <input type="hidden" name="id" id="id">

                        <div class="mb-3">
                            <label for="nombre" class="form-label">Nombre Completo</label>
                            <input type="text" class="form-control" id="nombre" name="nombre" required>
                        </div>

                        <div class="mb-3">
                            <label for="cedula" class="form-label">Cedula</label>
                            <input type="text" class="form-control" id="cedula" name="cedula" placeholder="000-0000000-0" required>
                        </div>

                        <div class="mb-3">
                            <label for="carnet" class="form-label">Carnet/Matricula</label>
                            <input type="text" class="form-control" id="carnet" name="carnet" required>
                        </div>

                        <div class="mb-3">
                            <label for="tipopersona" class="form-label">Tipo de Persona</label>
                            <select class="form-select" id="tipopersona" name="tipopersona">
                                <option value="Estudiante">Estudiante</option>
                                <option value="Maestro">Maestro</option>
                                <option value="Administrativo">Administrativo</option>
                            </select>
                        </div>

                        <div class="mb-3">
                            <label for="rol" class="form-label">Rol</label>
                            <select class="form-select" id="rol" name="rol" required>
                                <option value="Estudiante">Estudiante</option>
                                <option value="Maestro">Maestro</option>
                                <option value="Bibliotecario">Bibliotecario</option>
                            </select>
                        </div>

                        <div class="mb-3" id="passwordGroup">
                            <label for="password" class="form-label">Contrasena</label>
                            <input type="password" class="form-control" id="password" name="password">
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
            document.getElementById('formUsuario').reset();
            document.getElementById('action').value = 'crear';
            document.getElementById('modalTitulo').textContent = 'Agregar Usuario';
            document.getElementById('passwordGroup').style.display = 'block';
            document.getElementById('password').required = true;
            document.getElementById('estadoGroup').style.display = 'none';
        }

        function editarUsuario(id, nombre, cedula, carnet, tipopersona, rol, estado) {
            document.getElementById('action').value = 'actualizar';
            document.getElementById('id').value = id;
            document.getElementById('nombre').value = nombre;
            document.getElementById('cedula').value = cedula;
            document.getElementById('carnet').value = carnet;
            document.getElementById('tipopersona').value = tipopersona;
            document.getElementById('rol').value = rol;
            document.getElementById('estado').value = estado;
            document.getElementById('modalTitulo').textContent = 'Editar Usuario';
            document.getElementById('passwordGroup').style.display = 'none';
            document.getElementById('password').required = false;
            document.getElementById('estadoGroup').style.display = 'block';
        }

        function filtrarTabla() {
            const tabla = document.getElementById('tablaUsuarios');
            const filasFiltros = tabla.querySelectorAll('.filters-row input');
            const filas = tabla.querySelectorAll('tbody tr');

            const filtros = Array.from(filasFiltros).map(input => input.value.toLowerCase());

            filas.forEach(fila => {
                const celdas = fila.querySelectorAll('td');
                let mostrar = true;

                filtros.forEach((filtro, index) => {
                    if (filtro && celdas[index]) {
                        const textoCelda = celdas[index].textContent.toLowerCase();
                        if (!textoCelda.includes(filtro)) {
                            mostrar = false;
                        }
                    }
                });

                fila.style.display = mostrar ? '' : 'none';
            });
        }
    </script>
    <style>
        .filters-row th {
            padding: 0.5rem;
            background-color: #f8f9fa;
        }
        .filters-row input {
            width: 100%;
            font-size: 0.85rem;
        }
    </style>
</body>
</html>
