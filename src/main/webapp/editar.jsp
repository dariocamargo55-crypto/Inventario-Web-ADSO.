<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.inventory.modelo.Producto"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Editar Producto</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 30px; background-color: #f0f0f0; }
            h1 { color: #333; }
            .formulario { background-color: white; padding: 30px; 
                          border-radius: 8px; max-width: 500px; }
            label { display: block; margin-top: 15px; font-weight: bold; }
            input { width: 100%; padding: 8px; margin-top: 5px; 
                    border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box; }
            .btn { margin-top: 20px; padding: 10px 20px; background-color: #2196F3; 
                   color: white; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; }
            .btn:hover { background-color: #1976D2; }
            .volver { display: inline-block; margin-top: 10px; color: #2196F3; }
        </style>
    </head>
    <body>
        <h1>Editar Producto</h1>
        <%
            Producto p = (Producto) request.getAttribute("producto");
        %>
        <div class="formulario">
            <form action="ProductoServlet" method="post">
                <input type="hidden" name="accion" value="actualizar">
                <input type="hidden" name="id" value="<%= p.getId() %>">

                <label>Nombre:</label>
                <input type="text" name="nombre" value="<%= p.getNombre() %>" required>

                <label>Descripcion:</label>
                <input type="text" name="descripcion" value="<%= p.getDescripcion() %>" required>

                <label>Precio:</label>
                <input type="number" name="precio" step="0.01" min="0" value="<%= p.getPrecio() %>" required>

                <label>Stock:</label>
                <input type="number" name="stock" min="0" value="<%= p.getStock() %>" required>

                <button type="submit" class="btn">Actualizar Producto</button>
            </form>
            <br>
            <a href="ProductoServlet?accion=listar" class="volver">← Volver a la lista</a>
        </div>
    </body>
</html>