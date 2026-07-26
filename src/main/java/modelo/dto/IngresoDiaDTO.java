package modelo.dto;

import java.time.LocalDate;

public class IngresoDiaDTO {
    private LocalDate fecha;
    private int cantidadIngresos;

    public IngresoDiaDTO() {
    }

    public IngresoDiaDTO(LocalDate fecha, int cantidadIngresos) {
        this.fecha = fecha;
        this.cantidadIngresos = cantidadIngresos;
    }

    public LocalDate getFecha() {
        return fecha;
    }

    public void setFecha(LocalDate fecha) {
        this.fecha = fecha;
    }

    public int getCantidadIngresos() {
        return cantidadIngresos;
    }

    public void setCantidadIngresos(int cantidadIngresos) {
        this.cantidadIngresos = cantidadIngresos;
    }
}
