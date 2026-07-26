package modelo;

import java.util.Date;

public class Membresia {
    public int Id;
    public int IdSocio;
    public int IdPlan;
    public Date FechaInicio;
    public Date FechaFin;
    public double ValoPagado;

    public Membresia(int id, int idSocio, int idPlan, Date fechaInicio, Date fechaFin, double valoPagado) {
        Id = id;
        IdSocio = idSocio;
        IdPlan = idPlan;
        FechaInicio = fechaInicio;
        FechaFin = fechaFin;
        ValoPagado = valoPagado;
    }

    public int getId() {
        return Id;
    }

    public void setId(int id) {
        Id = id;
    }

    public int getIdSocio() {
        return IdSocio;
    }

    public void setIdSocio(int idSocio) {
        IdSocio = idSocio;
    }

    public int getIdPlan() {
        return IdPlan;
    }

    public void setIdPlan(int idPlan) {
        IdPlan = idPlan;
    }

    public Date getFechaInicio() {
        return FechaInicio;
    }

    public void setFechaInicio(Date fechaInicio) {
        FechaInicio = fechaInicio;
    }

    public Date getFechaFin() {
        return FechaFin;
    }

    public void setFechaFin(Date fechaFin) {
        FechaFin = fechaFin;
    }

    public double getValoPagado() {
        return ValoPagado;
    }

    public void setValoPagado(double valoPagado) {
        ValoPagado = valoPagado;
    }
}
