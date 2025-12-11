package apec.biblioteca.controller;

import apec.biblioteca.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet({"/dashboard-estudiante", "/dashboard-maestro", "/dashboard-bibliotecario", "/menu"})
public class DashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("usuario") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        Usuario usuario = (Usuario) session.getAttribute("usuario");
        String path = request.getServletPath();

        switch (path) {
            case "/dashboard-estudiante":
                if (!"Estudiante".equalsIgnoreCase(usuario.getRol())) {
                    response.sendRedirect(request.getContextPath() + "/login");
                    return;
                }
                request.getRequestDispatcher("/WEB-INF/views/dashboard_estudiante.jsp").forward(request, response);
                break;

            case "/dashboard-maestro":
                if (!"Maestro".equalsIgnoreCase(usuario.getRol())) {
                    response.sendRedirect(request.getContextPath() + "/login");
                    return;
                }
                request.getRequestDispatcher("/WEB-INF/views/dashboard_maestro.jsp").forward(request, response);
                break;

            case "/dashboard-bibliotecario":
                if (!"Bibliotecario".equalsIgnoreCase(usuario.getRol())) {
                    response.sendRedirect(request.getContextPath() + "/login");
                    return;
                }
                request.getRequestDispatcher("/WEB-INF/views/dashboard_bibliotecario.jsp").forward(request, response);
                break;

            case "/menu":
                request.getRequestDispatcher("/WEB-INF/views/menu.jsp").forward(request, response);
                break;

            default:
                response.sendRedirect(request.getContextPath() + "/login");
                break;
        }
    }
}
