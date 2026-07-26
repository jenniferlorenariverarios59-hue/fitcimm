package servicio;

import dao.IngresoDao;
import dao.MembresiaDao;
import dao.SocioDao;
import modelo.Ingreso;
import modelo.Membresia;
import modelo.Socio;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

public class IngresoService {

    private final IngresoDao ingresoDao = new IngresoDao();
    private final SocioDao socioDao = new SocioDao();
    private final MembresiaDao membresiaDao = new MembresiaDao();

    public static class ResultadoIngreso {
        private boolean exito;
        private String mensaje;
        private Socio socio;
        private Membresia membresia;
        private long diasRestantes;

        public ResultadoIngreso(boolean exito, String mensaje, Socio socio, Membresia membresia, long diasRestantes) {
            this.exito = exito;
            this.mensaje = mensaje;
            this.socio = socio;
            this.membresia = membresia;
            this.diasRestantes = diasRestantes;
        }

        public boolean isExito() { return exito; }
        public String getMensaje() { return mensaje; }
        public Socio getSocio() { return socio; }
        public Membresia getMembresia() { return membresia; }
        public long getDiasRestantes() { return diasRestantes; }
    }

    public ResultadoIngreso registrarIngresoPorDocumento(String documento) {
        if (documento == null || documento.trim().isEmpty()) {
            return new ResultadoIngreso(false, "Por favor ingrese un número de documento.", null, null, 0);
        }

        // 1. Buscar el socio
        Socio socio = socioDao.obtenerPorDocumento(documento.trim());
        if (socio == null) {
            return new ResultadoIngreso(false, "No se encontró ningún socio registrado con el documento: " + documento, null, null, 0);
        }

        // RN-05: El socio inactivo no puede ingresar
        if (!socio.isActivo()) {
            return new ResultadoIngreso(false, "RN-05: INGRESO DENEGADO. El socio " + socio.getNombreCompleto() + " se encuentra INACTIVO en el sistema.", socio, null, 0);
        }

        // 2. Consultar membresía más reciente / vigente
        Membresia membresia = membresiaDao.obtenerUltimaMembresiaSocio(socio.getIdSocio());
        if (membresia == null) {
            return new ResultadoIngreso(false, "RN-05: INGRESO DENEGADO. El socio " + socio.getNombreCompleto() + " NO posee membresías registradas.", socio, null, 0);
        }

        // RN-05: Membresía VENCIDA no puede ingresar
        LocalDate hoy = LocalDate.now();
        if (membresia.getFechaFin() == null || membresia.getFechaFin().isBefore(hoy)) {
            return new ResultadoIngreso(false, "RN-05: INGRESO DENEGADO. La membresía del socio " + socio.getNombreCompleto() + " está VENCIDA (Venció el: " + membresia.getFechaFin() + ").", socio, membresia, membresia.getDiasRestantes());
        }

        // RN-06: Solo se permite un ingreso por socio por día. Un segundo intento debe advertirse al usuario.
        if (ingresoDao.yaIngresoHoy(socio.getIdSocio(), hoy)) {
            return new ResultadoIngreso(false, "RN-06: ADVERTENCIA. El socio " + socio.getNombreCompleto() + " YA registró su ingreso el día de hoy (" + hoy + ").", socio, membresia, membresia.getDiasRestantes());
        }

        // 3. Registrar el ingreso
        Ingreso nuevoIngreso = new Ingreso();
        nuevoIngreso.setIdSocio(socio.getIdSocio());
        nuevoIngreso.setFechaIngreso(hoy);
        nuevoIngreso.setHoraIngreso(LocalTime.now());

        boolean registrado = ingresoDao.registrarIngreso(nuevoIngreso);
        if (!registrado) {
            return new ResultadoIngreso(false, "Error al registrar el ingreso en la base de datos.", socio, membresia, membresia.getDiasRestantes());
        }

        long diasRestantes = membresia.getDiasRestantes();
        String msjExito = "INGRESO PERMITIDO. Bienvenido/a " + socio.getNombreCompleto() + ". Días restantes de membresía: " + diasRestantes + " día(s).";
        return new ResultadoIngreso(true, msjExito, socio, membresia, diasRestantes);
    }

    public List<Ingreso> listarPorFecha(LocalDate fecha) {
        if (fecha == null) fecha = LocalDate.now();
        return ingresoDao.listarPorFecha(fecha);
    }
}
