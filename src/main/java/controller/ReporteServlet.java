package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Membresia;
import modelo.Socio;
import modelo.dto.IngresoDiaDTO;
import modelo.dto.RecaudoPlanDTO;
import servicio.ReporteService;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/reportes")
public class ReporteServlet extends HttpServlet {

    private final ReporteService reporteService = new ReporteService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String tipo = request.getParameter("tipo");
        if (tipo == null) tipo = "dashboard";

        try {
            switch (tipo) {
                case "recaudos":
                    String inicioStr = request.getParameter("fechaInicio");
                    String finStr = request.getParameter("fechaFin");
                    LocalDate inicio = (inicioStr != null && !inicioStr.isEmpty()) ? LocalDate.parse(inicioStr) : LocalDate.now().withDayOfMonth(1);
                    LocalDate fin = (finStr != null && !finStr.isEmpty()) ? LocalDate.parse(finStr) : LocalDate.now();

                    List<RecaudoPlanDTO> recaudos = reporteService.obtenerRecaudoPorPlan(inicio, fin);
                    request.setAttribute("recaudos", recaudos);
                    request.setAttribute("fechaInicio", inicio);
                    request.setAttribute("fechaFin", fin);
                    break;

                case "activos":
                    List<Membresia> activos = reporteService.obtenerSociosActivosVigentes();
                    request.setAttribute("activosVigentes", activos);
                    break;

                case "planMasVendido":
                    String mesStr = request.getParameter("mes");
                    String anioStr = request.getParameter("anio");
                    int mes = (mesStr != null && !mesStr.isEmpty()) ? Integer.parseInt(mesStr) : LocalDate.now().getMonthValue();
                    int anio = (anioStr != null && !anioStr.isEmpty()) ? Integer.parseInt(anioStr) : LocalDate.now().getYear();

                    RecaudoPlanDTO masVendido = reporteService.obtenerPlanMasVendidoMes(mes, anio);
                    request.setAttribute("planMasVendido", masVendido);
                    request.setAttribute("mes", mes);
                    request.setAttribute("anio", anio);
                    break;

                case "ingresosSemana":
                    List<IngresoDiaDTO> ingresosSemana = reporteService.obtenerIngresosUltimaSemana();
                    request.setAttribute("ingresosSemana", ingresosSemana);
                    break;

                case "sinIngresos":
                    List<Socio> sinIngresos = reporteService.obtenerSociosSinIngreso();
                    request.setAttribute("sociosSinIngreso", sinIngresos);
                    break;

                case "dashboard":
                default:
                    // Cargar métricas principales para el panel general de reportes
                    request.setAttribute("recaudos", reporteService.obtenerRecaudoPorPlan(LocalDate.now().withDayOfMonth(1), LocalDate.now()));
                    request.setAttribute("activosVigentes", reporteService.obtenerSociosActivosVigentes());
                    request.setAttribute("proximasVencer", reporteService.obtenerProximasVencer());
                    request.setAttribute("ingresosSemana", reporteService.obtenerIngresosUltimaSemana());
                    request.setAttribute("sociosSinIngreso", reporteService.obtenerSociosSinIngreso());
                    request.setAttribute("planMasVendido", reporteService.obtenerPlanMasVendidoMes(LocalDate.now().getMonthValue(), LocalDate.now().getYear()));
                    break;
            }

            request.setAttribute("tipoActual", tipo);
            request.getRequestDispatcher("/views/reportes/index.jsp").forward(request, response);

        } catch (Exception e) {
            request.setAttribute("error", "Error generando los reportes: " + e.getMessage());
            request.getRequestDispatcher("/views/reportes/index.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
