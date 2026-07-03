/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Conexion;

import org.springframework.jdbc.datasource.DriverManagerDataSource;

/**
 *
 * @author Zarza
 */
public class ConexionBD {
    
    public DriverManagerDataSource conectar(){
        
        DriverManagerDataSource dataSource = new DriverManagerDataSource();
        dataSource.setDriverClassName("org.mariadb.jdbc.Driver");
        dataSource.setUrl("jdbc:mariadb://localhost:3306/cux"); //Aquí va el nombre de la base de datos, es este caso es "cux"
//        dataSource.setUrl("jdbc:mariadb://localhost:3306/cux?useUnicode=true&characterEncoding=UTF-8");
        dataSource.setUsername("username"); //Reemplazar por el nombre de ususario
        dataSource.setPassword("password"); //Reemplazar por la contraseña del usuario
        
        return dataSource;
    }
}
