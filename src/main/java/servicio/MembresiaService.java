package servicio;

import dao.MembresiaDao;
import dao.PlanDao;
import dao.SocioDao;
import modelo.Membresia;
import modelo.Plan;
import modelo.Socio;

import java.time.LocalDate;
import java.util.List;

public class MembresiaService {

    private final MembresiaDao membresiaDao = new MembresiaDao();
    private final PlanDao planDao = new PlanDao();
    private final SocioDao socioDao = new SocioDao();

    public String venderOMembresia(int idSocio, int idPlan, LocalDate fechaDeseada) {
        Socio socio = socioDao.obtenerPorId(idSocio);
        if (socio == null || !socio.isActivo()) {
            return "El socio no existe o se encuentra inactivo.";
        }

        Plan plan = planDao.obtenerPorId(idPlan);
        if (plan == null || !plan.isActivo()) {
            return "El plan seleccionado no existe o no está activo.";
        }

        LocalDate fechaInicio = (fechaDeseada != null) ? fechaDeseada : LocalDate.now();

        // RN-03: Un socio no puede tener dos membresías vigentes al mismo tiempo.
        // Si compra una nueva estando vigente, la nueva inicia el día siguiente al vencimiento de la actual.
        Membresia vigente = membresiaDao.obtenerMembresiaVigenteSocio(idSocio);
        if (vigente != null && vigente.getFechaFin() != null && !vigente.getFechaFin().isBefore(LocalDate.now())) {
            // Si la fecha actual o deseada cae durante la vigencia, la nueva membresía inicia el día siguiente al vencimiento.
            if (!fechaInicio.isAfter(vigente.getFechaFin())) {
                fechaInicio = vigente.getFechaFin().plusDays(1);
            }
        }

        // RN-02: La fecha de fin se calcula automáticamente como fecha_inicio + duracion_dias
        LocalDate fechaFin = fechaInicio.plusDays(plan.getDuracionDias());

        Membresia nueva = new Membresia();
        nueva.setIdSocio(idSocio);
        nueva.setIdPlan(idPlan);
        nueva.setFechaInicio(fechaInicio);
        nueva.setFechaFin(fechaFin);
        nueva.setValorPagado(plan.getValor());

        boolean exito = membresiaDao.guardar(nueva);
        return exito ? null : "Ocurrió un error al registrar la membresía.";
    }

    public List<Membresia> listarPorSocio(int idSocio) {
        return membresiaDao.listarPorSocio(idSocio);
    }

    public List<Membresia> listarProximasAVencer(int dias) {
        return membresiaDao.listarProximasAVencer(dias);
    }

    public List<Membresia> listarSociosActivosVigentes() {
        return membresiaDao.listarSociosActivosVigentes();
    }

    public Membresia obtenerUltimaMembresiaSocio(int idSocio) {
        return membresiaDao.obtenerUltimaMembresiaSocio(idSocio);
    }
}
