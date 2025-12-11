package apec.biblioteca.controller;

import apec.biblioteca.dao.PrestamoDAO;
import apec.biblioteca.dao.LibroDAO;
import apec.biblioteca.dao.UsuarioDAO;
import apec.biblioteca.model.Prestamo;
import apec.biblioteca.model.Libro;
import apec.biblioteca.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/reportes")
public class ReporteServlet extends HttpServlet {

    private PrestamoDAO prestamoDAO;
    private LibroDAO libroDAO;
    private UsuarioDAO usuarioDAO;

    @Override
    public void init() throws ServletException {
        prestamoDAO = new PrestamoDAO();
        libroDAO = new LibroDAO();
        usuarioDAO = new UsuarioDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");

        if (usuario == null || !"Bibliotecario".equals(usuario.getRol())) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String tipoReporte = request.getParameter("tipo");

        if (tipoReporte == null) {
            request.getRequestDispatcher("/WEB-INF/views/reportes.jsp").forward(request, response);
            return;
        }

        switch (tipoReporte) {
            case "prestamos":
                generarReportePrestamos(request, response);
                break;
            case "pendientes":
                generarReportePendientes(request, response);
                break;
            case "activos":
                generarReporteActivos(request, response);
                break;
            case "devueltos":
                generarReporteDevueltos(request, response);
                break;
            case "multas":
                generarReporteMultas(request, response);
                break;
            default:
                request.getRequestDispatcher("/WEB-INF/views/reportes.jsp").forward(request, response);
                break;
        }
    }

    private void generarReportePrestamos(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        List<Prestamo> prestamos = prestamoDAO.listarTodos();
        List<Libro> libros = libroDAO.listarTodos();
        List<Usuario> usuarios = usuarioDAO.listarTodos();

        out.println("<!DOCTYPE html>");
        out.println("<html lang='es'>");
        out.println("<head>");
        out.println("<meta charset='UTF-8'>");
        out.println("<title>Reporte de Todos los Prestamos</title>");
        out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css' rel='stylesheet'>");
        out.println("<style>@media print { .no-print { display: none; } }</style>");
        out.println("</head>");
        out.println("<body>");
        out.println("<div class='container mt-4'>");
        out.println("<div class='text-end no-print mb-3'>");
        out.println("<button onclick='window.print()' class='btn btn-primary'>Imprimir/Guardar PDF</button>");
        out.println("<a href='" + request.getContextPath() + "/reportes' class='btn btn-secondary'>Volver</a>");
        out.println("</div>");
        out.println("<h2 class='text-center mb-4'>BIBLIOTECA APEC</h2>");
        out.println("<h4 class='text-center mb-4'>Reporte de Todos los Prestamos</h4>");
        out.println("<p><strong>Fecha:</strong> " + new java.util.Date() + "</p>");
        out.println("<table class='table table-bordered table-sm' id='tablaReporte'>");
        out.println("<thead class='table-dark'>");
        out.println("<tr>");
        out.println("<th>ID</th>");
        out.println("<th>Usuario</th>");
        out.println("<th>Libro</th>");
        out.println("<th>Fecha Prestamo</th>");
        out.println("<th>Fecha Devolucion</th>");
        out.println("<th>Estado</th>");
        out.println("</tr>");
        out.println("<tr class='filters-row no-print'>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar ID...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar usuario...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar libro...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar fecha...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar fecha...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar estado...' oninput='filtrarTabla()'></th>");
        out.println("</tr>");
        out.println("</thead>");
        out.println("<tbody>");

        for (Prestamo prestamo : prestamos) {
            String nombreUsuario = obtenerNombreUsuario(prestamo.getUsuarioId(), usuarios);
            String nombreLibro = obtenerNombreLibro(prestamo.getLibroId(), libros);

            out.println("<tr>");
            out.println("<td>" + prestamo.getId() + "</td>");
            out.println("<td>" + nombreUsuario + "</td>");
            out.println("<td>" + nombreLibro + "</td>");
            out.println("<td>" + prestamo.getFechaPrestamo() + "</td>");
            out.println("<td>" + (prestamo.getFechaDevolucionReal() != null ? prestamo.getFechaDevolucionReal() : prestamo.getFechaDevolucion()) + "</td>");
            out.println("<td>" + prestamo.getEstadoPrestamo() + "</td>");
            out.println("</tr>");
        }

        out.println("</tbody>");
        out.println("</table>");
        out.println("<p class='mt-3'><strong>Total de prestamos:</strong> " + prestamos.size() + "</p>");
        out.println("</div>");
        out.println("<script>");
        out.println("function filtrarTabla() {");
        out.println("  const tabla = document.getElementById('tablaReporte');");
        out.println("  const filasFiltros = tabla.querySelectorAll('.filters-row input');");
        out.println("  const filas = tabla.querySelectorAll('tbody tr');");
        out.println("  const filtros = Array.from(filasFiltros).map(input => input.value.toLowerCase());");
        out.println("  filas.forEach(fila => {");
        out.println("    const celdas = fila.querySelectorAll('td');");
        out.println("    let mostrar = true;");
        out.println("    filtros.forEach((filtro, index) => {");
        out.println("      if (filtro && celdas[index]) {");
        out.println("        const textoCelda = celdas[index].textContent.toLowerCase();");
        out.println("        if (!textoCelda.includes(filtro)) { mostrar = false; }");
        out.println("      }");
        out.println("    });");
        out.println("    fila.style.display = mostrar ? '' : 'none';");
        out.println("  });");
        out.println("}");
        out.println("</script>");
        out.println("<style>.filters-row th { padding: 0.5rem; background-color: #495057; } .filters-row input { font-size: 0.85rem; }</style>");
        out.println("</body>");
        out.println("</html>");
    }

