package apec.biblioteca.model;

public class Usuario {
    private int id;
    private String nombre;
    private String cedula;
    private String carnet;
    private String tipopersona;
    private String rol;
    private boolean estado;
    private String passwordHash;

    public Usuario() {
    }

    public Usuario(int id, String nombre, String cedula, String carnet, String tipopersona, String rol, boolean estado, String passwordHash) {
        this.id = id;
        this.nombre = nombre;
        this.cedula = cedula;
        this.carnet = carnet;
        this.tipopersona = tipopersona;
        this.rol = rol;
        this.estado = estado;
        this.passwordHash = passwordHash;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getCedula() {
        return cedula;
    }

    public void setCedula(String cedula) {
        this.cedula = cedula;
    }

    public String getCarnet() {
        return carnet;
    }

    public void setCarnet(String carnet) {
        this.carnet = carnet;
    }

    public String getTipopersona() {
        return tipopersona;
    }

    public void setTipopersona(String tipopersona) {
        this.tipopersona = tipopersona;
    }

    public String getRol() {
        return rol;
    }

    public void setRol(String rol) {
        this.rol = rol;
    }

    public boolean isEstado() {
        return estado;
    }

    public void setEstado(boolean estado) {
        this.estado = estado;
    }

    public String getPasswordHash() {
        return passwordHash;
    }

    public void setPasswordHash(String passwordHash) {
        this.passwordHash = passwordHash;
    }
}
