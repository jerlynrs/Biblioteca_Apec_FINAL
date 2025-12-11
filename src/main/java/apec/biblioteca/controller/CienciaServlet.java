package apec.biblioteca.controller;

import apec.biblioteca.dao.CienciaDAO;
import apec.biblioteca.model.Ciencia;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/ciencias")
public class CienciaServlet extends HttpServlet {

    private CienciaDAO cienciaDAO;

    @Override
    public void init() throws ServletException {
        cienciaDAO = new CienciaDAO();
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
                listarCiencias(request, response);
                break;
            case "editar":
                mostrarFormularioEditar(request, response);
                break;
            case "eliminar":
                eliminarCiencia(request, response);
                break;
            default:
                listarCiencias(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("crear".equals(action)) {
            crearCiencia(request, response);
        } else if ("actualizar".equals(action)) {
            actualizarCiencia(request, response);
        }
    }

    private void listarCiencias(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Ciencia> ciencias = cienciaDAO.listarTodos();
        request.setAttribute("ciencias", ciencias);
        request.getRequestDispatcher("/WEB-INF/views/ciencias.jsp").forward(request, response);
    }

    private void mostrarFormularioEditar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Ciencia ciencia = cienciaDAO.obtenerPorId(id);
        List<Ciencia> ciencias = cienciaDAO.listarTodos();
        request.setAttribute("ciencia", ciencia);
        request.setAttribute("ciencias", ciencias);
        request.getRequestDispatcher("/WEB-INF/views/ciencias.jsp").forward(request, response);
    }

    private void crearCiencia(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Ciencia ciencia = new Ciencia();
        ciencia.setNombre(request.getParameter("nombre"));
        ciencia.setEstado(true);

        boolean creado = cienciaDAO.crear(ciencia);

        if (creado) {
            request.setAttribute("exito", "Ciencia creada exitosamente");
        } else {
            request.setAttribute("error", "Error al crear ciencia");
        }
        listarCiencias(request, response);
    }

    private void actualizarCiencia(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Ciencia ciencia = new Ciencia();
        ciencia.setId(Integer.parseInt(request.getParameter("id")));
        ciencia.setNombre(request.getParameter("nombre"));
        ciencia.setEstado(Boolean.parseBoolean(request.getParameter("estado")));

        boolean actualizado = cienciaDAO.actualizar(ciencia);

        if (actualizado) {
            request.setAttribute("exito", "Ciencia actualizada exitosamente");
        } else {
            request.setAttribute("error", "Error al actualizar ciencia");
        }
        listarCiencias(request, response);
    }

    private void eliminarCiencia(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        boolean eliminado = cienciaDAO.eliminar(id);

        if (eliminado) {
            request.setAttribute("exito", "Ciencia eliminada exitosamente");
        } else {
            request.setAttribute("error", "Error al eliminar ciencia");
        }
        listarCiencias(request, response);
    }
}
