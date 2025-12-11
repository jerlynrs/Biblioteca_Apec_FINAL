<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registro - Biblioteca APEC</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <div class="container">
        <div class="row justify-content-center mt-5">
            <div class="col-md-8">
                <div class="card">
                    <div class="card-header bg-success text-white">
                        <h4 class="mb-0">Registro de Usuario</h4>
                    </div>
                    <div class="card-body">
                        <% if (request.getAttribute("error") != null) { %>
                            <div class="alert alert-danger" role="alert">
                                <%= request.getAttribute("error") %>
                            </div>
                        <% } %>

                        <form action="${pageContext.request.contextPath}/registro" method="post">
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="nombre" class="form-label">Nombre Completo</label>
                                    <input type="text" class="form-control" id="nombre" name="nombre"
                                           value="<%= request.getAttribute("nombre") != null ? request.getAttribute("nombre") : "" %>"
                                           required>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="cedula" class="form-label">Cedula</label>
                                    <input type="text" class="form-control" id="cedula" name="cedula"
                                           placeholder="000-0000000-0"
                                           value="<%= request.getAttribute("cedula") != null ? request.getAttribute("cedula") : "" %>"
                                           required>
                                    <small class="form-text text-muted">Formato: 001-1234567-8</small>
                                </div>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="carnet" class="form-label">No. de Carnet / Matricula</label>
                                    <input type="text" class="form-control" id="carnet" name="carnet"
                                           value="<%= request.getAttribute("carnet") != null ? request.getAttribute("carnet") : "" %>"
                                           required>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="tipopersona" class="form-label">Tipo de Persona</label>
                                    <select class="form-select" id="tipopersona" name="tipopersona">
                                        <option value="Estudiante">Estudiante</option>
                                        <option value="Maestro">Maestro</option>
                                        <option value="Administrativo">Administrativo</option>
                                    </select>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label for="rol" class="form-label">Rol</label>
                                <select class="form-select" id="rol" name="rol" required>
                                    <option value="">Seleccione un rol</option>
                                    <option value="Estudiante">Estudiante</option>
                                    <option value="Maestro">Maestro</option>
                                    <option value="Bibliotecario">Bibliotecario</option>
                                </select>
                            </div>

                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="password" class="form-label">Contrasena</label>
                                    <input type="password" class="form-control" id="password" name="password" required>
                                </div>

                                <div class="col-md-6 mb-3">
                                    <label for="confirmPassword" class="form-label">Confirmar Contrasena</label>
                                    <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" required>
                                </div>
                            </div>

                            <div class="d-grid gap-2">
                                <button type="submit" class="btn btn-success">Registrarse</button>
                                <a href="${pageContext.request.contextPath}/login" class="btn btn-link">
                                    Ya tienes cuenta? Inicia sesion
                                </a>
                                <a href="${pageContext.request.contextPath}/" class="btn btn-secondary">
                                    Volver al inicio
                                </a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
