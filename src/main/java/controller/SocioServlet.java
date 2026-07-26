package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Membresia;
import modelo.Socio;
import servicio.MembresiaService;
import servicio.SocioService;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/socios")
public class SocioServlet extends HttpServlet {

    private final SocioService socioService = new SocioService();
    private final MembresiaService membresiaService = new MembresiaService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";

        try {
            switch (accion) {
                case "nuevo":
                    request.setAttribute("socio", new Socio());
                    request.getRequestDispatcher("/views/socios/form.jsp").forward(request, response);
                    break;

                case "editar":
                    int idEdit = Integer.parseInt(request.getParameter("id"));
                    Socio sEdit = socioService.obtenerPorId(idEdit);
                    if (sEdit == null) {
                        request.setAttribute("error", "Socio no encontrado.");
                        listarSocios(request, response);
                    } else {
                        request.setAttribute("socio", sEdit);
                        request.getRequestDispatcher("/views/socios/form.jsp").forward(request, response);
                    }
                    break;

                case "detalle":
                    int idDet = Integer.parseInt(request.getParameter("id"));
                    Socio sDet = socioService.obtenerPorId(idDet);
                    if (sDet != null) {
                        List<Membresia> historialMembresias = membresiaService.listarPorSocio(idDet);
                        Membresia mUltima = membresiaService.obtenerUltimaMembresiaSocio(idDet);
                        request.setAttribute("socio", sDet);
                        request.setAttribute("historialMembresias", historialMembresias);
                        request.setAttribute("ultimaMembresia", mUltima);
                        request.getRequestDispatcher("/views/socios/detalle.jsp").forward(request, response);
                    } else {
                        request.setAttribute("error", "Socio no encontrado.");
                        listarSocios(request, response);
                    }
                    break;

                case "inactivar":
                    int idInact = Integer.parseInt(request.getParameter("id"));
                    String errorInact = socioService.inactivar(idInact);
                    if (errorInact != null) {
                        request.setAttribute("error", errorInact);
                    } else {
                        request.setAttribute("mensaje", "El socio fue inactivado correctamente.");
                    }
                    listarSocios(request, response);
                    break;

                case "buscar":
                    String criterio = request.getParameter("criterio");
                    List<Socio> resultados = socioService.buscar(criterio);
                    request.setAttribute("socios", resultados);
                    request.setAttribute("criterio", criterio);
                    request.getRequestDispatcher("/views/socios/listar.jsp").forward(request, response);
                    break;

                case "listar":
                default:
                    listarSocios(request, response);
                    break;
            }
        } catch (Exception e) {
            request.setAttribute("error", "Ocurrió un error inesperado: " + e.getMessage());
            listarSocios(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String idStr = request.getParameter("idSocio");
            int idSocio = (idStr != null && !idStr.isEmpty()) ? Integer.parseInt(idStr) : 0;

            String documento = request.getParameter("documento");
            String nombres = request.getParameter("nombres");
            String apellidos = request.getParameter("apellidos");
            String telefono = request.getParameter("telefono");
            String correo = request.getParameter("correo");
            String fechaNacStr = request.getParameter("fechaNacimiento");

            LocalDate fechaNacimiento = null;
            if (fechaNacStr != null && !fechaNacStr.isEmpty()) {
                fechaNacimiento = LocalDate.parse(fechaNacStr);
            }

            Socio socio = new Socio();
            socio.setIdSocio(idSocio);
            socio.setDocumento(documento);
            socio.setNombres(nombres);
            socio.setApellidos(apellidos);
            socio.setTelefono(telefono);
            socio.setCorreo(correo);
            socio.setFechaNacimiento(fechaNacimiento);
            socio.setActivo(true);

            String error = socioService.guardar(socio);
            if (error != null) {
                request.setAttribute("error", error);
                request.setAttribute("socio", socio);
                request.getRequestDispatcher("/views/socios/form.jsp").forward(request, response);
            } else {
                request.setAttribute("mensaje", (idSocio > 0 ? "Socio actualizado" : "Socio registrado") + " exitosamente.");
                listarSocios(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error procesando el formulario: " + e.getMessage());
            request.getRequestDispatcher("/views/socios/form.jsp").forward(request, response);
        }
    }

    private void listarSocios(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Socio> lista = socioService.listarTodos();
        request.setAttribute("socios", lista);
        request.getRequestDispatcher("/views/socios/listar.jsp").forward(request, response);
    }
}
