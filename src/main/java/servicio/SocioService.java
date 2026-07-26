package servicio;

import dao.SocioDao;
import modelo.Socio;

import java.time.LocalDate;
import java.time.Period;
import java.util.List;

public class SocioService {

    private final SocioDao socioDao = new SocioDao();

    public String guardar(Socio socio) {
        // Validaciones básicas de entrada
        if (socio.getDocumento() == null || socio.getDocumento().trim().isEmpty()) {
            return "El número de documento es obligatorio.";
        }
        if (socio.getNombres() == null || socio.getNombres().trim().isEmpty()) {
            return "El nombre del socio es obligatorio.";
        }
        if (socio.getApellidos() == null || socio.getApellidos().trim().isEmpty()) {
            return "Los apellidos del socio son obligatorios.";
        }
        if (socio.getFechaNacimiento() == null) {
            return "La fecha de nacimiento es obligatoria.";
        }

        // RN-01: El número de documento del socio es único.
        if (socioDao.existeDocumento(socio.getDocumento(), socio.getIdSocio())) {
            return "RN-01: Ya existe un socio registrado con el número de documento " + socio.getDocumento() + ".";
        }

        // RN-09: El socio debe ser mayor de 15 años a la fecha de registro.
        int edad = Period.between(socio.getFechaNacimiento(), LocalDate.now()).getYears();
        if (edad < 15) {
            return "RN-09: El socio debe tener al menos 15 años de edad. Edad actual calculada: " + edad + " años.";
        }

        boolean exito = (socio.getIdSocio() > 0) ? socioDao.actualizar(socio) : socioDao.guardar(socio);
        return exito ? null : "Ocurrió un error en la base de datos al guardar los datos del socio.";
    }

    public String inactivar(int idSocio) {
        // RN-05 / RN-10: Inactivar (borrado lógico).
        boolean exito = socioDao.inactivar(idSocio);
        return exito ? null : "No se pudo inactivar al socio.";
    }

    public Socio obtenerPorId(int idSocio) {
        return socioDao.obtenerPorId(idSocio);
    }

    public Socio obtenerPorDocumento(String documento) {
        return socioDao.obtenerPorDocumento(documento);
    }

    public List<Socio> listarTodos() {
        return socioDao.listarTodos();
    }

    public List<Socio> buscar(String criterio) {
        if (criterio == null || criterio.trim().isEmpty()) {
            return listarTodos();
        }
        return socioDao.buscar(criterio.trim());
    }
}
