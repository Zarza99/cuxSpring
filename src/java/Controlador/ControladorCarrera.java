/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Controlador;

import Conexion.ConexionBD;
import Entidad.Carrera;
import java.util.List;
import javax.servlet.http.HttpServletRequest;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.servlet.ModelAndView;

/**
 *
 * @author Zarza
 */
public class ControladorCarrera {
    
     //Instancias
    ConexionBD con = new ConexionBD();
    JdbcTemplate jdbcTemplate = new JdbcTemplate(con.conectar());
    ModelAndView mav = new ModelAndView(); //Importar la de servlet
    
    //Crear método para obtener la vista del formulario
    @RequestMapping(value ="AltaCarrera.htm", method = RequestMethod.GET)
    public ModelAndView vistaAgregar(){
        
        mav.addObject(new Carrera());
        mav.setViewName("AltaCarrera");
        return mav;
    }
    
    //Método para agregar
    @RequestMapping(value ="AltaCarrera.htm", method = RequestMethod.POST)
    public ModelAndView Agregar(Carrera c){ //Letra "a" solo es una variable, la ocupamos para llamar los atributos 
        
        String sql = "INSERT INTO carrera VALUES (?,?)";
        this.jdbcTemplate.update(sql, c.getCodigo(), c.getNombre());
        return new ModelAndView("redirect:/ListaCarrera.htm");
    }
    
    //Método para obtener la vista de editar
    
    int codigo;
    List datos;
    
    @RequestMapping(value="EditarCarrera.htm", method = RequestMethod.GET)
    public ModelAndView vistaEditar(HttpServletRequest request){
        
        codigo = Integer.parseInt(request.getParameter("codigo"));
        String sql = "SELECT * FROM carrera WHERE codigo = "+ codigo;
        datos = this.jdbcTemplate.queryForList(sql);
        mav.addObject("lista", datos);
        mav.setViewName("EditarCarrera");
        return mav;
    }
    
    //Método para la acción -> Actualizar
    
    @RequestMapping(value ="EditarCarrera.htm", method = RequestMethod.POST)
    public ModelAndView Editar(Carrera a){ //Letra "a" solo es una variable, la ocupamos para llamar los atributos 
        
        String sql = "UPDATE carrera SET nombre = ? WHERE codigo= ?";
        this.jdbcTemplate.update(sql, a.getNombre(), codigo);
        return new ModelAndView("redirect:/ListaCarrera.htm");
    }
    
    //Método para la acción -> Listar
    @RequestMapping(value ="ListaCarrera.htm")
    public ModelAndView Listar(){
        
        String sql = "SELECT * FROM carrera";
        datos = this.jdbcTemplate.queryForList(sql);
        mav.addObject("lista", datos);
        mav.setViewName("ListaCarrera");
        return mav;
    
    }
    
    //Método para la acción -> Eliminar
    @RequestMapping(value="EliminarCarrera.htm")
    public ModelAndView Eliminar(HttpServletRequest request){
        
        codigo = Integer.parseInt(request.getParameter("codigo")); //Se obtiene la clave de la URL
        String sql = "DELETE FROM carrera WHERE codigo ="+ codigo;
        this.jdbcTemplate.update(sql);
        return new ModelAndView("redirect:/ListaCarrera.htm"); //Redirige a la lista actualizada
        
    }
    
}
