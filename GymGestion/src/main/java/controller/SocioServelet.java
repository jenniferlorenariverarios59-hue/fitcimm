package controller;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import modelo.Socio;
import servicio.SocioService;

import java.io.IOException;
import java.text.DateFormat;
import java.time.DateTimeException;
import java.time.LocalDate;
import java.util.Date;

@WebServlet("/RegistroSocios")
public class SocioServelet extends HttpServlet{
    private SocioService servicio = new SocioService();


    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String documento = request.getParameter("documento");
        String nombre = request.getParameter("nombres");
        String apellido = request.getParameter("apellidos");
        String telefono = request.getParameter("telefono");
        String correo = request.getParameter("email");
        String fechaNacimiento = request.getParameter("FechaNacimiento");

        LocalDate fecha = LocalDate.parse(fechaNacimiento);

        Socio oSocio = new Socio();

        oSocio.setDocumento(documento);
        oSocio.setNombre(nombre);
        oSocio.setApellido(apellido);
        oSocio.setTelefono(telefono);
        oSocio.setCorreo(correo);
        oSocio.setFechaNacimiento(fecha);

        servicio.guardar(oSocio);


        response.sendRedirect("RegistroSocio.jsp");
    }

}
