package apec.biblioteca.dao;

import apec.biblioteca.model.Autor;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class AutorDAO {

    public boolean crear(Autor autor) {
        String sql = "INSERT INTO autores (nombre, pais_origen, idioma_nativo, estado) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, autor.getNombre());
            stmt.setString(2, autor.getPaisOrigen());
            stmt.setString(3, autor.getIdiomaNativo());
            stmt.setBoolean(4, autor.isEstado());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Autor> listarTodos() {
        List<Autor> autores = new ArrayList<>();
        String sql = "SELECT * FROM autores ORDER BY id";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Autor autor = new Autor();
                autor.setId(rs.getInt("id"));
                autor.setNombre(rs.getString("nombre"));
                autor.setPaisOrigen(rs.getString("pais_origen"));
                autor.setIdiomaNativo(rs.getString("idioma_nativo"));
                autor.setEstado(rs.getBoolean("estado"));
                autores.add(autor);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return autores;
    }

    public Autor obtenerPorId(int id) {
        String sql = "SELECT * FROM autores WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Autor autor = new Autor();
                autor.setId(rs.getInt("id"));
                autor.setNombre(rs.getString("nombre"));
                autor.setPaisOrigen(rs.getString("pais_origen"));
                autor.setIdiomaNativo(rs.getString("idioma_nativo"));
                autor.setEstado(rs.getBoolean("estado"));
                return autor;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean actualizar(Autor autor) {
        String sql = "UPDATE autores SET nombre = ?, pais_origen = ?, idioma_nativo = ?, estado = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, autor.getNombre());
            stmt.setString(2, autor.getPaisOrigen());
            stmt.setString(3, autor.getIdiomaNativo());
            stmt.setBoolean(4, autor.isEstado());
            stmt.setInt(5, autor.getId());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean eliminar(int id) {
        String sql = "DELETE FROM autores WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
