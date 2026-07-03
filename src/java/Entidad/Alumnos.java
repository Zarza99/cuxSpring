/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Entidad;

import java.text.SimpleDateFormat;
import java.util.Date;

/**
 *
 * @author Zarza
 */
public class Alumnos {
    Date dt = new Date();
    SimpleDateFormat newFecha = new SimpleDateFormat("yyyy-MM-dd");
    
    private int cuenta;
    private String nombre;
    private String paterno;
    private String materno;
    private String fechaNac = newFecha.format(dt);
    private String correo;
    private long celular;
    private int codigo;

    public Alumnos() {
    }

    //Método constructor compuesto
    //Se genera dando 2 veces ctrl + espacio + enter

    public Alumnos(int cuenta, String nombre, String paterno, String materno, String correo, long celular, int codigo) {
        this.cuenta = cuenta;
        this.nombre = nombre;
        this.paterno = paterno;
        this.materno = materno;
        this.correo = correo;
        this.celular = celular;
        this.codigo = codigo;
    }
    
    //Get & Set

    public int getCuenta() {
        return cuenta;
    }

    public void setCuenta(int cuenta) {
        this.cuenta = cuenta;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getPaterno() {
        return paterno;
    }

    public void setPaterno(String paterno) {
        this.paterno = paterno;
    }

    public String getMaterno() {
        return materno;
    }

    public void setMaterno(String materno) {
        this.materno = materno;
    }

    public String getFechaNac() {
        return fechaNac;
    }

    public void setFechaNac(String fechaNac) {
        this.fechaNac = fechaNac;
    }

    public String getCorreo() {
        return correo;
    }

    public void setCorreo(String correo) {
        this.correo = correo;
    }

    public long getCelular() {
        return celular;
    }

    public void setCelular(long celular) {
        this.celular = celular;
    }

    public int getCodigo() {
        return codigo;
    }

    public void setCodigo(int codigo) {
        this.codigo = codigo;
    }
    
}
