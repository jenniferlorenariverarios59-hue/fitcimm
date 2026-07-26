package servicio;

import dao.SocioDao;
import modelo.Socio;

import java.time.LocalDate;
import java.time.Period;

public class SocioService {

    private SocioDao dao = new SocioDao();


    public boolean guardar(Socio oSocio){

        int edad = calcularEdad(oSocio.getFechaNacimiento());

        // Aquí van las validaciones

        if(edad < 15){

            System.out.println("El usuario debe ser mayor de edad");
            return false;

        }
        if(dao.existeDocumento(oSocio.getDocumento())){

            System.out.println("El documento ya está registrado");
            return false;

        }

        return dao.guardar(oSocio);

    }

    private int calcularEdad(LocalDate fechaNacimiento){

        LocalDate fechaActual = LocalDate.now();

        return Period.between(
                fechaNacimiento,
                fechaActual
        ).getYears();

    }
}
