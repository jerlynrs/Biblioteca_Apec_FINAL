package apec.biblioteca.dao;

import apec.biblioteca.model.Libro;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class LibroDAO {

    public boolean crear(Libro libro) {
        String sql = "INSERT INTO libros (descripcion, isbn, tipo_bibliografia_id, autor_id, editora_id, anio_publicacion, ciencia_id, idioma_id, estado) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, libro.getDescripcion());
            stmt.setString(2, libro.getIsbn());
            stmt.setInt(3, libro.getTipoBibliografiaId());
            stmt.setInt(4, libro.getAutorId());
            stmt.setInt(5, libro.getEditoraId());
            stmt.setInt(6, libro.getAnioPublicacion());
            stmt.setInt(7, libro.getCienciaId());
            stmt.setInt(8, libro.getIdiomaId());
            stmt.setBoolean(9, libro.isEstado());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Libro> listarTodos() {
        List<Libro> libros = new ArrayList<>();
        String sql = "SELECT * FROM libros ORDER BY id";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Libro libro = new Libro();
                libro.setId(rs.getInt("id"));
                libro.setDescripcion(rs.getString("descripcion"));
                libro.setIsbn(rs.getString("isbn"));
                libro.setTipoBibliografiaId(rs.getInt("tipo_bibliografia_id"));
                libro.setAutorId(rs.getInt("autor_id"));
                libro.setEditoraId(rs.getInt("editora_id"));
                libro.setAnioPublicacion(rs.getInt("anio_publicacion"));
                libro.setCienciaId(rs.getInt("ciencia_id"));
                libro.setIdiomaId(rs.getInt("idioma_id"));
                libro.setEstado(rs.getBoolean("estado"));
                libros.add(libro);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return libros;
    }

    public Libro obtenerPorId(int id) {
        String sql = "SELECT * FROM libros WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Libro libro = new Libro();
                libro.setId(rs.getInt("id"));
                libro.setDescripcion(rs.getString("descripcion"));
                libro.setIsbn(rs.getString("isbn"));
                libro.setTipoBibliografiaId(rs.getInt("tipo_bibliografia_id"));
                libro.setAutorId(rs.getInt("autor_id"));
                libro.setEditoraId(rs.getInt("editora_id"));
                libro.setAnioPublicacion(rs.getInt("anio_publicacion"));
                libro.setCienciaId(rs.getInt("ciencia_id"));
                libro.setIdiomaId(rs.getInt("idioma_id"));
                libro.setEstado(rs.getBoolean("estado"));
                return libro;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean actualizar(Libro libro) {
        String sql = "UPDATE libros SET descripcion = ?, isbn = ?, tipo_bibliografia_id = ?, autor_id = ?, editora_id = ?, anio_publicacion = ?, ciencia_id = ?, idioma_id = ?, estado = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, libro.getDescripcion());
            stmt.setString(2, libro.getIsbn());
            stmt.setInt(3, libro.getTipoBibliografiaId());
            stmt.setInt(4, libro.getAutorId());
            stmt.setInt(5, libro.getEditoraId());
            stmt.setInt(6, libro.getAnioPublicacion());
            stmt.setInt(7, libro.getCienciaId());
            stmt.setInt(8, libro.getIdiomaId());
            stmt.setBoolean(9, libro.isEstado());
            stmt.setInt(10, libro.getId());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean eliminar(int id) {
        String sql = "DELETE FROM libros WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Libro> buscarPorCiencia(int cienciaId) {
        List<Libro> libros = new ArrayList<>();
        String sql = "SELECT * FROM libros WHERE ciencia_id = ? AND estado = true ORDER BY descripcion";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, cienciaId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Libro libro = new Libro();
                libro.setId(rs.getInt("id"));
                libro.setDescripcion(rs.getString("descripcion"));
                libro.setIsbn(rs.getString("isbn"));
                libro.setTipoBibliografiaId(rs.getInt("tipo_bibliografia_id"));
                libro.setAutorId(rs.getInt("autor_id"));
                libro.setEditoraId(rs.getInt("editora_id"));
                libro.setAnioPublicacion(rs.getInt("anio_publicacion"));
                libro.setCienciaId(rs.getInt("ciencia_id"));
                libro.setIdiomaId(rs.getInt("idioma_id"));
                libro.setEstado(rs.getBoolean("estado"));
                libros.add(libro);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return libros;
    }

    public List<Libro> buscarPorIdioma(int idiomaId) {
        List<Libro> libros = new ArrayList<>();
        String sql = "SELECT * FROM libros WHERE idioma_id = ? AND estado = true ORDER BY descripcion";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, idiomaId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Libro libro = new Libro();
                libro.setId(rs.getInt("id"));
                libro.setDescripcion(rs.getString("descripcion"));
                libro.setIsbn(rs.getString("isbn"));
                libro.setTipoBibliografiaId(rs.getInt("tipo_bibliografia_id"));
                libro.setAutorId(rs.getInt("autor_id"));
                libro.setEditoraId(rs.getInt("editora_id"));
                libro.setAnioPublicacion(rs.getInt("anio_publicacion"));
                libro.setCienciaId(rs.getInt("ciencia_id"));
                libro.setIdiomaId(rs.getInt("idioma_id"));
                libro.setEstado(rs.getBoolean("estado"));
                libros.add(libro);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return libros;
    }
}