    private void generarReportePendientes(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        List<Prestamo> prestamos = prestamoDAO.listarPorEstado("Pendiente");
        List<Libro> libros = libroDAO.listarTodos();
        List<Usuario> usuarios = usuarioDAO.listarTodos();

        out.println("<!DOCTYPE html>");
        out.println("<html lang='es'>");
        out.println("<head>");
        out.println("<meta charset='UTF-8'>");
        out.println("<title>Reporte de Solicitudes Pendientes</title>");
        out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css' rel='stylesheet'>");
        out.println("<style>@media print { .no-print { display: none; } }</style>");
        out.println("</head>");
        out.println("<body>");
        out.println("<div class='container mt-4'>");
        out.println("<div class='text-end no-print mb-3'>");
        out.println("<button onclick='window.print()' class='btn btn-primary'>Imprimir/Guardar PDF</button>");
        out.println("<a href='" + request.getContextPath() + "/reportes' class='btn btn-secondary'>Volver</a>");
        out.println("</div>");
        out.println("<h2 class='text-center mb-4'>BIBLIOTECA APEC</h2>");
        out.println("<h4 class='text-center mb-4'>Reporte de Solicitudes Pendientes</h4>");
        out.println("<p><strong>Fecha:</strong> " + new java.util.Date() + "</p>");
        out.println("<table class='table table-bordered table-sm' id='tablaReporte'>");
        out.println("<thead class='table-warning'>");
        out.println("<tr>");
        out.println("<th>ID</th>");
        out.println("<th>Usuario</th>");
        out.println("<th>Libro</th>");
        out.println("<th>Fecha Solicitud</th>");
        out.println("<th>Comentario</th>");
        out.println("</tr>");
        out.println("<tr class='filters-row no-print'>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar ID...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar usuario...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar libro...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar fecha...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar comentario...' oninput='filtrarTabla()'></th>");
        out.println("</tr>");
        out.println("</thead>");
        out.println("<tbody>");

        for (Prestamo prestamo : prestamos) {
            String nombreUsuario = obtenerNombreUsuario(prestamo.getUsuarioId(), usuarios);
            String nombreLibro = obtenerNombreLibro(prestamo.getLibroId(), libros);

            out.println("<tr>");
            out.println("<td>" + prestamo.getId() + "</td>");
            out.println("<td>" + nombreUsuario + "</td>");
            out.println("<td>" + nombreLibro + "</td>");
            out.println("<td>" + prestamo.getFechaPrestamo() + "</td>");
            out.println("<td>" + (prestamo.getComentario() != null ? prestamo.getComentario() : "-") + "</td>");
            out.println("</tr>");
        }

        out.println("</tbody>");
        out.println("</table>");
        out.println("<p class='mt-3'><strong>Total de solicitudes pendientes:</strong> " + prestamos.size() + "</p>");
        out.println("</div>");
        out.println("<script>");
        out.println("function filtrarTabla() {");
        out.println("  const tabla = document.getElementById('tablaReporte');");
        out.println("  const filasFiltros = tabla.querySelectorAll('.filters-row input');");
        out.println("  const filas = tabla.querySelectorAll('tbody tr');");
        out.println("  const filtros = Array.from(filasFiltros).map(input => input.value.toLowerCase());");
        out.println("  filas.forEach(fila => {");
        out.println("    const celdas = fila.querySelectorAll('td');");
        out.println("    let mostrar = true;");
        out.println("    filtros.forEach((filtro, index) => {");
        out.println("      if (filtro && celdas[index]) {");
        out.println("        const textoCelda = celdas[index].textContent.toLowerCase();");
        out.println("        if (!textoCelda.includes(filtro)) { mostrar = false; }");
        out.println("      }");
        out.println("    });");
        out.println("    fila.style.display = mostrar ? '' : 'none';");
        out.println("  });");
        out.println("}");
        out.println("</script>");
        out.println("<style>.filters-row th { padding: 0.5rem; background-color: #ffc107; } .filters-row input { font-size: 0.85rem; }</style>");
        out.println("</body>");
        out.println("</html>");
    }

