package apec.biblioteca.controller;

import apec.biblioteca.dao.UsuarioDAO;
import apec.biblioteca.model.Usuario;
import apec.biblioteca.util.CedulaValidator;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.mindrot.jbcrypt.BCrypt;

import java.io.IOException;
import java.util.List;

@WebServlet("/usuarios")
public class UsuarioServlet extends HttpServlet {

    private UsuarioDAO usuarioDAO;

    @Override
    public void init() throws ServletException {
        usuarioDAO = new UsuarioDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            action = "listar";
        }

        switch (action) {
            case "listar":
                listarUsuarios(request, response);
                break;
            case "editar":
                mostrarFormularioEditar(request, response);
                break;
            case "eliminar":
                eliminarUsuario(request, response);
                break;
            default:
                listarUsuarios(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("crear".equals(action)) {
            crearUsuario(request, response);
        } else if ("actualizar".equals(action)) {
            actualizarUsuario(request, response);
        }
    }

    private void listarUsuarios(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Usuario> usuarios = usuarioDAO.listarTodos();
        request.setAttribute("usuarios", usuarios);
        request.getRequestDispatcher("/WEB-INF/views/usuarios.jsp").forward(request, response);
    }

    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Usuario usuario = usuarioDAO.obtenerPorId(id);
        List<Usuario> usuarios = usuarioDAO.listarTodos();
        request.setAttribute("usuario", usuario);
        request.setAttribute("usuarios", usuarios);
        request.getRequestDispatcher("/WEB-INF/views/usuarios.jsp").forward(request, response);
    }

    private void crearUsuario(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String nombre = request.getParameter("nombre");
        String cedula = request.getParameter("cedula");
        String carnet = request.getParameter("carnet");
        String tipopersona = request.getParameter("tipopersona");
        String rol = request.getParameter("rol");
        String password = request.getParameter("password");

        if (!CedulaValidator.validarCedula(cedula)) {
            request.setAttribute("error", "Cedula invalida");
            listarUsuarios(request, response);
            return;
        }

        if (usuarioDAO.existeCedula(cedula)) {
            request.setAttribute("error", "La cedula ya existe");
            listarUsuarios(request, response);
            return;
        }

        Usuario usuario = new Usuario();
        usuario.setNombre(nombre);
        usuario.setCedula(cedula);
        usuario.setCarnet(carnet);
        usuario.setTipopersona(tipopersona);
        usuario.setRol(rol);
        usuario.setEstado(true);
        usuario.setPasswordHash(BCrypt.hashpw(password, BCrypt.gensalt()));

        boolean creado = usuarioDAO.registrar(usuario);

        if (creado) {
            request.setAttribute("exito", "Usuario creado exitosamente");
        } else {
            request.setAttribute("error", "Error al crear usuario");
        }
        listarUsuarios(request, response);
    }

    private void actualizarUsuario(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Usuario usuario = new Usuario();
        usuario.setId(Integer.parseInt(request.getParameter("id")));
        usuario.setNombre(request.getParameter("nombre"));
        usuario.setCedula(request.getParameter("cedula"));
        usuario.setCarnet(request.getParameter("carnet"));
        usuario.setTipopersona(request.getParameter("tipopersona"));
        usuario.setRol(request.getParameter("rol"));
        usuario.setEstado(Boolean.parseBoolean(request.getParameter("estado")));

        boolean actualizado = usuarioDAO.actualizar(usuario);

        if (actualizado) {
            request.setAttribute("exito", "Usuario actualizado exitosamente");
        } else {
            request.setAttribute("error", "Error al actualizar usuario");
        }
        listarUsuarios(request, response);
    }

    private void eliminarUsuario(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        boolean eliminado = usuarioDAO.eliminar(id);

        if (eliminado) {
            request.setAttribute("exito", "Usuario eliminado exitosamente");
        } else {
            request.setAttribute("error", "Error al eliminar usuario");
        }
        listarUsuarios(request, response);
    }
}
