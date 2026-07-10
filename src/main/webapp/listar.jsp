<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.inventory.modelo.Producto"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Lista de Productos</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 30px; background-color: #f0f0f0; }
            h1 { color: #333; }
            table { width: 100%; border-collapse: collapse; background-color: white; }
            th { background-color: #4CAF50; color: white; padding: 10px; }
            td { padding: 10px; border: 1px solid #ddd; text-align: center; }
            tr:hover { background-color: #f5f5f5; }
            .btn { padding: 5px 10px; color: white; border-radius: 3px; text-decoration: none; }
            .editar { background-color: #2196F3; }
            .eliminar { background-color: #f44336; }
            .agregar { display: inline-block; margin: 15px 0; padding: 10px 20px;
                       background-color: #4CAF50; color: white; text-decoration: none; border-radius: 5px; }
        </style>
    </head>
    <body>
        <h1>Lista de Productos - Inventory</h1>
        <a href="agregar.jsp" class="agregar">+ Agregar Producto</a>
        <a href="index.jsp" class="agregar" style="background-color:#555;">Inicio</a>

        <table>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Descripcion</th>
                <th>Precio</th>
                <th>Stock</th>
                <th>Acciones</th>
            </tr>
            <%
                List<Producto> lista = (List<Producto>) request.getAttribute("lista");
                if (lista != null) {
                    for (Producto p : lista) {
            %>
            <tr>
                <td><%= p.getId() %></td>
                <td><%= p.getNombre() %></td>
                <td><%= p.getDescripcion() %></td>
                <td>$<%= p.getPrecio() %></td>
                <td><%= p.getStock() %></td>
                <td>
                    <a href="ProductoServlet?accion=editar&id=<%= p.getId() %>" class="btn editar">Editar</a>
                    <a href="ProductoServlet?accion=eliminar&id=<%= p.getId() %>"
                       class="btn eliminar"
                       onclick="return confirm('¿Eliminar este producto?')">Eliminar</a>
                </td>
            </tr>
            <%
                    }
                }
            %>
        </table>
    </body>
</html>