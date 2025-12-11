package apec.biblioteca.dao;

import apec.biblioteca.model.Editora;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EditoraDAO {

    public boolean crear(Editora editora) {
        String sql = "INSERT INTO editoras (descripcion, estado) VALUES (?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, editora.getDescripcion());
            stmt.setBoolean(2, editora.isEstado());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Editora> listarTodos() {
        List<Editora> editoras = new ArrayList<>();
        String sql = "SELECT * FROM editoras ORDER BY id";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Editora editora = new Editora();
                editora.setId(rs.getInt("id"));
                editora.setDescripcion(rs.getString("descripcion"));
                editora.setEstado(rs.getBoolean("estado"));
                editoras.add(editora);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return editoras;
    }

    public Editora obtenerPorId(int id) {
        String sql = "SELECT * FROM editoras WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Editora editora = new Editora();
                editora.setId(rs.getInt("id"));
                editora.setDescripcion(rs.getString("descripcion"));
                editora.setEstado(rs.getBoolean("estado"));
                return editora;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean actualizar(Editora editora) {
        String sql = "UPDATE editoras SET descripcion = ?, estado = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, editora.getDescripcion());
            stmt.setBoolean(2, editora.isEstado());
            stmt.setInt(3, editora.getId());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean eliminar(int id) {
        String sql = "DELETE FROM editoras WHERE id = ?";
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
