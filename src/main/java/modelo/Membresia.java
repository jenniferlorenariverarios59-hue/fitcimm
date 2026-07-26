package modelo;

import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

public class Membresia {
    private int idMembresia;
    private int idSocio;
    private int idPlan;
    private LocalDate fechaInicio;
    private LocalDate fechaFin;
    private double valorPagado;

    // Campos auxiliares para vistas y reportes (Joins)
    private String nombreSocio;
    private String documentoSocio;
    private String nombrePlan;

    public Membresia() {
    }

    public Membresia(int idMembresia, int idSocio, int idPlan, LocalDate fechaInicio, LocalDate fechaFin, double valorPagado) {
        this.idMembresia = idMembresia;
        this.idSocio = idSocio;
        this.idPlan = idPlan;
        this.fechaInicio = fechaInicio;
        this.fechaFin = fechaFin;
        this.valorPagado = valorPagado;
    }

    // Regla de Negocio RN-04: Cálculo de estado derivado
    // VIGENTE: si faltan más de 5 días (días restantes > 5)
    // POR VENCER: si faltan 5 días o menos (0 <= días restantes <= 5)
    // VENCIDA: si la fecha de fin ya pasó (días restantes < 0)
    public String getEstadoCalculado() {
        if (fechaFin == null) {
            return "SIN MEMBRESÍA";
        }
        LocalDate hoy = LocalDate.now();
        long diasRestantes = ChronoUnit.DAYS.between(hoy, fechaFin);
        if (diasRestantes < 0) {
            return "VENCIDA";
        } else if (diasRestantes <= 5) {
            return "POR VENCER";
        } else {
            return "VIGENTE";
        }
    }

    public long getDiasRestantes() {
        if (fechaFin == null) {
            return 0;
        }
        return ChronoUnit.DAYS.between(LocalDate.now(), fechaFin);
    }

    // Getters y Setters
    public int getIdMembresia() {
        return idMembresia;
    }

    public void setIdMembresia(int idMembresia) {
        this.idMembresia = idMembresia;
    }

    public int getIdSocio() {
        return idSocio;
    }

    public void setIdSocio(int idSocio) {
        this.idSocio = idSocio;
    }

    public int getIdPlan() {
        return idPlan;
    }

    public void setIdPlan(int idPlan) {
        this.idPlan = idPlan;
    }

    public LocalDate getFechaInicio() {
        return fechaInicio;
    }

    public void setFechaInicio(LocalDate fechaInicio) {
        this.fechaInicio = fechaInicio;
    }

    public LocalDate getFechaFin() {
        return fechaFin;
    }

    public void setFechaFin(LocalDate fechaFin) {
        this.fechaFin = fechaFin;
    }

    public double getValorPagado() {
        return valorPagado;
    }

    public void setValorPagado(double valorPagado) {
        this.valorPagado = valorPagado;
    }

    public String getNombreSocio() {
        return nombreSocio;
    }

    public void setNombreSocio(String nombreSocio) {
        this.nombreSocio = nombreSocio;
    }

    public String getDocumentoSocio() {
        return documentoSocio;
    }

    public void setDocumentoSocio(String documentoSocio) {
        this.documentoSocio = documentoSocio;
    }

    public String getNombrePlan() {
        return nombrePlan;
    }

    public void setNombrePlan(String nombrePlan) {
        this.nombrePlan = nombrePlan;
    }
}