    private void generarReporteActivos(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        List<Prestamo> prestamos = prestamoDAO.listarPorEstado("Aprobado");
        List<Libro> libros = libroDAO.listarTodos();
        List<Usuario> usuarios = usuarioDAO.listarTodos();

        out.println("<!DOCTYPE html>");
        out.println("<html lang='es'>");
        out.println("<head>");
        out.println("<meta charset='UTF-8'>");
        out.println("<title>Reporte de Prestamos Activos</title>");
        out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css' rel='stylesheet'>");
        out.println("<style>@media print { .no-print { display: none; } }</style>");
        out.println("</head>");
        out.println("<body>");
        out.println("<div class='container mt-4'>");
        out.println("<div class='text-end no-print mb-3'>");
        out.println("<button onclick='window.print()' class='btn btn-primary'>Imprimir/Guardar PDF</button>");
        out.println("<a href='" + request.getContextPath() + "/reportes' class='btn btn-secondary'>Volver</a>");
        out.println("</div>");
        out.println("<h2 class='text-center mb-4'>BIBLIOTECA APEC</h2>");
        out.println("<h4 class='text-center mb-4'>Reporte de Prestamos Activos</h4>");
        out.println("<h5 class='text-center text-danger'>Libros que deben ser devueltos</h5>");
        out.println("<p><strong>Fecha:</strong> " + new java.util.Date() + "</p>");
        out.println("<table class='table table-bordered table-sm' id='tablaReporte'>");
        out.println("<thead class='table-info'>");
        out.println("<tr>");
        out.println("<th>ID</th>");
        out.println("<th>Usuario</th>");
        out.println("<th>Libro</th>");
        out.println("<th>Fecha Prestamo</th>");
        out.println("<th>Fecha Limite</th>");
        out.println("</tr>");
        out.println("<tr class='filters-row no-print'>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("</tr>");
        out.println("</thead>");
        out.println("<tbody>");

        for (Prestamo prestamo : prestamos) {
            String nombreUsuario = obtenerNombreUsuario(prestamo.getUsuarioId(), usuarios);
            String nombreLibro = obtenerNombreLibro(prestamo.getLibroId(), libros);

            out.println("<tr>");
            out.println("<td>" + prestamo.getId() + "</td>");
            out.println("<td>" + nombreUsuario + "</td>");
            out.println("<td>" + nombreLibro + "</td>");
            out.println("<td>" + prestamo.getFechaPrestamo() + "</td>");
            out.println("<td>" + prestamo.getFechaDevolucion() + "</td>");
            out.println("</tr>");
        }

        out.println("</tbody>");
        out.println("</table>");
        out.println("<p class='mt-3'><strong>Total de prestamos activos:</strong> " + prestamos.size() + "</p>");
        out.println("</div>");
        out.println("<script>");
        out.println("function filtrarTabla() {");
        out.println("  const tabla = document.getElementById('tablaReporte');");
        out.println("  const filasFiltros = tabla.querySelectorAll('.filters-row input');");
        out.println("  const filas = tabla.querySelectorAll('tbody tr');");
        out.println("  const filtros = Array.from(filasFiltros).map(input => input.value.toLowerCase());");
        out.println("  filas.forEach(fila => {");
        out.println("    const celdas = fila.querySelectorAll('td');");
        out.println("    let mostrar = true;");
        out.println("    filtros.forEach((filtro, index) => {");
        out.println("      if (filtro && celdas[index]) {");
        out.println("        const textoCelda = celdas[index].textContent.toLowerCase();");
        out.println("        if (!textoCelda.includes(filtro)) { mostrar = false; }");
        out.println("      }");
        out.println("    });");
        out.println("    fila.style.display = mostrar ? '' : 'none';");
        out.println("  });");
        out.println("}");
        out.println("</script>");
        out.println("<style>.filters-row th { padding: 0.5rem; background-color: #17a2b8; } .filters-row input { font-size: 0.85rem; }</style>");
        out.println("</body>");
        out.println("</html>");
    }

    private void generarReporteDevueltos(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        List<Prestamo> prestamos = prestamoDAO.listarPorEstado("Devuelto");
        List<Libro> libros = libroDAO.listarTodos();
        List<Usuario> usuarios = usuarioDAO.listarTodos();

        out.println("<!DOCTYPE html>");
        out.println("<html lang='es'>");
        out.println("<head>");
        out.println("<meta charset='UTF-8'>");
        out.println("<title>Reporte de Devoluciones</title>");
        out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css' rel='stylesheet'>");
        out.println("<style>@media print { .no-print { display: none; } }</style>");
        out.println("</head>");
        out.println("<body>");
        out.println("<div class='container mt-4'>");
        out.println("<div class='text-end no-print mb-3'>");
        out.println("<button onclick='window.print()' class='btn btn-primary'>Imprimir/Guardar PDF</button>");
        out.println("<a href='" + request.getContextPath() + "/reportes' class='btn btn-secondary'>Volver</a>");
        out.println("</div>");
        out.println("<h2 class='text-center mb-4'>BIBLIOTECA APEC</h2>");
        out.println("<h4 class='text-center mb-4'>Reporte de Libros Devueltos</h4>");
        out.println("<p><strong>Fecha:</strong> " + new java.util.Date() + "</p>");
        out.println("<table class='table table-bordered table-sm' id='tablaReporte'>");
        out.println("<thead class='table-success'>");
        out.println("<tr>");
        out.println("<th>ID</th>");
        out.println("<th>Usuario</th>");
        out.println("<th>Libro</th>");
        out.println("<th>Fecha Prestamo</th>");
        out.println("<th>Fecha Limite</th>");
        out.println("<th>Fecha Devolucion</th>");
        out.println("<th>Dias Excedidos</th>");
        out.println("</tr>");
        out.println("<tr class='filters-row no-print'>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("</tr>");
        out.println("</thead>");
        out.println("<tbody>");

        for (Prestamo prestamo : prestamos) {
            String nombreUsuario = obtenerNombreUsuario(prestamo.getUsuarioId(), usuarios);
            String nombreLibro = obtenerNombreLibro(prestamo.getLibroId(), libros);

            out.println("<tr>");
            out.println("<td>" + prestamo.getId() + "</td>");
            out.println("<td>" + nombreUsuario + "</td>");
            out.println("<td>" + nombreLibro + "</td>");
            out.println("<td>" + prestamo.getFechaPrestamo() + "</td>");
            out.println("<td>" + prestamo.getFechaDevolucion() + "</td>");
            out.println("<td>" + prestamo.getFechaDevolucionReal() + "</td>");
            out.println("<td>" + prestamo.getDiasExcedidos() + "</td>");
            out.println("</tr>");
        }

        out.println("</tbody>");
        out.println("</table>");
        out.println("<p class='mt-3'><strong>Total de devoluciones:</strong> " + prestamos.size() + "</p>");
        out.println("</div>");
        out.println("<script>");
        out.println("function filtrarTabla() {");
        out.println("  const tabla = document.getElementById('tablaReporte');");
        out.println("  const filasFiltros = tabla.querySelectorAll('.filters-row input');");
        out.println("  const filas = tabla.querySelectorAll('tbody tr');");
        out.println("  const filtros = Array.from(filasFiltros).map(input => input.value.toLowerCase());");
        out.println("  filas.forEach(fila => {");
        out.println("    const celdas = fila.querySelectorAll('td');");
        out.println("    let mostrar = true;");
        out.println("    filtros.forEach((filtro, index) => {");
        out.println("      if (filtro && celdas[index]) {");
        out.println("        const textoCelda = celdas[index].textContent.toLowerCase();");
        out.println("        if (!textoCelda.includes(filtro)) { mostrar = false; }");
        out.println("      }");
        out.println("    });");
        out.println("    fila.style.display = mostrar ? '' : 'none';");
        out.println("  });");
        out.println("}");
        out.println("</script>");
        out.println("<style>.filters-row th { padding: 0.5rem; background-color: #28a745; } .filters-row input { font-size: 0.85rem; }</style>");
        out.println("</body>");
        out.println("</html>");
    }

    private void generarReporteMultas(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        List<Prestamo> prestamos = prestamoDAO.listarPorEstado("Devuelto");
        List<Libro> libros = libroDAO.listarTodos();
        List<Usuario> usuarios = usuarioDAO.listarTodos();

        double totalMultas = 0;

        out.println("<!DOCTYPE html>");
        out.println("<html lang='es'>");
        out.println("<head>");
        out.println("<meta charset='UTF-8'>");
        out.println("<title>Reporte de Multas</title>");
        out.println("<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css' rel='stylesheet'>");
        out.println("<style>@media print { .no-print { display: none; } }</style>");
        out.println("</head>");
        out.println("<body>");
        out.println("<div class='container mt-4'>");
        out.println("<div class='text-end no-print mb-3'>");
        out.println("<button onclick='window.print()' class='btn btn-primary'>Imprimir/Guardar PDF</button>");
        out.println("<a href='" + request.getContextPath() + "/reportes' class='btn btn-secondary'>Volver</a>");
        out.println("</div>");
        out.println("<h2 class='text-center mb-4'>BIBLIOTECA APEC</h2>");
        out.println("<h4 class='text-center mb-4'>Reporte de Multas por Retraso</h4>");
        out.println("<p><strong>Fecha:</strong> " + new java.util.Date() + "</p>");
        out.println("<table class='table table-bordered table-sm' id='tablaReporte'>");
        out.println("<thead class='table-danger'>");
        out.println("<tr>");
        out.println("<th>ID</th>");
        out.println("<th>Usuario</th>");
        out.println("<th>Libro</th>");
        out.println("<th>Dias Excedidos</th>");
        out.println("<th>Monto por Dia</th>");
        out.println("<th>Multa Total</th>");
        out.println("</tr>");
        out.println("<tr class='filters-row no-print'>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("<th><input type='text' class='form-control form-control-sm' placeholder='Buscar...' oninput='filtrarTabla()'></th>");
        out.println("</tr>");
        out.println("</thead>");
        out.println("<tbody>");

        for (Prestamo prestamo : prestamos) {
            if (prestamo.getDiasExcedidos() > 0) {
                String nombreUsuario = obtenerNombreUsuario(prestamo.getUsuarioId(), usuarios);
                String nombreLibro = obtenerNombreLibro(prestamo.getLibroId(), libros);
                double multa = prestamo.getDiasExcedidos() * prestamo.getMontoDia();
                totalMultas += multa;

                out.println("<tr>");
                out.println("<td>" + prestamo.getId() + "</td>");
                out.println("<td>" + nombreUsuario + "</td>");
                out.println("<td>" + nombreLibro + "</td>");
                out.println("<td>" + prestamo.getDiasExcedidos() + "</td>");
                out.println("<td>RD$ " + prestamo.getMontoDia() + "</td>");
                out.println("<td>RD$ " + multa + "</td>");
                out.println("</tr>");
            }
        }

        out.println("</tbody>");
        out.println("<tfoot>");
        out.println("<tr class='table-warning'>");
        out.println("<th colspan='5' class='text-end'>TOTAL DE MULTAS:</th>");
        out.println("<th>RD$ " + totalMultas + "</th>");
        out.println("</tr>");
        out.println("</tfoot>");
        out.println("</table>");
        out.println("</div>");
        out.println("<script>");
        out.println("function filtrarTabla() {");
        out.println("  const tabla = document.getElementById('tablaReporte');");
        out.println("  const filasFiltros = tabla.querySelectorAll('.filters-row input');");
        out.println("  const filas = tabla.querySelectorAll('tbody tr');");
        out.println("  const filtros = Array.from(filasFiltros).map(input => input.value.toLowerCase());");
        out.println("  filas.forEach(fila => {");
        out.println("    const celdas = fila.querySelectorAll('td');");
        out.println("    let mostrar = true;");
        out.println("    filtros.forEach((filtro, index) => {");
        out.println("      if (filtro && celdas[index]) {");
        out.println("        const textoCelda = celdas[index].textContent.toLowerCase();");
        out.println("        if (!textoCelda.includes(filtro)) { mostrar = false; }");
        out.println("      }");
        out.println("    });");
        out.println("    fila.style.display = mostrar ? '' : 'none';");
        out.println("  });");
        out.println("}");
        out.println("</script>");
        out.println("<style>.filters-row th { padding: 0.5rem; background-color: #dc3545; } .filters-row input { font-size: 0.85rem; }</style>");
        out.println("</body>");
        out.println("</html>");
    }

    private String obtenerNombreUsuario(int id, List<Usuario> usuarios) {
        for (Usuario usuario : usuarios) {
            if (usuario.getId() == id) {
                return usuario.getNombre();
            }
        }
        return "Desconocido";
    }

    private String obtenerNombreLibro(int id, List<Libro> libros) {
        for (Libro libro : libros) {
            if (libro.getId() == id) {
                return libro.getDescripcion();
            }
        }
        return "Desconocido";
    }
}
