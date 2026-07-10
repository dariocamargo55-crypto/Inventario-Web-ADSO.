<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Sistema Inventory</title>
        <style>
            body { font-family: Arial, sans-serif; text-align: center; margin-top: 100px; background-color: #f0f0f0; }
            h1 { color: #333; }
            .btn { display: inline-block; padding: 15px 30px; margin: 10px;
                   background-color: #4CAF50; color: white; text-decoration: none;
                   border-radius: 5px; font-size: 18px; }
            .btn:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Sistema de Gestion de Inventario</h1>
        <h3>Ficha 3186706 - SENA - Angela Carvajal Ortiz y Dario Bustamante Camargo</h3>
        <br>
        <a href="ProductoServlet?accion=listar" class="btn">Ver Productos</a>
        <a href="agregar.jsp" class="btn">Agregar Producto</a>
    </body>
</html>