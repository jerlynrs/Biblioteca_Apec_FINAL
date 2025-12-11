<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catalogo de Libros - Biblioteca APEC</title>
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
                        <c:if test="${sessionScope.usuario.rol == 'Bibliotecario'}">
                            <a class="nav-link" href="${pageContext.request.contextPath}/dashboard-bibliotecario">Volver al Panel</a>
                        </c:if>
                        <c:if test="${sessionScope.usuario.rol == 'Estudiante'}">
                            <a class="nav-link" href="${pageContext.request.contextPath}/dashboard-estudiante">Volver al Panel</a>
                        </c:if>
                        <c:if test="${sessionScope.usuario.rol == 'Maestro'}">
                            <a class="nav-link" href="${pageContext.request.contextPath}/dashboard-maestro">Volver al Panel</a>
                        </c:if>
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
            <c:if test="${esAdmin}">
                <h2>Gestion de Libros</h2>
            </c:if>
            <c:if test="${!esAdmin}">
                <h2>Catalogo de Libros Disponibles</h2>
            </c:if>
            <c:if test="${esAdmin}">
                <button type="button" class="btn btn-success" data-bs-toggle="modal" data-bs-target="#modalLibro" onclick="limpiarFormulario()">
                    Agregar Libro
                </button>
            </c:if>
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

        <c:if test="${!esAdmin}">
            <div class="row mb-4">
                <div class="col-md-3">
                    <label for="filtroAutor" class="form-label">Filtrar por Autor</label>
                    <select class="form-select" id="filtroAutor" onchange="filtrarLibros()">
                        <option value="">Todos</option>
                        <c:forEach var="autor" items="${autores}">
                            <option value="${autor.id}">${autor.nombre}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-3">
                    <label for="filtroGenero" class="form-label">Filtrar por Genero</label>
                    <select class="form-select" id="filtroGenero" onchange="filtrarLibros()">
                        <option value="">Todos</option>
                        <c:forEach var="ciencia" items="${ciencias}">
                            <option value="${ciencia.id}">${ciencia.nombre}</option>
                        </c:forEach>
                    </select>
                </div>
            </div>
        </c:if>

        <div class="card">
            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-striped table-hover" id="tablaLibros">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Titulo</th>
                                <th>ISBN</th>
                                <th>Autor</th>
                                <th>Anio</th>
                                <th>Genero</th>
                                <th>Estado</th>
                                <c:if test="${esAdmin}">
                                    <th>Acciones</th>
                                </c:if>
                            </tr>
                            <tr class="filters-row">
                                <th><input type="text" class="form-control form-control-sm" placeholder="Buscar ID..." oninput="filtrarTabla()"></th>
                                <th><input type="text" class="form-control form-control-sm" placeholder="Buscar titulo..." oninput="filtrarTabla()"></th>
                                <th><input type="text" class="form-control form-control-sm" placeholder="Buscar ISBN..." oninput="filtrarTabla()"></th>
                                <th><input type="text" class="form-control form-control-sm" placeholder="Buscar autor..." oninput="filtrarTabla()"></th>
                                <th><input type="text" class="form-control form-control-sm" placeholder="Buscar anio..." oninput="filtrarTabla()"></th>
                                <th><input type="text" class="form-control form-control-sm" placeholder="Buscar genero..." oninput="filtrarTabla()"></th>
                                <th><input type="text" class="form-control form-control-sm" placeholder="Buscar estado..." oninput="filtrarTabla()"></th>
                                <c:if test="${esAdmin}">
                                    <th></th>
                                </c:if>
                            </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="libro" items="${libros}">
                            <tr>
                                <td>${libro.id}</td>
                                <td>${libro.descripcion}</td>
                                <td>${libro.isbn}</td>
                                <td>
                                    <c:forEach var="autor" items="${autores}">
                                        <c:if test="${autor.id == libro.autorId}">
                                            ${autor.nombre}
                                        </c:if>
                                    </c:forEach>
                                </td>
                                <td>${libro.anioPublicacion}</td>
                                <td>
                                    <c:forEach var="ciencia" items="${ciencias}">
                                        <c:if test="${ciencia.id == libro.cienciaId}">
                                            ${ciencia.nombre}
                                        </c:if>
                                    </c:forEach>
                                </td>
                                <td>
                                    <c:if test="${libro.estado}">
                                        <span class="badge bg-success">Disponible</span>
                                    </c:if>
                                    <c:if test="${!libro.estado}">
                                        <span class="badge bg-danger">No Disponible</span>
                                    </c:if>
                                </td>
                                <c:if test="${esAdmin}">
                                    <td>
                                        <a href="${pageContext.request.contextPath}/libros?action=editar&id=${libro.id}"
                                           class="btn btn-sm btn-warning">Editar</a>
                                        <a href="${pageContext.request.contextPath}/libros?action=eliminar&id=${libro.id}"
                                           class="btn btn-sm btn-danger"
                                           onclick="return confirm('Esta seguro de eliminar este libro?')">Eliminar</a>
                                    </td>
                                </c:if>
                            </tr>
                        </c:forEach>
                        <c:if test="${empty libros}">
                            <tr>
                                <td colspan="8" class="text-center">No hay libros disponibles</td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
                </div>
            </div>
        </div>

        <c:if test="${!esAdmin}">
            <div class="alert alert-info mt-4">
                <h5>Como solicitar un prestamo:</h5>
                <ol>
                    <li>Encuentra el libro que deseas en el catalogo</li>
                    <li>Ve a "Mis Prestamos" desde tu dashboard</li>
                    <li>Haz clic en "Solicitar Prestamo"</li>
                    <li>Selecciona el libro y envia la solicitud</li>
                    <li>Espera la aprobacion del bibliotecario</li>
                </ol>
            </div>
        </c:if>
    </div>

    <c:if test="${esAdmin}">
        <div class="modal fade" id="modalLibro" tabindex="-1">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">
                            <c:if test="${empty libro}">
                                Agregar Nuevo Libro
                            </c:if>
                            <c:if test="${not empty libro}">
                                Editar Libro
                            </c:if>
                        </h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <form action="${pageContext.request.contextPath}/libros" method="post">
                        <div class="modal-body">
                            <c:if test="${not empty libro}">
                                <input type="hidden" name="action" value="actualizar">
                                <input type="hidden" name="id" value="${libro.id}">
                            </c:if>
                            <c:if test="${empty libro}">
                                <input type="hidden" name="action" value="crear">
                            </c:if>

                            <div class="mb-3">
                                <label for="descripcion" class="form-label">Titulo del Libro</label>
                                <input type="text" class="form-control" id="descripcion" name="descripcion"
                                       value="${libro.descripcion}" required>
                            </div>

                            <div class="mb-3">
                                <label for="isbn" class="form-label">ISBN</label>
                                <input type="text" class="form-control" id="isbn" name="isbn"
                                       value="${libro.isbn}" required>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="autorId" class="form-label">Autor</label>
                                    <select class="form-select" id="autorId" name="autorId" required>
                                        <option value="">Seleccione autor</option>
                                        <c:forEach var="autor" items="${autores}">
                                            <option value="${autor.id}"
                                                <c:if test="${libro.autorId == autor.id}">selected</c:if>>${autor.nombre}</option>
                                        </c:forEach>
                                    </select>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="editoraId" class="form-label">Editora</label>
                                    <select class="form-select" id="editoraId" name="editoraId" required>
                                        <option value="">Seleccione editora</option>
                                        <c:forEach var="editora" items="${editoras}">
                                            <option value="${editora.id}"
                                                <c:if test="${libro.editoraId == editora.id}">selected</c:if>>${editora.descripcion}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="cienciaId" class="form-label">Genero</label>
                                    <select class="form-select" id="cienciaId" name="cienciaId" required>
                                        <option value="">Seleccione genero</option>
                                        <c:forEach var="ciencia" items="${ciencias}">
                                            <option value="${ciencia.id}"
                                                <c:if test="${libro.cienciaId == ciencia.id}">selected</c:if>>${ciencia.nombre}</option>
                                        </c:forEach>
                                    </select>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="idiomaId" class="form-label">Idioma</label>
                                    <select class="form-select" id="idiomaId" name="idiomaId" required>
                                        <option value="">Seleccione idioma</option>
                                        <c:forEach var="idioma" items="${idiomas}">
                                            <option value="${idioma.id}"
                                                <c:if test="${libro.idiomaId == idioma.id}">selected</c:if>>${idioma.descripcion}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="tipoBibliografiaId" class="form-label">Tipo de Bibliografia</label>
                                    <select class="form-select" id="tipoBibliografiaId" name="tipoBibliografiaId" required>
                                        <option value="">Seleccione tipo</option>
                                        <c:forEach var="tipo" items="${tiposBibliografia}">
                                            <option value="${tipo.id}"
                                                <c:if test="${libro.tipoBibliografiaId == tipo.id}">selected</c:if>>${tipo.descripcion}</option>
                                        </c:forEach>
                                    </select>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="anioPublicacion" class="form-label">Anio de Publicacion</label>
                                    <input type="number" class="form-control" id="anioPublicacion" name="anioPublicacion"
                                           value="${libro.anioPublicacion}" required>
                                </div>
                            </div>

                            <c:if test="${not empty libro}">
                                <div class="mb-3">
                                    <label for="estado" class="form-label">
                                        <input type="checkbox" id="estado" name="estado" value="true"
                                            <c:if test="${libro.estado}">checked</c:if>>
                                        Libro Activo/Disponible
                                    </label>
                                </div>
                            </c:if>
                        </div>
                        <div class="modal-footer">
                            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                            <button type="submit" class="btn btn-primary">Guardar</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </c:if>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function limpiarFormulario() {
            document.getElementById('descripcion').value = '';
            document.getElementById('isbn').value = '';
            document.getElementById('autorId').value = '';
            document.getElementById('editoraId').value = '';
            document.getElementById('cienciaId').value = '';
            document.getElementById('idiomaId').value = '';
            document.getElementById('tipoBibliografiaId').value = '';
            document.getElementById('anioPublicacion').value = new Date().getFullYear();
        }

        function filtrarTabla() {
            const tabla = document.getElementById('tablaLibros');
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
