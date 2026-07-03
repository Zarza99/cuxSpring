<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
    "http://www.w3.org/TR/html4/loose.dtd">

<!DOCTYPE html>
<html lang="es">
<head>
    
    <meta charset="UTF-8">
    <title>Escuela Spring Web MVC project</title>

    <!-- Favicon -->
    <!--<link rel="icon" type="image/png" href="https://cdn-icons-png.flaticon.com/512/3135/3135715.png">-->
    <link rel="icon" type="image/png" href="https://cdn-icons-png.flaticon.com/512/4207/4207247.png">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: flex-start;
            min-height: 100vh;
            /* Fondo con imagen y degradado */
            background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)),
                        url('https://sic.cultura.gob.mx/images/62647') no-repeat center center fixed;
            background-size: cover;
        }

        .container {
            background: rgba(255, 255, 255, 0.9);
            margin-top: 50px;
            padding: 30px 50px;
            border-radius: 12px;
            box-shadow: 0px 4px 12px rgba(0,0,0,0.25);
            text-align: center;
        }

        h2 {
            color: #198754;
            font-size: 36px;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-bottom: 10px;
        }
        
        h2::after {
            content: "";
            display: block;
            width: 100px;
            height: 4px;
            background: #198754;
            margin: 10px auto 0;
            border-radius: 2px;
        }

        .section {
            margin-bottom: 30px;
        }

        h3 {
            color: #444;
            margin-bottom: 15px;
        }

        a {
            display: inline-block;
            width: 220px;
            margin: 10px;
            padding: 12px 20px;
            text-decoration: none;
            background: linear-gradient(135deg, #198754, #157347);
            color: white;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            box-shadow: 0 4px 8px rgba(0,0,0,.2);
            transition: all .3s ease;
        }
        

/* Separación entre el icono y el texto */
        a i {
            margin-right: 8px;
        }
        
        a:hover {
            background: linear-gradient(135deg, #157347, #146c43);
            transform: translateY(-3px);
            box-shadow: 0 6px 12px rgba(0,0,0,.3);
        }
    </style>
</head>

<body>
    <div class="container">
        <h2>OPCIONES</h2>

        <div class="section">
            <a href="ListaAsignatura.htm"><i class="bi bi-book-fill"></i>Lista de asignaturas</a>
        </div>

        <div class="section">
            <a href="ListaAlumnos.htm"><i class="bi bi-people-fill"></i>Lista de alumnos</a>
        </div>

        <div class="section">
            <a href="ListaCarrera.htm"><i class="bi bi-mortarboard-fill"></i>Lista de carreras</a>
        </div>
        
        <div class="section">
            <a href="ListaGrupo.htm"><i class="bi bi-collection-fill"></i>Lista de grupos</a>
        </div>
    </div>
</body>
</html>
