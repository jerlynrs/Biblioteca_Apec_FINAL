package apec.biblioteca.controller;

import apec.biblioteca.dao.UsuarioDAO;
import apec.biblioteca.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UsuarioDAO usuarioDAO;

    @Override
    public void init() throws ServletException {
        usuarioDAO = new UsuarioDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/home.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String cedula = request.getParameter("cedula");
        String password = request.getParameter("password");

        if (cedula == null || cedula.isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("error", "Por favor ingrese cedula y contrasena");
            request.getRequestDispatcher("/home.jsp").forward(request, response);
            return;
        }

        Usuario usuario = usuarioDAO.login(cedula, password);

        if (usuario != null) {
            HttpSession session = request.getSession();
            session.setAttribute("usuario", usuario);
            session.setAttribute("rol", usuario.getRol());

            String rol = usuario.getRol();
            if ("Estudiante".equalsIgnoreCase(rol)) {
                response.sendRedirect(request.getContextPath() + "/dashboard-estudiante");
            } else if ("Maestro".equalsIgnoreCase(rol)) {
                response.sendRedirect(request.getContextPath() + "/dashboard-maestro");
            } else if ("Bibliotecario".equalsIgnoreCase(rol)) {
                response.sendRedirect(request.getContextPath() + "/dashboard-bibliotecario");
            } else {
                response.sendRedirect(request.getContextPath() + "/menu");
            }
        } else {
            request.setAttribute("error", "Cedula o contrasena incorrecta");
            request.getRequestDispatcher("/home.jsp").forward(request, response);
        }
    }
}
