package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Membresia;
import modelo.Plan;
import modelo.Socio;
import servicio.MembresiaService;
import servicio.PlanService;
import servicio.SocioService;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/membresias")
public class MembresiaServlet extends HttpServlet {

    private final MembresiaService membresiaService = new MembresiaService();
    private final SocioService socioService = new SocioService();
    private final PlanService planService = new PlanService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");
        if (accion == null) accion = "proximas";

        try {
            switch (accion) {
                case "vender":
                case "renovar":
                    String idSocioParam = request.getParameter("idSocio");
                    if (idSocioParam != null && !idSocioParam.isEmpty()) {
                        request.setAttribute("socioSeleccionado", socioService.obtenerPorId(Integer.parseInt(idSocioParam)));
                    }
                    request.setAttribute("socios", socioService.listarTodos());
                    request.setAttribute("planes", planService.listarActivos());
                    request.getRequestDispatcher("/views/membresias/vender.jsp").forward(request, response);
                    break;

                case "proximas":
                default:
                    List<Membresia> proximas = membresiaService.listarProximasAVencer(5);
                    request.setAttribute("proximasMembresias", proximas);
                    request.getRequestDispatcher("/views/membresias/proximas.jsp").forward(request, response);
                    break;
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error procesando membresías: " + e.getMessage());
            request.getRequestDispatcher("/views/membresias/proximas.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int idSocio = Integer.parseInt(request.getParameter("idSocio"));
            int idPlan = Integer.parseInt(request.getParameter("idPlan"));
            String fechaDeseadaStr = request.getParameter("fechaInicio");

            LocalDate fechaDeseada = null;
            if (fechaDeseadaStr != null && !fechaDeseadaStr.trim().isEmpty()) {
                fechaDeseada = LocalDate.parse(fechaDeseadaStr);
            }

            String error = membresiaService.venderOMembresia(idSocio, idPlan, fechaDeseada);

            if (error != null) {
                request.setAttribute("error", error);
                request.setAttribute("socioSeleccionado", socioService.obtenerPorId(idSocio));
                request.setAttribute("socios", socioService.listarTodos());
                request.setAttribute("planes", planService.listarActivos());
                request.getRequestDispatcher("/views/membresias/vender.jsp").forward(request, response);
            } else {
                Socio s = socioService.obtenerPorId(idSocio);
                request.setAttribute("mensaje", "Membresía registrada/renovada exitosamente para el socio " + (s != null ? s.getNombreCompleto() : ""));
                response.sendRedirect(request.getContextPath() + "/socios?accion=detalle&id=" + idSocio);
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error procesando la venta/renovación de membresía: " + e.getMessage());
            request.setAttribute("socios", socioService.listarTodos());
            request.setAttribute("planes", planService.listarActivos());
            request.getRequestDispatcher("/views/membresias/vender.jsp").forward(request, response);
        }
    }
}
