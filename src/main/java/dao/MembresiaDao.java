package dao;

import modelo.Membresia;
import util.ConexionDB;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class MembresiaDao {

    public boolean guardar(Membresia m) {
        String sql = "INSERT INTO membresia (id_socio, id_plan, fecha_inicio, fecha_fin, valor_pagado) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, m.getIdSocio());
            ps.setInt(2, m.getIdPlan());
            ps.setDate(3, Date.valueOf(m.getFechaInicio()));
            ps.setDate(4, Date.valueOf(m.getFechaFin()));
            ps.setDouble(5, m.getValorPagado());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error al guardar membresía: " + e.getMessage());
            return false;
        }
    }

    public Membresia obtenerUltimaMembresiaSocio(int idSocio) {
        String sql = "SELECT TOP 1 m.*, p.nombre as nombre_plan, CONCAT(s.nombres, ' ', s.apellidos) as nombre_socio, s.documento as doc_socio " +
                "FROM membresia m " +
                "INNER JOIN plann p ON m.id_plan = p.id_plan " +
                "INNER JOIN socio s ON m.id_socio = s.id_socio " +
                "WHERE m.id_socio = ? " +
                "ORDER BY m.fecha_fin DESC, m.id_membresia DESC";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idSocio);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapResultSet(rs);
            }
        } catch (SQLException e) {
            System.err.println("Error al obtener última membresía del socio: " + e.getMessage());
        }
        return null;
    }

    public Membresia obtenerMembresiaVigenteSocio(int idSocio) {
        String sql = "SELECT TOP 1 m.*, p.nombre as nombre_plan, CONCAT(s.nombres, ' ', s.apellidos) as nombre_socio, s.documento as doc_socio " +
                "FROM membresia m " +
                "INNER JOIN plann p ON m.id_plan = p.id_plan " +
                "INNER JOIN socio s ON m.id_socio = s.id_socio " +
                "WHERE m.id_socio = ? AND m.fecha_fin >= CAST(GETDATE() AS DATE) " +
                "ORDER BY m.fecha_fin DESC, m.id_membresia DESC";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idSocio);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapResultSet(rs);
            }
        } catch (SQLException e) {
            System.err.println("Error al obtener membresía vigente: " + e.getMessage());
        }
        return null;
    }

    public List<Membresia> listarPorSocio(int idSocio) {
        List<Membresia> lista = new ArrayList<>();
        String sql = "SELECT m.*, p.nombre as nombre_plan, CONCAT(s.nombres, ' ', s.apellidos) as nombre_socio, s.documento as doc_socio " +
                "FROM membresia m " +
                "INNER JOIN plann p ON m.id_plan = p.id_plan " +
                "INNER JOIN socio s ON m.id_socio = s.id_socio " +
                "WHERE m.id_socio = ? " +
                "ORDER BY m.fecha_inicio DESC";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idSocio);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                lista.add(mapResultSet(rs));
            }
        } catch (SQLException e) {
            System.err.println("Error al listar membresías del socio: " + e.getMessage());
        }
        return lista;
    }

    // RF-11 / Consulta #3 de 6.1: Identificar los socios cuya membresía vence dentro de los próximos 5 días
    public List<Membresia> listarProximasAVencer(int dias) {
        List<Membresia> lista = new ArrayList<>();
        String sql = "SELECT m.*, p.nombre as nombre_plan, CONCAT(s.nombres, ' ', s.apellidos) as nombre_socio, s.documento as doc_socio " +
                "FROM membresia m " +
                "INNER JOIN plann p ON m.id_plan = p.id_plan " +
                "INNER JOIN socio s ON m.id_socio = s.id_socio " +
                "INNER JOIN (" +
                "   SELECT id_socio, MAX(id_membresia) as max_id FROM membresia GROUP BY id_socio" +
                ") ult ON m.id_membresia = ult.max_id " +
                "WHERE s.activo = 1 " +
                "  AND m.fecha_fin >= CAST(GETDATE() AS DATE) " +
                "  AND DATEDIFF(day, CAST(GETDATE() AS DATE), m.fecha_fin) >= 0 " +
                "  AND DATEDIFF(day, CAST(GETDATE() AS DATE), m.fecha_fin) <= ? " +
                "ORDER BY m.fecha_fin ASC";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, dias);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                lista.add(mapResultSet(rs));
            }
        } catch (SQLException e) {
            System.err.println("Error al listar membresías próximas a vencer: " + e.getMessage());
        }
        return lista;
    }












    // RF-15: Reporte de socios activos con membresía vigente
    public List<Membresia> listarSociosActivosVigentes() {
        List<Membresia> lista = new ArrayList<>();
        String sql = "SELECT m.*, p.nombre as nombre_plan, CONCAT(s.nombres, ' ', s.apellidos) as nombre_socio, s.documento as doc_socio " +
                "FROM membresia m " +
                "INNER JOIN plann p ON m.id_plan = p.id_plan " +
                "INNER JOIN socio s ON m.id_socio = s.id_socio " +
                "INNER JOIN (" +
                "   SELECT id_socio, MAX(id_membresia) as max_id FROM membresia GROUP BY id_socio" +
                ") ult ON m.id_membresia = ult.max_id " +
                "WHERE s.activo = 1 AND m.fecha_fin >= CAST(GETDATE() AS DATE) " +
                "ORDER BY s.apellidos ASC, s.nombres ASC";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(mapResultSet(rs));
            }
        } catch (SQLException e) {
            System.err.println("Error al listar socios activos con membresía vigente: " + e.getMessage());
        }
        return lista;
    }

    private Membresia mapResultSet(ResultSet rs) throws SQLException {
        Membresia m = new Membresia();
        m.setIdMembresia(rs.getInt("id_membresia"));
        m.setIdSocio(rs.getInt("id_socio"));
        m.setIdPlan(rs.getInt("id_plan"));
        m.setFechaInicio(rs.getDate("fecha_inicio").toLocalDate());
        m.setFechaFin(rs.getDate("fecha_fin").toLocalDate());
        m.setValorPagado(rs.getDouble("valor_pagado"));
        m.setNombrePlan(rs.getString("nombre_plan"));
        m.setNombreSocio(rs.getString("nombre_socio"));
        m.setDocumentoSocio(rs.getString("doc_socio"));
        return m;
    }
}
