package apec.biblioteca.dao;

import apec.biblioteca.model.Idioma;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class IdiomaDAO {

    public boolean crear(Idioma idioma) {
        String sql = "INSERT INTO idiomas (descripcion, estado) VALUES (?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, idioma.getDescripcion());
            stmt.setBoolean(2, idioma.isEstado());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Idioma> listarTodos() {
        List<Idioma> idiomas = new ArrayList<>();
        String sql = "SELECT * FROM idiomas ORDER BY id";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Idioma idioma = new Idioma();
                idioma.setId(rs.getInt("id"));
                idioma.setDescripcion(rs.getString("descripcion"));
                idioma.setEstado(rs.getBoolean("estado"));
                idiomas.add(idioma);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return idiomas;
    }

    public Idioma obtenerPorId(int id) {
        String sql = "SELECT * FROM idiomas WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Idioma idioma = new Idioma();
                idioma.setId(rs.getInt("id"));
                idioma.setDescripcion(rs.getString("descripcion"));
                idioma.setEstado(rs.getBoolean("estado"));
                return idioma;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean actualizar(Idioma idioma) {
        String sql = "UPDATE idiomas SET descripcion = ?, estado = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, idioma.getDescripcion());
            stmt.setBoolean(2, idioma.isEstado());
            stmt.setInt(3, idioma.getId());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean eliminar(int id) {
        String sql = "DELETE FROM idiomas WHERE id = ?";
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
