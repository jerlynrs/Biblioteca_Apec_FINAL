package apec.biblioteca.dao;

import apec.biblioteca.model.Ciencia;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CienciaDAO {

    public boolean crear(Ciencia ciencia) {
        String sql = "INSERT INTO ciencias (nombre, estado) VALUES (?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, ciencia.getNombre());
            stmt.setBoolean(2, ciencia.isEstado());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Ciencia> listarTodos() {
        List<Ciencia> ciencias = new ArrayList<>();
        String sql = "SELECT * FROM ciencias ORDER BY id";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Ciencia ciencia = new Ciencia();
                ciencia.setId(rs.getInt("id"));
                ciencia.setNombre(rs.getString("nombre"));
                ciencia.setEstado(rs.getBoolean("estado"));
                ciencias.add(ciencia);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return ciencias;
    }

    public Ciencia obtenerPorId(int id) {
        String sql = "SELECT * FROM ciencias WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Ciencia ciencia = new Ciencia();
                ciencia.setId(rs.getInt("id"));
                ciencia.setNombre(rs.getString("nombre"));
                ciencia.setEstado(rs.getBoolean("estado"));
                return ciencia;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean actualizar(Ciencia ciencia) {
        String sql = "UPDATE ciencias SET nombre = ?, estado = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, ciencia.getNombre());
            stmt.setBoolean(2, ciencia.isEstado());
            stmt.setInt(3, ciencia.getId());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean eliminar(int id) {
        String sql = "DELETE FROM ciencias WHERE id = ?";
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
