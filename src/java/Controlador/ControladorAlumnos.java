/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Controlador;

import Conexion.ConexionBD;
import Entidad.Alumnos;
import java.util.List;
import javax.servlet.http.HttpServletRequest;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.servlet.ModelAndView;

/**
 *
 * @author Zarza
 */
@Controller

public class ControladorAlumnos {
    
    //Instancias
    ConexionBD con = new ConexionBD();
    JdbcTemplate jdbcTemplate = new JdbcTemplate(con.conectar());
    ModelAndView mav = new ModelAndView(); //Importar la de servlet
    
    //Crear método para obtener la vista del formulario
    @RequestMapping(value ="AltaAlumnos.htm", method = RequestMethod.GET)
    public ModelAndView vistaAgregar(){
        
        mav.addObject(new Alumnos());
        mav.setViewName("AltaAlumnos");
        return mav;
    }
    
    //Método para agregar
    @RequestMapping(value ="AltaAlumnos.htm", method = RequestMethod.POST)
    public ModelAndView Agregar(Alumnos a){ //Letra "a" solo es una variable, la ocupamos para llamar los atributos 
        
        String sql = "INSERT INTO alumnos VALUES (?,?,?,?,?,?,?,?)";
        this.jdbcTemplate.update(sql, a.getCuenta(), a.getNombre(),a.getPaterno(), a.getMaterno(), a.getFechaNac(), a.getCorreo(), a.getCelular(), a.getCodigo());
        return new ModelAndView("redirect:/ListaAlumnos.htm");
    }
    
    //Método para obtener la vista de editar
    
    int cuenta;
    List datos;
    
    @RequestMapping(value="EditarAlumnos.htm", method = RequestMethod.GET)
    public ModelAndView vistaEditar(HttpServletRequest request){
        
        cuenta = Integer.parseInt(request.getParameter("cuenta"));
        String sql = "SELECT * FROM alumnos WHERE cuenta = "+ cuenta;
        datos = this.jdbcTemplate.queryForList(sql);
        mav.addObject("lista", datos);
        mav.setViewName("EditarAlumnos");
        return mav;
    }
    
    //Método para la acción -> Actualizar
    
    @RequestMapping(value ="EditarAlumnos.htm", method = RequestMethod.POST)
    public ModelAndView Editar(Alumnos a){ //Letra "a" solo es una variable, la ocupamos para llamar los atributos 
        
        String sql = "UPDATE alumnos SET nombre = ?, paterno = ?, materno = ?, fechaNac = ?, correo = ?, celular = ?, codigo = ? WHERE cuenta = ?";
        this.jdbcTemplate.update(sql, a.getNombre(), a.getPaterno(), a.getMaterno(), a.getFechaNac(), a.getCorreo(), a.getCelular(), a.getCodigo(), cuenta);
        return new ModelAndView("redirect:/ListaAlumnos.htm");
    }
    
    //Método para la acción -> Listar
    @RequestMapping(value ="ListaAlumnos.htm")
    public ModelAndView Listar(){
        
        String sql = "SELECT * FROM alumnos";
        datos = this.jdbcTemplate.queryForList(sql);
        mav.addObject("lista", datos);
        mav.setViewName("ListaAlumnos");
        return mav;
    
    }
     
    //Método para la acción -> Eliminar
    @RequestMapping(value="EliminarAlumno.htm")
    public ModelAndView Eliminar(HttpServletRequest request){
        
        cuenta = Integer.parseInt(request.getParameter("cuenta")); //Se obtiene la clave de la URL
        String sql = "DELETE FROM alumnos WHERE cuenta ="+ cuenta;
        this.jdbcTemplate.update(sql);
        return new ModelAndView("redirect:/ListaAlumnos.htm"); //Redirige a la lista actualizada
        
    }

}
