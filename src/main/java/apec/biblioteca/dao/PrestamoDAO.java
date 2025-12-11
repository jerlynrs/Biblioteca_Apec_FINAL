package apec.biblioteca.dao;

import apec.biblioteca.model.Prestamo;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PrestamoDAO {

    public boolean crear(Prestamo prestamo) {
        String sql = "INSERT INTO prestamos (empleado_id, libro_id, usuario_id, fecha_prestamo, fecha_devolucion, fecha_devolucion_real, monto_dia, dias_excedidos, comentario, estado, estado_prestamo) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setObject(1, prestamo.getEmpleadoId() == 0 ? null : prestamo.getEmpleadoId(), Types.INTEGER);
            stmt.setInt(2, prestamo.getLibroId());
            stmt.setInt(3, prestamo.getUsuarioId());
            stmt.setDate(4, prestamo.getFechaPrestamo());
            stmt.setDate(5, prestamo.getFechaDevolucion());
            stmt.setDate(6, prestamo.getFechaDevolucionReal());
            stmt.setDouble(7, prestamo.getMontoDia());
            stmt.setInt(8, prestamo.getDiasExcedidos());
            stmt.setString(9, prestamo.getComentario());
            stmt.setBoolean(10, prestamo.isEstado());
            stmt.setString(11, prestamo.getEstadoPrestamo());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Prestamo> listarTodos() {
        List<Prestamo> prestamos = new ArrayList<>();
        String sql = "SELECT * FROM prestamos ORDER BY fecha_prestamo DESC";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Prestamo prestamo = mapResultSetToPrestamo(rs);
                prestamos.add(prestamo);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return prestamos;
    }

    public Prestamo obtenerPorId(int id) {
        String sql = "SELECT * FROM prestamos WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return mapResultSetToPrestamo(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean actualizar(Prestamo prestamo) {
        String sql = "UPDATE prestamos SET empleado_id = ?, libro_id = ?, usuario_id = ?, fecha_prestamo = ?, fecha_devolucion = ?, fecha_devolucion_real = ?, monto_dia = ?, dias_excedidos = ?, comentario = ?, estado = ?, estado_prestamo = ? WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setObject(1, prestamo.getEmpleadoId() == 0 ? null : prestamo.getEmpleadoId(), Types.INTEGER);
            stmt.setInt(2, prestamo.getLibroId());
            stmt.setInt(3, prestamo.getUsuarioId());
            stmt.setDate(4, prestamo.getFechaPrestamo());
            stmt.setDate(5, prestamo.getFechaDevolucion());
            stmt.setDate(6, prestamo.getFechaDevolucionReal());
            stmt.setDouble(7, prestamo.getMontoDia());
            stmt.setInt(8, prestamo.getDiasExcedidos());
            stmt.setString(9, prestamo.getComentario());
            stmt.setBoolean(10, prestamo.isEstado());
            stmt.setString(11, prestamo.getEstadoPrestamo());
            stmt.setInt(12, prestamo.getId());

            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean eliminar(int id) {
        String sql = "DELETE FROM prestamos WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Prestamo> buscarPorUsuario(int usuarioId) {
        List<Prestamo> prestamos = new ArrayList<>();
        String sql = "SELECT * FROM prestamos WHERE usuario_id = ? ORDER BY fecha_prestamo DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, usuarioId);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Prestamo prestamo = mapResultSetToPrestamo(rs);
                prestamos.add(prestamo);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return prestamos;
    }

    public List<Prestamo> buscarPorFecha(Date fecha) {
        List<Prestamo> prestamos = new ArrayList<>();
        String sql = "SELECT * FROM prestamos WHERE fecha_prestamo = ? ORDER BY id";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setDate(1, fecha);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                Prestamo prestamo = mapResultSetToPrestamo(rs);
                prestamos.add(prestamo);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return prestamos;
    }

    public boolean aprobarPrestamo(int id, int empleadoId) {
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            String sqlGetLibro = "SELECT libro_id FROM prestamos WHERE id = ?";
            PreparedStatement stmtGetLibro = conn.prepareStatement(sqlGetLibro);
            stmtGetLibro.setInt(1, id);
            ResultSet rs = stmtGetLibro.executeQuery();

            int libroId = 0;
            if (rs.next()) {
                libroId = rs.getInt("libro_id");
            }
            rs.close();
            stmtGetLibro.close();

            if (libroId == 0) {
                conn.rollback();
                return false;
            }

            String sqlUpdatePrestamo = "UPDATE prestamos SET estado_prestamo = 'Aprobado', empleado_id = ?, fecha_prestamo = CURRENT_DATE, fecha_devolucion = CURRENT_DATE + INTERVAL '15 days' WHERE id = ? AND estado_prestamo = 'Pendiente'";
            PreparedStatement stmtUpdatePrestamo = conn.prepareStatement(sqlUpdatePrestamo);
            stmtUpdatePrestamo.setInt(1, empleadoId);
            stmtUpdatePrestamo.setInt(2, id);
            int rowsUpdated = stmtUpdatePrestamo.executeUpdate();
            stmtUpdatePrestamo.close();

            if (rowsUpdated == 0) {
                conn.rollback();
                return false;
            }

            String sqlUpdateLibro = "UPDATE libros SET estado = false WHERE id = ?";
            PreparedStatement stmtUpdateLibro = conn.prepareStatement(sqlUpdateLibro);
            stmtUpdateLibro.setInt(1, libroId);
            stmtUpdateLibro.executeUpdate();
            stmtUpdateLibro.close();

            conn.commit();
            return true;
        } catch (SQLException e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            e.printStackTrace();
            return false;
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    public boolean rechazarPrestamo(int id) {
        String sql = "UPDATE prestamos SET estado_prestamo = 'Rechazado' WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean devolverLibro(int id, Date fechaDevolucionReal) {
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            String sqlGetLibro = "SELECT libro_id FROM prestamos WHERE id = ?";
            PreparedStatement stmtGetLibro = conn.prepareStatement(sqlGetLibro);
            stmtGetLibro.setInt(1, id);
            ResultSet rs = stmtGetLibro.executeQuery();

            int libroId = 0;
            if (rs.next()) {
                libroId = rs.getInt("libro_id");
            }
            rs.close();
            stmtGetLibro.close();

            if (libroId == 0) {
                conn.rollback();
                return false;
            }

            String sqlUpdatePrestamo = "UPDATE prestamos SET estado_prestamo = 'Devuelto', fecha_devolucion_real = ?, dias_excedidos = CASE WHEN ? > fecha_devolucion THEN (? - fecha_devolucion) ELSE 0 END WHERE id = ?";
            PreparedStatement stmtUpdatePrestamo = conn.prepareStatement(sqlUpdatePrestamo);
            stmtUpdatePrestamo.setDate(1, fechaDevolucionReal);
            stmtUpdatePrestamo.setDate(2, fechaDevolucionReal);
            stmtUpdatePrestamo.setDate(3, fechaDevolucionReal);
            stmtUpdatePrestamo.setInt(4, id);
            int rowsUpdated = stmtUpdatePrestamo.executeUpdate();
            stmtUpdatePrestamo.close();

            if (rowsUpdated == 0) {
                conn.rollback();
                return false;
            }

            String sqlUpdateLibro = "UPDATE libros SET estado = true WHERE id = ?";
            PreparedStatement stmtUpdateLibro = conn.prepareStatement(sqlUpdateLibro);
            stmtUpdateLibro.setInt(1, libroId);
            stmtUpdateLibro.executeUpdate();
            stmtUpdateLibro.close();

            conn.commit();
            return true;
        } catch (SQLException e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            e.printStackTrace();
            return false;
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    public List<Prestamo> listarPorEstado(String estadoPrestamo) {
        List<Prestamo> prestamos = new ArrayList<>();
        String sql = "SELECT * FROM prestamos WHERE estado_prestamo = ? ORDER BY fecha_prestamo DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, estadoPrestamo);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Prestamo prestamo = mapResultSetToPrestamo(rs);
                prestamos.add(prestamo);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return prestamos;
    }

    private Prestamo mapResultSetToPrestamo(ResultSet rs) throws SQLException {
        Prestamo prestamo = new Prestamo();
        prestamo.setId(rs.getInt("id"));
        prestamo.setEmpleadoId(rs.getInt("empleado_id"));
        prestamo.setLibroId(rs.getInt("libro_id"));
        prestamo.setUsuarioId(rs.getInt("usuario_id"));
        prestamo.setFechaPrestamo(rs.getDate("fecha_prestamo"));
        prestamo.setFechaDevolucion(rs.getDate("fecha_devolucion"));
        prestamo.setFechaDevolucionReal(rs.getDate("fecha_devolucion_real"));
        prestamo.setMontoDia(rs.getDouble("monto_dia"));
        prestamo.setDiasExcedidos(rs.getInt("dias_excedidos"));
        prestamo.setComentario(rs.getString("comentario"));
        prestamo.setEstado(rs.getBoolean("estado"));
        prestamo.setEstadoPrestamo(rs.getString("estado_prestamo"));
        return prestamo;
    }
}
