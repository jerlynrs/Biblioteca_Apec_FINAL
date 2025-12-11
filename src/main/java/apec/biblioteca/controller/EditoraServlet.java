package apec.biblioteca.controller;

import apec.biblioteca.dao.EditoraDAO;
import apec.biblioteca.model.Editora;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/editoras")
public class EditoraServlet extends HttpServlet {

    private EditoraDAO editoraDAO;

    @Override
    public void init() throws ServletException {
        editoraDAO = new EditoraDAO();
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
                listarEditoras(request, response);
                break;
            case "editar":
                mostrarFormularioEditar(request, response);
                break;
            case "eliminar":
                eliminarEditora(request, response);
                break;
            default:
                listarEditoras(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("crear".equals(action)) {
            crearEditora(request, response);
        } else if ("actualizar".equals(action)) {
            actualizarEditora(request, response);
        }
    }

    private void listarEditoras(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Editora> editoras = editoraDAO.listarTodos();
        request.setAttribute("editoras", editoras);
        request.getRequestDispatcher("/WEB-INF/views/editoras.jsp").forward(request, response);
    }

    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Editora editora = editoraDAO.obtenerPorId(id);
        List<Editora> editoras = editoraDAO.listarTodos();
        request.setAttribute("editora", editora);
        request.setAttribute("editoras", editoras);
        request.getRequestDispatcher("/WEB-INF/views/editoras.jsp").forward(request, response);
    }

    private void crearEditora(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Editora editora = new Editora();
        editora.setDescripcion(request.getParameter("descripcion"));
        editora.setEstado(true);

        boolean creado = editoraDAO.crear(editora);

        if (creado) {
            request.setAttribute("exito", "Editora creada exitosamente");
        } else {
            request.setAttribute("error", "Error al crear editora");
        }
        listarEditoras(request, response);
    }

    private void actualizarEditora(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Editora editora = new Editora();
        editora.setId(Integer.parseInt(request.getParameter("id")));
        editora.setDescripcion(request.getParameter("descripcion"));
        editora.setEstado(Boolean.parseBoolean(request.getParameter("estado")));

        boolean actualizado = editoraDAO.actualizar(editora);

        if (actualizado) {
            request.setAttribute("exito", "Editora actualizada exitosamente");
        } else {
            request.setAttribute("error", "Error al actualizar editora");
        }
        listarEditoras(request, response);
    }

    private void eliminarEditora(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        boolean eliminado = editoraDAO.eliminar(id);

        if (eliminado) {
            request.setAttribute("exito", "Editora eliminada exitosamente");
        } else {
            request.setAttribute("error", "Error al eliminar editora");
        }
        listarEditoras(request, response);
    }
}
