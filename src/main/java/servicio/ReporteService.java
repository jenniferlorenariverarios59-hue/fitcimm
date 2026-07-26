package servicio;

import dao.IngresoDao;
import dao.MembresiaDao;
import dao.ReporteDao;
import modelo.Membresia;
import modelo.Socio;
import modelo.dto.IngresoDiaDTO;
import modelo.dto.RecaudoPlanDTO;

import java.time.LocalDate;
import java.util.List;

public class ReporteService {

    private final ReporteDao reporteDao = new ReporteDao();
    private final MembresiaDao membresiaDao = new MembresiaDao();
    private final IngresoDao ingresoDao = new IngresoDao();

    // RF-15: Reporte de socios activos con membresía vigente
    public List<Membresia> obtenerSociosActivosVigentes() {
        return membresiaDao.listarSociosActivosVigentes();
    }

    // RF-16 / Consulta 2 de 6.1: Reporte del total recaudado en un rango de fechas, agrupado por plan
    public List<RecaudoPlanDTO> obtenerRecaudoPorPlan(LocalDate inicio, LocalDate fin) {
        if (inicio == null) inicio = LocalDate.now().withDayOfMonth(1);
        if (fin == null) fin = LocalDate.now();
        return reporteDao.obtenerRecaudoPorPlan(inicio, fin);
    }

    // RF-17: Reporte del plan más vendido del mes
    public RecaudoPlanDTO obtenerPlanMasVendidoMes(int mes, int anio) {
        if (mes <= 0) mes = LocalDate.now().getMonthValue();
        if (anio <= 0) anio = LocalDate.now().getYear();
        return reporteDao.obtenerPlanMasVendidoMes(mes, anio);
    }

    // Consulta 3 de 6.1 / RF-11: Socios cuya membresía vence en los próximos 5 días
    public List<Membresia> obtenerProximasVencer() {
        return membresiaDao.listarProximasAVencer(5);
    }

    // Consulta 4 de 6.1: Contar cuántos ingresos se registraron por día durante la última semana
    public List<IngresoDiaDTO> obtenerIngresosUltimaSemana() {
        return ingresoDao.contarIngresosUltimaSemana();
    }

    // Consulta 5 de 6.1: Encontrar los socios activos que nunca han registrado un ingreso
    public List<Socio> obtenerSociosSinIngreso() {
        return ingresoDao.obtenerSociosActivosSinIngreso();
    }
}
