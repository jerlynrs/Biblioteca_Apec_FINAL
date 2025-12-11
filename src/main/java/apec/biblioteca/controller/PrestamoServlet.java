package apec.biblioteca.controller;

import apec.biblioteca.dao.PrestamoDAO;
import apec.biblioteca.dao.LibroDAO;
import apec.biblioteca.dao.UsuarioDAO;
import apec.biblioteca.model.Prestamo;
import apec.biblioteca.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/prestamos")
public class PrestamoServlet extends HttpServlet {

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

        if (usuario == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");

        if (action == null) {
            action = "listar";
        }

        switch (action) {
            case "listar":
                if ("Bibliotecario".equals(usuario.getRol())) {
                    listarPrestamos(request, response, usuario);
                } else {
                    listarMisPrestamos(request, response, usuario);
                }
                break;
            case "aprobar":
                if ("Bibliotecario".equals(usuario.getRol())) {
                    aprobarPrestamo(request, response, usuario);
                }
                break;
            case "rechazar":
                if ("Bibliotecario".equals(usuario.getRol())) {
                    rechazarPrestamo(request, response);
                }
                break;
            case "devolver":
                if ("Bibliotecario".equals(usuario.getRol())) {
                    devolverLibro(request, response);
                }
                break;
            case "eliminar":
                if ("Bibliotecario".equals(usuario.getRol())) {
                    eliminarPrestamo(request, response);
                }
                break;
            default:
                if ("Bibliotecario".equals(usuario.getRol())) {
                    listarPrestamos(request, response, usuario);
                } else {
                    listarMisPrestamos(request, response, usuario);
                }
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");

        if (usuario == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String action = request.getParameter("action");

        if ("solicitar".equals(action)) {
            solicitarPrestamo(request, response, usuario);
        } else if ("crear".equals(action) && "Bibliotecario".equals(usuario.getRol())) {
            crearPrestamo(request, response, usuario);
        }
    }

    private void listarPrestamos(HttpServletRequest request, HttpServletResponse response, Usuario usuario)
            throws ServletException, IOException {
        List<Prestamo> prestamos = prestamoDAO.listarTodos();
        request.setAttribute("prestamos", prestamos);
        request.setAttribute("libros", libroDAO.listarTodos());
        request.setAttribute("usuarios", usuarioDAO.listarTodos());
        request.getRequestDispatcher("/WEB-INF/views/prestamos.jsp").forward(request, response);
    }

    private void listarMisPrestamos(HttpServletRequest request, HttpServletResponse response, Usuario usuario)
            throws ServletException, IOException {
        List<Prestamo> prestamos = prestamoDAO.buscarPorUsuario(usuario.getId());
        request.setAttribute("prestamos", prestamos);
        request.setAttribute("libros", libroDAO.listarTodos());
        request.getRequestDispatcher("/WEB-INF/views/mis_prestamos.jsp").forward(request, response);
    }

    private void solicitarPrestamo(HttpServletRequest request, HttpServletResponse response, Usuario usuario)
            throws ServletException, IOException {

        Prestamo prestamo = new Prestamo();
        prestamo.setLibroId(Integer.parseInt(request.getParameter("libroId")));
        prestamo.setUsuarioId(usuario.getId());
        prestamo.setFechaPrestamo(Date.valueOf(LocalDate.now()));

        LocalDate fechaDevolucion = LocalDate.now().plusDays(14);
        prestamo.setFechaDevolucion(Date.valueOf(fechaDevolucion));

        prestamo.setMontoDia(50.0);
        prestamo.setDiasExcedidos(0);
        prestamo.setComentario(request.getParameter("comentario"));
        prestamo.setEstado(true);
        prestamo.setEstadoPrestamo("Pendiente");

        boolean creado = prestamoDAO.crear(prestamo);

        if (creado) {
            request.setAttribute("exito", "Solicitud de prestamo enviada. Espere aprobacion del bibliotecario.");
        } else {
            request.setAttribute("error", "Error al enviar solicitud de prestamo");
        }
        listarMisPrestamos(request, response, usuario);
    }

    private void crearPrestamo(HttpServletRequest request, HttpServletResponse response, Usuario usuario)
            throws ServletException, IOException {

        Prestamo prestamo = new Prestamo();
        prestamo.setLibroId(Integer.parseInt(request.getParameter("libroId")));
        prestamo.setUsuarioId(Integer.parseInt(request.getParameter("usuarioId")));
        prestamo.setFechaPrestamo(Date.valueOf(request.getParameter("fechaPrestamo")));
        prestamo.setFechaDevolucion(Date.valueOf(request.getParameter("fechaDevolucion")));
        prestamo.setMontoDia(Double.parseDouble(request.getParameter("montoDia")));
        prestamo.setDiasExcedidos(0);
        prestamo.setComentario(request.getParameter("comentario"));
        prestamo.setEstado(true);
        prestamo.setEstadoPrestamo("Aprobado");
        prestamo.setEmpleadoId(usuario.getId());

        boolean creado = prestamoDAO.crear(prestamo);

        if (creado) {
            request.setAttribute("exito", "Prestamo creado exitosamente");
        } else {
            request.setAttribute("error", "Error al crear prestamo");
        }
        listarPrestamos(request, response, usuario);
    }

    private void aprobarPrestamo(HttpServletRequest request, HttpServletResponse response, Usuario usuario)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        boolean aprobado = prestamoDAO.aprobarPrestamo(id, 1);

        if (aprobado) {
            request.setAttribute("exito", "Prestamo aprobado exitosamente");
        } else {
            request.setAttribute("error", "Error al aprobar prestamo. Verifique que el prestamo este en estado Pendiente.");
        }
        listarPrestamos(request, response, usuario);
    }

    private void rechazarPrestamo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        boolean rechazado = prestamoDAO.rechazarPrestamo(id);

        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");

        if (rechazado) {
            request.setAttribute("exito", "Prestamo rechazado");
        } else {
            request.setAttribute("error", "Error al rechazar prestamo");
        }
        listarPrestamos(request, response, usuario);
    }

    private void devolverLibro(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Date fechaDevolucionReal = Date.valueOf(LocalDate.now());
        boolean devuelto = prestamoDAO.devolverLibro(id, fechaDevolucionReal);

        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");

        if (devuelto) {
            request.setAttribute("exito", "Libro devuelto exitosamente");
        } else {
            request.setAttribute("error", "Error al registrar devolucion");
        }
        listarPrestamos(request, response, usuario);
    }

    private void eliminarPrestamo(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        boolean eliminado = prestamoDAO.eliminar(id);

        HttpSession session = request.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");

        if (eliminado) {
            request.setAttribute("exito", "Prestamo eliminado exitosamente");
        } else {
            request.setAttribute("error", "Error al eliminar prestamo");
        }
        listarPrestamos(request, response, usuario);
    }
}
