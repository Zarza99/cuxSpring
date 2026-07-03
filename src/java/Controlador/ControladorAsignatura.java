/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Controlador;

import Conexion.ConexionBD;
import Entidad.Asignatura;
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

public class ControladorAsignatura {

    //Instancias
    ConexionBD con = new ConexionBD();
    JdbcTemplate jdbcTemplate = new JdbcTemplate(con.conectar());
    ModelAndView mav = new ModelAndView(); //Importar la de servlet
    
    //Crear método para obtener la vista del formulario
    @RequestMapping(value ="AltaAsignatura.htm", method = RequestMethod.GET)
    public ModelAndView vistaAgregar(){
        
        mav.addObject(new Asignatura());
        mav.setViewName("AltaAsignatura");
        return mav;
    }
    
    //Método para agregar
    @RequestMapping(value ="AltaAsignatura.htm", method = RequestMethod.POST)
    public ModelAndView Agregar(Asignatura a){ //Letra "a" solo es una variable, la ocupamos para llamar los atributos 
        
        String sql = "INSERT INTO asignatura VALUES (?,?,?,?)";
        this.jdbcTemplate.update(sql, a.getClave(), a.getNombre(), a.getCreditos(), a.getHoras());
        return new ModelAndView("redirect:/ListaAsignatura.htm");
    }
    
    //Método para obtener la vista de editar
    
    int clave;
    List datos;
    
    @RequestMapping(value="EditarAsignatura.htm", method = RequestMethod.GET)
    public ModelAndView vistaEditar(HttpServletRequest request){
        
        clave = Integer.parseInt(request.getParameter("clave"));
        String sql = "SELECT * FROM asignatura WHERE clave = "+ clave;
        datos = this.jdbcTemplate.queryForList(sql);
        mav.addObject("lista", datos);
        mav.setViewName("EditarAsignatura");
        return mav;
    }
    
    //Método para la acción -> Actualizar
    
    @RequestMapping(value ="EditarAsignatura.htm", method = RequestMethod.POST)
    public ModelAndView Editar(Asignatura a){ //Letra "a" solo es una variable, la ocupamos para llamar los atributos 
        
        String sql = "UPDATE asignatura SET nombre = ?, creditos = ?, horas = ? WHERE clave = ?";
        this.jdbcTemplate.update(sql, a.getNombre(), a.getCreditos(), a.getHoras(), clave);
        return new ModelAndView("redirect:/ListaAsignatura.htm");
    }
    
    //Método para la acción -> Listar
    @RequestMapping(value ="ListaAsignatura.htm")
    public ModelAndView Listar(){
        
        String sql = "SELECT * FROM asignatura";
        datos = this.jdbcTemplate.queryForList(sql);
        mav.addObject("lista", datos);
        mav.setViewName("ListaAsignatura");
        return mav;
    
    }
    
    //Método para la acción -> Eliminar
    @RequestMapping(value="EliminarAsignatura.htm")
    public ModelAndView Eliminar(HttpServletRequest request){
        
        clave = Integer.parseInt(request.getParameter("clave")); //Se obtiene la clave de la URL
        String sql = "DELETE FROM asignatura WHERE clave ="+ clave;
        this.jdbcTemplate.update(sql);
        return new ModelAndView("redirect:/ListaAsignatura.htm"); //Redirige a la lista actualizada
        
    }
    
}
