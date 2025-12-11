package apec.biblioteca.model;

public class Libro {
    private int id;
    private String descripcion;
    private String isbn;
    private int tipoBibliografiaId;
    private int autorId;
    private int editoraId;
    private int anioPublicacion;
    private int cienciaId;
    private int idiomaId;
    private boolean estado;

    public Libro() {
    }

    public Libro(int id, String descripcion, String isbn, int tipoBibliografiaId, int autorId, int editoraId, int anioPublicacion, int cienciaId, int idiomaId, boolean estado) {
        this.id = id;
        this.descripcion = descripcion;
        this.isbn = isbn;
        this.tipoBibliografiaId = tipoBibliografiaId;
        this.autorId = autorId;
        this.editoraId = editoraId;
        this.anioPublicacion = anioPublicacion;
        this.cienciaId = cienciaId;
        this.idiomaId = idiomaId;
        this.estado = estado;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public String getIsbn() {
        return isbn;
    }

    public void setIsbn(String isbn) {
        this.isbn = isbn;
    }

    public int getTipoBibliografiaId() {
        return tipoBibliografiaId;
    }

    public void setTipoBibliografiaId(int tipoBibliografiaId) {
        this.tipoBibliografiaId = tipoBibliografiaId;
    }

    public int getAutorId() {
        return autorId;
    }

    public void setAutorId(int autorId) {
        this.autorId = autorId;
    }

    public int getEditoraId() {
        return editoraId;
    }

    public void setEditoraId(int editoraId) {
        this.editoraId = editoraId;
    }

    public int getAnioPublicacion() {
        return anioPublicacion;
    }

    public void setAnioPublicacion(int anioPublicacion) {
        this.anioPublicacion = anioPublicacion;
    }

    public int getCienciaId() {
        return cienciaId;
    }

    public void setCienciaId(int cienciaId) {
        this.cienciaId = cienciaId;
    }

    public int getIdiomaId() {
        return idiomaId;
    }

    public void setIdiomaId(int idiomaId) {
        this.idiomaId = idiomaId;
    }

    public boolean isEstado() {
        return estado;
    }

    public void setEstado(boolean estado) {
        this.estado = estado;
    }
}
