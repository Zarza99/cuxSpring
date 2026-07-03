<%-- 
    Document   : ListaCarrera
    Created on : 23/08/2025, 12:17:45 AM
    Author     : Zarza
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
    <head>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Lista General</title>
    </head>
    <body>
        <div class="container mp-4">
            <div class="card border-info">
                <div class="card-header bg-info text-white text-center">
                    <h4>Lista de Carreras</h4>
                    <div style="float: left">
                        <a href="index.htm" class="btn btn-outline-light">
                            Menú principal
                        </a>
                    </div>
                    <div style="float: right">
                        <a href="AltaCarrera.htm" class="btn btn-outline-light">
                            Agregar Carrera
                        </a>
                    </div>
                </div>
                <div class="card-body">
                    <table class="table table-hover">
                        <thead class="text-center">
                            <tr>
                                <th>Código</th>
                                <th>Nombre</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="dato" items="${lista}">
                                <tr>
                                    <td>${dato.codigo}</td>
                                    <td>${dato.nombre}</td>
                                    <td>
                                        <a href="EditarCarrera.htm?codigo=${dato.codigo}" class="btn btn-warning"><i class="fa-solid fa-pen-to-square"></i><br>Actualizar</a>
                                        <a href="EliminarCarrera.htm?codigo=${dato.codigo}" class="btn btn-danger"><i class="fa-solid fa-trash"></i><br>Eliminar</a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </body>
</html>
