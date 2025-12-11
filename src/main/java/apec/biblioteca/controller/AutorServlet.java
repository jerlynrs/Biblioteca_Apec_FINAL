package apec.biblioteca.controller;

import apec.biblioteca.dao.AutorDAO;
import apec.biblioteca.model.Autor;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/autores")
public class AutorServlet extends HttpServlet {

    private AutorDAO autorDAO;

    @Override
    public void init() throws ServletException {
        autorDAO = new AutorDAO();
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
                listarAutores(request, response);
                break;
            case "editar":
                mostrarFormularioEditar(request, response);
                break;
            case "eliminar":
                eliminarAutor(request, response);
                break;
            default:
                listarAutores(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("crear".equals(action)) {
            crearAutor(request, response);
        } else if ("actualizar".equals(action)) {
            actualizarAutor(request, response);
        }
    }

    private void listarAutores(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Autor> autores = autorDAO.listarTodos();
        request.setAttribute("autores", autores);
        request.getRequestDispatcher("/WEB-INF/views/autores.jsp").forward(request, response);
    }

    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Autor autor = autorDAO.obtenerPorId(id);
        List<Autor> autores = autorDAO.listarTodos();
        request.setAttribute("autor", autor);
        request.setAttribute("autores", autores);
        request.getRequestDispatcher("/WEB-INF/views/autores.jsp").forward(request, response);
    }

    private void crearAutor(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Autor autor = new Autor();
        autor.setNombre(request.getParameter("nombre"));
        autor.setPaisOrigen(request.getParameter("paisOrigen"));
        autor.setIdiomaNativo(request.getParameter("idiomaNativo"));
        autor.setEstado(true);

        boolean creado = autorDAO.crear(autor);

        if (creado) {
            request.setAttribute("exito", "Autor creado exitosamente");
        } else {
            request.setAttribute("error", "Error al crear autor");
        }
        listarAutores(request, response);
    }

    private void actualizarAutor(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Autor autor = new Autor();
        autor.setId(Integer.parseInt(request.getParameter("id")));
        autor.setNombre(request.getParameter("nombre"));
        autor.setPaisOrigen(request.getParameter("paisOrigen"));
        autor.setIdiomaNativo(request.getParameter("idiomaNativo"));
        autor.setEstado(Boolean.parseBoolean(request.getParameter("estado")));

        boolean actualizado = autorDAO.actualizar(autor);

        if (actualizado) {
            request.setAttribute("exito", "Autor actualizado exitosamente");
        } else {
            request.setAttribute("error", "Error al actualizar autor");
        }
        listarAutores(request, response);
    }

    private void eliminarAutor(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        boolean eliminado = autorDAO.eliminar(id);

        if (eliminado) {
            request.setAttribute("exito", "Autor eliminado exitosamente");
        } else {
            request.setAttribute("error", "Error al eliminar autor");
        }
        listarAutores(request, response);
    }
}
