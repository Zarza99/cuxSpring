<%-- 
    Document   : AltaAlumnos
    Created on : 16/08/2025, 02:01:46 PM
    Author     : Zarza
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>CUX</title>
    </head>
    <body>
        <div class="container mt-4 col-lg-4">
            <div class="card border-info">
                <div class="card-header bg-info">
                    <h3 class="text-center text-white">Registro de alumno</h3>
                </div>
                <div class="card-body">
                    <div class="text-right">
                        <a href="ListaAlumnos.htm" class="btn btn-primary"><i class="fa-solid fa-arrow-left-long"></i> Regresar</a>
                    </div>
                    <form method="POST">
                        <label>Número de cuenta:</label>
                        <input type="text" name="cuenta" class="form-control">
                        <label>Nombre(s):</label>
                        <input type="text" name="nombre" class="form-control">
                        <label>Apellido paterno:</label>
                        <input type="text" name="paterno" class="form-control">
                        <label>Apellido materno:</label>
                        <input type="text" name="materno" class="form-control">
                        <label>Fecha de nacimiento:</label>
                        <input type="date" name="fechaNac" class="form-control">
                        <label>E-mail:</label>
                        <input type="text" name="correo" class="form-control">
                        <label>Número de contacto:</label>
                        <input type="tel" name="celular" class="form-control">
                        <label>Código de carrera:</label>
                        <input type="number" name="codigo" class="form-control"><br>
                        <div class="text-center">
                            <button type="success" class="btn btn-success"><i class="fa-solid fa-user-plus"></i><br>Agregar</button>
                        </div>
                    </form>
                    
                </div>
            </div>
            
        </div>
    </body>
</html>