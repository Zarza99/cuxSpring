<%-- 
    Document   : AltaAsignatura
    Created on : 16/08/2025, 01:56:23 PM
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
                    <h3 class="text-center text-white">Nueva Asignatura</h3>
                </div>
                <div class="card-body">
                    <div class="text-right">
                        <a href="ListaAsignatura.htm" class="btn btn-primary"><i class="fa-solid fa-arrow-left-long"></i> Regresar</a>
                    </div>
                    <form method="POST">
                        <label>Clave:</label>
                        <input type="text" name="clave" class="form-control">
                        <label>Asignatura:</label>
                        <input type="text" name="nombre" class="form-control">
                        <label>Créditos:</label>
                        <input type="number" name="creditos" class="form-control">
                        <label>Horas:</label>
                        <input type="number" name="horas" class="form-control"><br>
                        <div class="text-center">
                            <button type="success" class="btn btn-success"><i class="fa-solid fa-plus"></i><br>Agregar</button>
                        </div>
                    </form>
                    
                </div>
            </div>
            
        </div>
    </body>
</html>
