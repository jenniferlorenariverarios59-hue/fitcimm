package modelo.dto;

public class  RecaudoPlanDTO {
    private int idPlan;
    private String nombrePlan;
    private int totalVentas;
    private double totalRecaudado;

    public RecaudoPlanDTO() {
    }

    public RecaudoPlanDTO(int idPlan, String nombrePlan, int totalVentas, double totalRecaudado) {
        this.idPlan = idPlan;
        this.nombrePlan = nombrePlan;
        this.totalVentas = totalVentas;
        this.totalRecaudado = totalRecaudado;
    }

    public int getIdPlan() {
        return idPlan;
    }

    public void setIdPlan(int idPlan) {
        this.idPlan = idPlan;
    }

    public String getNombrePlan() {
        return nombrePlan;
    }

    public void setNombrePlan(String nombrePlan) {
        this.nombrePlan = nombrePlan;
    }

    public int getTotalVentas() {
        return totalVentas;
    }

    public void setTotalVentas(int totalVentas) {
        this.totalVentas = totalVentas;
    }

    public double getTotalRecaudado() {
        return totalRecaudado;
    }

    public void setTotalRecaudado(double totalRecaudado) {
        this.totalRecaudado = totalRecaudado;
    }
}
