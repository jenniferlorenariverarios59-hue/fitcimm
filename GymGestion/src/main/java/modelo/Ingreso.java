package modelo;

import java.util.Date;
import java.util.Timer;

public class Ingreso {
    public int Id;
    public int IdSocio;
    public Date FechaIngreso;
    public Timer HoraIngreso;

    public Ingreso(int id, int idSocio, Date fechaIngreso, Timer horaIngreso) {
        Id = id;
        IdSocio = idSocio;
        FechaIngreso = fechaIngreso;
        HoraIngreso = horaIngreso;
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

    public Date getFechaIngreso() {
        return FechaIngreso;
    }

    public void setFechaIngreso(Date fechaIngreso) {
        FechaIngreso = fechaIngreso;
    }

    public Timer getHoraIngreso() {
        return HoraIngreso;
    }

    public void setHoraIngreso(Timer horaIngreso) {
        HoraIngreso = horaIngreso;
    }
}
