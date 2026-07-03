/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Controlador;

import Conexion.ConexionBD;
import Entidad.Grupo;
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

public class ControladorGrupo {

    //Instancias
    ConexionBD con = new ConexionBD();
    JdbcTemplate jdbcTemplate = new JdbcTemplate(con.conectar());
    ModelAndView mav = new ModelAndView(); //Importar la de servlet
    
    //Crear método para obtener la vista del formulario
    @RequestMapping(value ="AltaGrupo.htm", method = RequestMethod.GET)
    public ModelAndView vistaAgregar(){
        
        mav.addObject(new Grupo());
        mav.setViewName("AltaGrupo");
        return mav;
    }
    
    //Método para agregar
    @RequestMapping(value ="AltaGrupo.htm", method = RequestMethod.POST)
    public ModelAndView Agregar(Grupo g){ //Letra "a" solo es una variable, la ocupamos para llamar los atributos 
        
        String sql = "INSERT INTO grupo VALUES (?,?,?,?)";
        this.jdbcTemplate.update(sql, g.getIdgrupo(), g.getNombre(), g.getTurno(), g.getCantidad());
        return new ModelAndView("redirect:/ListaGrupo.htm");
    }
    
    //Método para obtener la vista de editar
    
    int idgrupo;
    List datos;
    
    @RequestMapping(value="EditarGrupo.htm", method = RequestMethod.GET)
    public ModelAndView vistaEditar(HttpServletRequest request){
        
        idgrupo = Integer.parseInt(request.getParameter("idgrupo"));
        String sql = "SELECT * FROM grupo WHERE idgrupo = "+ idgrupo;
        datos = this.jdbcTemplate.queryForList(sql);
        mav.addObject("lista", datos);
        mav.setViewName("EditarGrupo");
        return mav;
    }
    
    //Método para la acción -> Actualizar
    
    @RequestMapping(value ="EditarGrupo.htm", method = RequestMethod.POST)
    public ModelAndView Editar(Grupo g){ //Letra "a" solo es una variable, la ocupamos para llamar los atributos 
        
        String sql = "UPDATE grupo SET nombre = ?, turno = ?, cantidad = ? WHERE idgrupo = ?";
        this.jdbcTemplate.update(sql, g.getNombre(), g.getTurno(), g.getCantidad(), idgrupo);
        return new ModelAndView("redirect:/ListaGrupo.htm");
    }
    
    //Método para la acción -> Listar
    @RequestMapping(value ="ListaGrupo.htm")
    public ModelAndView Listar(){
        
        String sql = "SELECT * FROM grupo";
        datos = this.jdbcTemplate.queryForList(sql);
        mav.addObject("lista", datos);
        mav.setViewName("ListaGrupo");
        return mav;
    
    }
    
    //Método para la acción -> Eliminar
    @RequestMapping(value="EliminarGrupo.htm")
    public ModelAndView Eliminar(HttpServletRequest request){
        
        idgrupo = Integer.parseInt(request.getParameter("idgrupo")); //Se obtiene la clave de la URL
        String sql = "DELETE FROM grupo WHERE idgrupo ="+ idgrupo;
        this.jdbcTemplate.update(sql);
        return new ModelAndView("redirect:/ListaGrupo.htm"); //Redirige a la lista actualizada
        
    }
   
}
