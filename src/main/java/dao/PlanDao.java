package dao;

import modelo.Plan;
import util.ConexionDB;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PlanDao {

    public boolean guardar(Plan plan) {
        String sql = "INSERT INTO plann (nombre, duracion_dias, valor, activo) VALUES (?, ?, ?, ?)";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, plan.getNombre());
            ps.setInt(2, plan.getDuracionDias());
            ps.setDouble(3, plan.getValor());
            ps.setBoolean(4, plan.isActivo());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error al guardar plan: " + e.getMessage());
            return false;
        }
    }

    public boolean actualizar(Plan plan) {
        String sql = "UPDATE plann SET nombre = ?, duracion_dias = ?, valor = ?, activo = ? WHERE id_plan = ?";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, plan.getNombre());
            ps.setInt(2, plan.getDuracionDias());
            ps.setDouble(3, plan.getValor());
            ps.setBoolean(4, plan.isActivo());
            ps.setInt(5, plan.getIdPlan());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error al actualizar plan: " + e.getMessage());
            return false;
        }
    }

    public boolean inactivar(int idPlan) {
        String sql = "UPDATE plann SET activo = 0 WHERE id_plan = ?";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idPlan);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            System.err.println("Error al inactivar plan: " + e.getMessage());
            return false;
        }
    }

    public boolean tieneMembresiasAsociadas(int idPlan) {
        String sql = "SELECT COUNT(*) FROM membresia WHERE id_plan = ?";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idPlan);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            System.err.println("Error al consultar membresías asociadas al plan: " + e.getMessage());
        }
        return false;
    }

    public boolean existeNombre(String nombre, int idExcluir) {
        String sql = "SELECT COUNT(*) FROM plann WHERE nombre = ? AND id_plan != ?";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, nombre);
            ps.setInt(2, idExcluir);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
        } catch (SQLException e) {
            System.err.println("Error al verificar nombre de plan: " + e.getMessage());
        }
        return false;
    }

    public Plan obtenerPorId(int idPlan) {
        String sql = "SELECT * FROM plann WHERE id_plan = ?";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idPlan);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapResultSet(rs);
            }
        } catch (SQLException e) {
            System.err.println("Error al obtener plan por ID: " + e.getMessage());
        }
        return null;
    }

    public List<Plan> listarTodos() {
        List<Plan> lista = new ArrayList<>();
        String sql = "SELECT * FROM plann ORDER BY id_plan ASC";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(mapResultSet(rs));
            }
        } catch (SQLException e) {
            System.err.println("Error al listar planes: " + e.getMessage());
        }
        return lista;
    }

    public List<Plan> listarActivos() {
        List<Plan> lista = new ArrayList<>();
        String sql = "SELECT * FROM plann WHERE activo = 1 ORDER BY id_plan ASC";
        try (Connection con = ConexionDB.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(mapResultSet(rs));
            }
        } catch (SQLException e) {
            System.err.println("Error al listar planes activos: " + e.getMessage());
        }
        return lista;
    }

    private Plan mapResultSet(ResultSet rs) throws SQLException {
        Plan p = new Plan();
        p.setIdPlan(rs.getInt("id_plan"));
        p.setNombre(rs.getString("nombre"));
        p.setDuracionDias(rs.getInt("duracion_dias"));
        p.setValor(rs.getDouble("valor"));
        p.setActivo(rs.getBoolean("activo"));
        return p;
    }
}
