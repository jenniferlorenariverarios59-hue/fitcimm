package modelo;

import java.time.LocalDate;
import java.util.Date;

public class Socio {
    public int Id;
    public String Documento;
    public String Nombre;
    public String Apellido;
    public String Telefono;
    public String Correo;
    public LocalDate FechaNacimiento;
    public boolean Activo;

    public Socio() {

    }

    public Socio(int id, String documento, String nombre, String apellido, String telefono, String correo, LocalDate fechaNacimiento, boolean activo) {
        Id = id;
        Documento = documento;
        Nombre = nombre;
        Apellido = apellido;
        Telefono = telefono;
        Correo = correo;
        FechaNacimiento = fechaNacimiento;
        Activo = activo;
    }

    public int getId() {
        return Id;
    }

    public void setId(int id) {
        Id = id;
    }

    public String getDocumento() {
        return Documento;
    }

    public void setDocumento(String documento) {
        Documento = documento;
    }

    public String getNombre() {
        return Nombre;
    }

    public void setNombre(String nombre) {
        Nombre = nombre;
    }

    public String getApellido() {
        return Apellido;
    }

    public void setApellido(String apellido) {
        Apellido = apellido;
    }

    public String getTelefono() {
        return Telefono;
    }

    public void setTelefono(String telefono) {
        Telefono = telefono;
    }

    public String getCorreo() {
        return Correo;
    }

    public void setCorreo(String correo) {
        Correo = correo;
    }

    public LocalDate getFechaNacimiento() {
        return FechaNacimiento;
    }

    public void setFechaNacimiento(LocalDate fechaNacimiento) {
        FechaNacimiento = fechaNacimiento;
    }

    public boolean isActivo() {
        return Activo;
    }

    public void setActivo(boolean activo) {
        Activo = activo;
    }
}
