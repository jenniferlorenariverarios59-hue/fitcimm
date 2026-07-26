package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modelo.Ingreso;
import servicio.IngresoService;
import servicio.IngresoService.ResultadoIngreso;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/ingresos")
public class IngresoServlet extends HttpServlet {

    private final IngresoService ingresoService = new IngresoService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String accion = request.getParameter("accion");
        if (accion == null) accion = "registro";

        try {
            switch (accion) {
                case "listar":
                    String fechaStr = request.getParameter("fecha");
                    LocalDate fecha = (fechaStr != null && !fechaStr.trim().isEmpty()) ? LocalDate.parse(fechaStr) : LocalDate.now();
                    List<Ingreso> lista = ingresoService.listarPorFecha(fecha);
                    request.setAttribute("ingresos", lista);
                    request.setAttribute("fechaFiltro", fecha);
                    request.getRequestDispatcher("/views/ingresos/listar.jsp").forward(request, response);
                    break;

                case "registro":
                default:
                    request.getRequestDispatcher("/views/ingresos/registro.jsp").forward(request, response);
                    break;
            }
        } catch (Exception e) {
            request.setAttribute("error", "Ocurrió un error al cargar la vista de ingresos: " + e.getMessage());
            request.getRequestDispatcher("/views/ingresos/registro.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String documento = request.getParameter("documento");
            ResultadoIngreso res = ingresoService.registrarIngresoPorDocumento(documento);

            request.setAttribute("resultado", res);
            if (res.isExito()) {
                request.setAttribute("mensajeExito", res.getMensaje());
            } else {
                request.setAttribute("mensajeError", res.getMensaje());
            }

            request.getRequestDispatcher("/views/ingresos/registro.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("mensajeError", "Error procesando el ingreso: " + e.getMessage());
            request.getRequestDispatcher("/views/ingresos/registro.jsp").forward(request, response);
        }
    }
}
