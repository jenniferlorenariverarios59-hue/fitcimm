package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Plan;
import servicio.PlanService;

import java.io.IOException;
import java.util.List;

@WebServlet("/planes")
public class PlanServlet extends HttpServlet {

    private final PlanService planService = new PlanService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";

        try {
            switch (accion) {
                case "nuevo":
                    request.setAttribute("plan", new Plan());
                    request.getRequestDispatcher("/views/planes/form.jsp").forward(request, response);
                    break;

                case "editar":
                    int idEdit = Integer.parseInt(request.getParameter("id"));
                    Plan pEdit = planService.obtenerPorId(idEdit);
                    if (pEdit != null) {
                        request.setAttribute("plan", pEdit);
                        request.getRequestDispatcher("/views/planes/form.jsp").forward(request, response);
                    } else {
                        request.setAttribute("error", "Plan no encontrado.");
                        listarPlanes(request, response);
                    }
                    break;

                case "inactivar":
                    int idInact = Integer.parseInt(request.getParameter("id"));
                    String mensajeInact = planService.inactivar(idInact);
                    if (mensajeInact != null) {
                        request.setAttribute("mensajeInfo", mensajeInact);
                    } else {
                        request.setAttribute("mensaje", "Plan inactivado correctamente.");
                    }
                    listarPlanes(request, response);
                    break;

                case "listar":
                default:
                    listarPlanes(request, response);
                    break;
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error procesando solicitud de planes: " + e.getMessage());
            listarPlanes(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String idStr = request.getParameter("idPlan");
            int idPlan = (idStr != null && !idStr.isEmpty()) ? Integer.parseInt(idStr) : 0;

            String nombre = request.getParameter("nombre");
            int duracion = Integer.parseInt(request.getParameter("duracionDias"));
            double valor = Double.parseDouble(request.getParameter("valor"));
            boolean activo = request.getParameter("activo") != null ? Boolean.parseBoolean(request.getParameter("activo")) : true;

            Plan plan = new Plan(idPlan, nombre, duracion, valor, activo);

            String error = planService.guardar(plan);
            if (error != null) {
                request.setAttribute("error", error);
                request.setAttribute("plan", plan);
                request.getRequestDispatcher("/views/planes/form.jsp").forward(request, response);
            } else {
                request.setAttribute("mensaje", (idPlan > 0 ? "Plan actualizado" : "Plan creado") + " exitosamente.");
                listarPlanes(request, response);
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Los valores numéricos de duración y precio no son válidos.");
            request.getRequestDispatcher("/views/planes/form.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Ocurrió un error inesperado: " + e.getMessage());
            request.getRequestDispatcher("/views/planes/form.jsp").forward(request, response);
        }
    }

    private void listarPlanes(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Plan> lista = planService.listarTodos();
        request.setAttribute("planes", lista);
        request.getRequestDispatcher("/views/planes/listar.jsp").forward(request, response);
    }
}
