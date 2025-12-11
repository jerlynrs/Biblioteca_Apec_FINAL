package apec.biblioteca.controller;

import apec.biblioteca.dao.IdiomaDAO;
import apec.biblioteca.model.Idioma;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/idiomas")
public class IdiomaServlet extends HttpServlet {

    private IdiomaDAO idiomaDAO;

    @Override
    public void init() throws ServletException {
        idiomaDAO = new IdiomaDAO();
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
                listarIdiomas(request, response);
                break;
            case "editar":
                mostrarFormularioEditar(request, response);
                break;
            case "eliminar":
                eliminarIdioma(request, response);
                break;
            default:
                listarIdiomas(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("crear".equals(action)) {
            crearIdioma(request, response);
        } else if ("actualizar".equals(action)) {
            actualizarIdioma(request, response);
        }
    }

    private void listarIdiomas(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Idioma> idiomas = idiomaDAO.listarTodos();
        request.setAttribute("idiomas", idiomas);
        request.getRequestDispatcher("/WEB-INF/views/idiomas.jsp").forward(request, response);
    }

    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Idioma idioma = idiomaDAO.obtenerPorId(id);
        List<Idioma> idiomas = idiomaDAO.listarTodos();
        request.setAttribute("idioma", idioma);
        request.setAttribute("idiomas", idiomas);
        request.getRequestDispatcher("/WEB-INF/views/idiomas.jsp").forward(request, response);
    }

    private void crearIdioma(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Idioma idioma = new Idioma();
        idioma.setDescripcion(request.getParameter("descripcion"));
        idioma.setEstado(true);

        boolean creado = idiomaDAO.crear(idioma);

        if (creado) {
            request.setAttribute("exito", "Idioma creado exitosamente");
        } else {
            request.setAttribute("error", "Error al crear idioma");
        }
        listarIdiomas(request, response);
    }

    private void actualizarIdioma(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Idioma idioma = new Idioma();
        idioma.setId(Integer.parseInt(request.getParameter("id")));
        idioma.setDescripcion(request.getParameter("descripcion"));
        idioma.setEstado(Boolean.parseBoolean(request.getParameter("estado")));

        boolean actualizado = idiomaDAO.actualizar(idioma);

        if (actualizado) {
            request.setAttribute("exito", "Idioma actualizado exitosamente");
        } else {
            request.setAttribute("error", "Error al actualizar idioma");
        }
        listarIdiomas(request, response);
    }

    private void eliminarIdioma(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        boolean eliminado = idiomaDAO.eliminar(id);

        if (eliminado) {
            request.setAttribute("exito", "Idioma eliminado exitosamente");
        } else {
            request.setAttribute("error", "Error al eliminar idioma");
        }
        listarIdiomas(request, response);
    }
}
