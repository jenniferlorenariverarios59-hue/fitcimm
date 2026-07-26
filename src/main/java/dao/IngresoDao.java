package dao;

import modelo.Ingreso;
import modelo.Socio;
import modelo.dto.IngresoDiaDTO;
import util.ConexionDB;

import java.sql.*;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;

public class IngresoDao {

    public boolean registrarIngreso(Ingreso ingreso) {
        String sql = "INSERT INTO ingreso (id_socio, fecha_ingreso, hora_ingreso) VALUES (?, ?, ?)";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, ingreso.getIdSocio());
            ps.setDate(2, Date.valueOf(ingreso.getFechaIngreso()));
            ps.setTime(3, Time.valueOf(ingreso.getHoraIngreso()));
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error al registrar ingreso: " + e.getMessage());
            return false;
        }
    }

    public boolean yaIngresoHoy(int idSocio, LocalDate fecha) {
        String sql = "SELECT COUNT(*) FROM ingreso WHERE id_socio = ? AND fecha_ingreso = ?";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idSocio);
            ps.setDate(2, Date.valueOf(fecha));
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            System.err.println("Error al verificar ingreso del día: " + e.getMessage());
        }
        return false;
    }

    // RF-14: Consultar los ingresos registrados en una fecha determinada
    public List<Ingreso> listarPorFecha(LocalDate fecha) {
        List<Ingreso> lista = new ArrayList<>();
        String sql = "SELECT i.*, CONCAT(s.nombres, ' ', s.apellidos) AS nombre_socio, s.documento AS doc_socio " +
                "FROM ingreso i " +
                "INNER JOIN socio s ON i.id_socio = s.id_socio " +
                "WHERE i.fecha_ingreso = ? " +
                "ORDER BY i.hora_ingreso DESC";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setDate(1, Date.valueOf(fecha));
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Ingreso ing = new Ingreso();
                ing.setIdIngreso(rs.getInt("id_ingreso"));
                ing.setIdSocio(rs.getInt("id_socio"));
                ing.setFechaIngreso(rs.getDate("fecha_ingreso").toLocalDate());
                ing.setHoraIngreso(rs.getTime("hora_ingreso").toLocalTime());
                ing.setNombreSocio(rs.getString("nombre_socio"));
                ing.setDocumentoSocio(rs.getString("doc_socio"));
                lista.add(ing);
            }
        } catch (SQLException e) {
            System.err.println("Error al listar ingresos por fecha: " + e.getMessage());
        }
        return lista;
    }

    // Consulta #4 de 6.1: Contar cuántos ingresos se registraron por día durante la última semana
    public List<IngresoDiaDTO> contarIngresosUltimaSemana() {
        List<IngresoDiaDTO> lista = new ArrayList<>();
        String sql = "SELECT fecha_ingreso, COUNT(*) AS cantidad " +
                "FROM ingreso " +
                "WHERE fecha_ingreso >= DATEADD(day, -7, CAST(GETDATE() AS DATE)) " +
                "GROUP BY fecha_ingreso " +
                "ORDER BY fecha_ingreso DESC";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                IngresoDiaDTO dto = new IngresoDiaDTO();
                dto.setFecha(rs.getDate("fecha_ingreso").toLocalDate());
                dto.setCantidadIngresos(rs.getInt("cantidad"));
                lista.add(dto);
            }
        } catch (SQLException e) {
            System.err.println("Error al contar ingresos de la última semana: " + e.getMessage());
        }
        return lista;
    }

    // Consulta #5 de 6.1: Encontrar los socios activos que nunca han registrado un ingreso
    public List<Socio> obtenerSociosActivosSinIngreso() {
        List<Socio> lista = new ArrayList<>();
        String sql = "SELECT s.* FROM socio s " +
                "LEFT JOIN ingreso i ON s.id_socio = i.id_socio " +
                "WHERE s.activo = 1 AND i.id_ingreso IS NULL " +
                "ORDER BY s.apellidos ASC, s.nombres ASC";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Socio s = new Socio();
                s.setIdSocio(rs.getInt("id_socio"));
                s.setDocumento(rs.getString("documento"));
                s.setNombres(rs.getString("nombres"));
                s.setApellidos(rs.getString("apellidos"));
                s.setTelefono(rs.getString("telefono"));
                s.setCorreo(rs.getString("correo"));
                Date fn = rs.getDate("fecha_nacimiento");
                if (fn != null) s.setFechaNacimiento(fn.toLocalDate());
                s.setActivo(rs.getBoolean("activo"));
                lista.add(s);
            }
        } catch (SQLException e) {
            System.err.println("Error al obtener socios activos sin ingreso: " + e.getMessage());
        }
        return lista;
    }
}
