/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Entidad;

/**
 *
 * @author Zarza
 */
public class Grupo {
    
    private int idgrupo;
    private String nombre;
    private String turno;
    private int cantidad;

    public Grupo() {
    }

    public Grupo(int idgrupo, String nombre, String turno, int cantidad) {
        this.idgrupo = idgrupo;
        this.nombre = nombre;
        this.turno = turno;
        this.cantidad = cantidad;
    }

    public int getIdgrupo() {
        return idgrupo;
    }

    public void setIdgrupo(int idgrupo) {
        this.idgrupo = idgrupo;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getTurno() {
        return turno;
    }

    public void setTurno(String turno) {
        this.turno = turno;
    }

    public int getCantidad() {
        return cantidad;
    }

    public void setCantidad(int cantidad) {
        this.cantidad = cantidad;
    }
    
    
    
}
