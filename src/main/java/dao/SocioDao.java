package dao;

import modelo.Socio;
import util.ConexionDB;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class SocioDao {

    public boolean guardar(Socio socio) {
        String sql = "INSERT INTO socio (documento, nombres, apellidos, telefono, correo, fecha_nacimiento, activo) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, socio.getDocumento());
            ps.setString(2, socio.getNombres());
            ps.setString(3, socio.getApellidos());
            ps.setString(4, socio.getTelefono());
            ps.setString(5, socio.getCorreo());
            ps.setDate(6, Date.valueOf(socio.getFechaNacimiento()));
            ps.setBoolean(7, socio.isActivo());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error al guardar socio: " + e.getMessage());
            return false;
        }
    }

    public boolean actualizar(Socio socio) {
        String sql = "UPDATE socio SET documento = ?, nombres = ?, apellidos = ?, telefono = ?, correo = ?, fecha_nacimiento = ? WHERE id_socio = ?";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, socio.getDocumento());
            ps.setString(2, socio.getNombres());
            ps.setString(3, socio.getApellidos());
            ps.setString(4, socio.getTelefono());
            ps.setString(5, socio.getCorreo());
            ps.setDate(6, Date.valueOf(socio.getFechaNacimiento()));
            ps.setInt(7, socio.getIdSocio());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error al actualizar socio: " + e.getMessage());
            return false;
        }
    }

    public boolean inactivar(int idSocio) {
        String sql = "UPDATE socio SET activo = 0 WHERE id_socio = ?";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idSocio);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error al inactivar socio: " + e.getMessage());
            return false;
        }
    }

    public boolean existeDocumento(String documento, int idExcluir) {
        String sql = "SELECT COUNT(*) FROM socio WHERE documento = ? AND id_socio != ?";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, documento);
            ps.setInt(2, idExcluir);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            System.err.println("Error al verificar documento: " + e.getMessage());
        }
        return false;
    }

    public Socio obtenerPorId(int idSocio) {
        String sql = "SELECT * FROM socio WHERE id_socio = ?";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idSocio);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapResultSet(rs);
            }
        } catch (SQLException e) {
            System.err.println("Error al obtener socio por ID: " + e.getMessage());
        }
        return null;
    }

    public Socio obtenerPorDocumento(String documento) {
        String sql = "SELECT * FROM socio WHERE documento = ?";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, documento);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapResultSet(rs);
            }
        } catch (SQLException e) {
            System.err.println("Error al obtener socio por documento: " + e.getMessage());
        }
        return null;
    }

    public List<Socio> listarTodos() {
        List<Socio> lista = new ArrayList<>();
        String sql = "SELECT s.*, " +
                "m.fecha_fin, " +
                "CASE " +
                "  WHEN m.fecha_fin IS NULL THEN 'SIN MEMBRESÍA' " +
                "  WHEN m.fecha_fin < CAST(GETDATE() AS DATE) THEN 'VENCIDA' " +
                "  WHEN DATEDIFF(day, CAST(GETDATE() AS DATE), m.fecha_fin) <= 5 THEN 'POR VENCER' " +
                "  ELSE 'VIGENTE' " +
                "END AS estado_membresia, " +
                "DATEDIFF(day, CAST(GETDATE() AS DATE), m.fecha_fin) AS dias_restantes " +
                "FROM socio s " +
                "LEFT JOIN (" +
                "   SELECT m1.* FROM membresia m1 " +
                "   INNER JOIN (" +
                "       SELECT id_socio, MAX(id_membresia) as max_id FROM membresia GROUP BY id_socio" +
                "   ) max_m ON m1.id_membresia = max_m.max_id" +
                ") m ON s.id_socio = m.id_socio " +
                "ORDER BY s.id_socio DESC";

        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Socio s = mapResultSet(rs);
                s.setEstadoMembresia(rs.getString("estado_membresia"));
                Date fFin = rs.getDate("fecha_fin");
                if (fFin != null) {
                    s.setFechaFinMembresia(fFin.toLocalDate());
                }
                s.setDiasRestantesMembresia(rs.getLong("dias_restantes"));
                lista.add(s);
            }
        } catch (SQLException e) {
            System.err.println("Error al listar socios: " + e.getMessage());
        }
        return lista;
    }

    public List<Socio> buscar(String criterio) {
        List<Socio> lista = new ArrayList<>();
        String sql = "SELECT s.*, " +
                "m.fecha_fin, " +
                "CASE " +
                "  WHEN m.fecha_fin IS NULL THEN 'SIN MEMBRESÍA' " +
                "  WHEN m.fecha_fin < CAST(GETDATE() AS DATE) THEN 'VENCIDA' " +
                "  WHEN DATEDIFF(day, CAST(GETDATE() AS DATE), m.fecha_fin) <= 5 THEN 'POR VENCER' " +
                "  ELSE 'VIGENTE' " +
                "END AS estado_membresia, " +
                "DATEDIFF(day, CAST(GETDATE() AS DATE), m.fecha_fin) AS dias_restantes " +
                "FROM socio s " +
                "LEFT JOIN (" +
                "   SELECT m1.* FROM membresia m1 " +
                "   INNER JOIN (" +
                "       SELECT id_socio, MAX(id_membresia) as max_id FROM membresia GROUP BY id_socio" +
                "   ) max_m ON m1.id_membresia = max_m.max_id" +
                ") m ON s.id_socio = m.id_socio " +
                "WHERE s.documento LIKE ? OR s.apellidos LIKE ? OR s.nombres LIKE ? " +
                "ORDER BY s.id_socio DESC";

        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            String pat = "%" + criterio + "%";
            ps.setString(1, pat);
            ps.setString(2, pat);
            ps.setString(3, pat);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Socio s = mapResultSet(rs);
                s.setEstadoMembresia(rs.getString("estado_membresia"));
                Date fFin = rs.getDate("fecha_fin");
                if (fFin != null) {
                    s.setFechaFinMembresia(fFin.toLocalDate());
                }
                s.setDiasRestantesMembresia(rs.getLong("dias_restantes"));
                lista.add(s);
            }
        } catch (SQLException e) {
            System.err.println("Error al buscar socios: " + e.getMessage());
        }
        return lista;
    }

    private Socio mapResultSet(ResultSet rs) throws SQLException {
        Socio s = new Socio();
        s.setIdSocio(rs.getInt("id_socio"));
        s.setDocumento(rs.getString("documento"));
        s.setNombres(rs.getString("nombres"));
        s.setApellidos(rs.getString("apellidos"));
        s.setTelefono(rs.getString("telefono"));
        s.setCorreo(rs.getString("correo"));
        Date fn = rs.getDate("fecha_nacimiento");
        if (fn != null) {
            s.setFechaNacimiento(fn.toLocalDate());
        }
        s.setActivo(rs.getBoolean("activo"));
        return s;
    }
}
