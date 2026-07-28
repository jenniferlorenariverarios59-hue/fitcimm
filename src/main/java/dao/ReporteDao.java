package dao;

import modelo.dto.RecaudoPlanDTO;
import util.ConexionDB;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class ReporteDao {

    // RF-16 / Consulta #2 de 6.1: Obtener el total recaudado por plan en un rango de fechas, ordenado de mayor a menor.
    public List<RecaudoPlanDTO> obtenerRecaudoPorPlan(LocalDate fechaInicio, LocalDate fechaFin) {
        List<RecaudoPlanDTO> lista = new ArrayList<>();
        String sql = "SELECT p.id_plan, p.nombre AS nombre_plan, COUNT(m.id_membresia) AS total_ventas, COALESCE(SUM(m.valor_pagado), 0) AS total_recaudado " +
                "FROM plann p " +
                "LEFT JOIN membresia m ON p.id_plan = m.id_plan AND m.fecha_inicio BETWEEN ? AND ? " +
                "GROUP BY p.id_plan, p.nombre " +
                "ORDER BY total_recaudado DESC";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setDate(1, Date.valueOf(fechaInicio));
            ps.setDate(2, Date.valueOf(fechaFin));
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                RecaudoPlanDTO dto = new RecaudoPlanDTO();
                dto.setIdPlan(rs.getInt("id_plan"));
                dto.setNombrePlan(rs.getString("nombre_plan"));
                dto.setTotalVentas(rs.getInt("total_ventas"));
                dto.setTotalRecaudado(rs.getDouble("total_recaudado"));
                lista.add(dto);
            }
        } catch (SQLException e) {
            System.err.println("Error al obtener reporte de recaudo por plan: " + e.getMessage());
        }
        return lista;
    }

    // RF-17: Reporte del plan más vendido del mes.
    public RecaudoPlanDTO obtenerPlanMasVendidoMes(int mes, int anio) {
        String sql = "SELECT TOP 1 p.id_plan, p.nombre AS nombre_plan, COUNT(m.id_membresia) AS total_ventas, COALESCE(SUM(m.valor_pagado), 0) AS total_recaudado " +
                "FROM plann p " +
                "INNER JOIN membresia m ON p.id_plan = m.id_plan " +
                "WHERE MONTH(m.fecha_inicio) = ? AND YEAR(m.fecha_inicio) = ? " +
                "GROUP BY p.id_plan, p.nombre " +
                "ORDER BY total_ventas DESC, total_recaudado DESC";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, mes);
            ps.setInt(2, anio);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                RecaudoPlanDTO dto = new RecaudoPlanDTO();
                dto.setIdPlan(rs.getInt("id_plan"));
                dto.setNombrePlan(rs.getString("nombre_plan"));
                dto.setTotalVentas(rs.getInt("total_ventas"));
                dto.setTotalRecaudado(rs.getDouble("total_recaudado"));
                 return dto;
            }
        } catch (SQLException e) {
            System.err.println("Error al obtener el plan más vendido del mes: " + e.getMessage());
        }
        return null;
    }
}
