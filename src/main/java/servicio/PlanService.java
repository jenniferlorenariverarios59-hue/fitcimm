package servicio;

import dao.PlanDao;
import modelo.Plan;

import java.util.List;

public class PlanService {

    private final PlanDao planDao = new PlanDao();

    public String guardar(Plan plan) {
        if (plan.getNombre() == null || plan.getNombre().trim().isEmpty()) {
            return "El nombre del plan es obligatorio.";
        }

        // RN-07: El valor del plan debe ser mayor que cero y la duración debe estar entre 1 y 365 días.
        if (plan.getDuracionDias() < 1 || plan.getDuracionDias() > 365) {
            return "RN-07: La duración del plan debe estar comprendida entre 1 y 365 días.";
        }
        if (plan.getValor() <= 0) {
            return "RN-07: El valor del plan debe ser mayor que cero.";
        }

        if (planDao.existeNombre(plan.getNombre(), plan.getIdPlan())) {
            return "Ya existe un plan con el nombre '" + plan.getNombre() + "'.";
        }

        boolean exito = (plan.getIdPlan() > 0) ? planDao.actualizar(plan) : planDao.guardar(plan);
        return exito ? null : "Ocurrió un error en la base de datos al guardar el plan.";
    }

    public String inactivar(int idPlan) {
        // RN-08: Un plan que tenga membresías asociadas no se puede eliminar; únicamente se puede inactivar.
        boolean tieneMembresias = planDao.tieneMembresiasAsociadas(idPlan);
        boolean exito = planDao.inactivar(idPlan);
        if (exito) {
            if (tieneMembresias) {
                return "RN-08: El plan fue inactivado porque tiene membresías registradas a su nombre (no se permite eliminación física).";
            }
            return null; // Inactivado correctamente
        }
        return "No se pudo inactivar el plan.";
    }

    public Plan obtenerPorId(int idPlan) {
        return planDao.obtenerPorId(idPlan);
    }

    public List<Plan> listarTodos() {
        return planDao.listarTodos();
    }

    public List<Plan> listarActivos() {
        return planDao.listarActivos();
    }
}
