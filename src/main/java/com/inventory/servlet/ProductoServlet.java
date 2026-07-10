package com.inventory.servlet;

import com.inventory.dao.ProductoDAO;
import com.inventory.modelo.Producto;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * Servlet principal para la gestion de productos.
 * Maneja las operaciones CRUD a traves de peticiones HTTP.
 * @author Angela Carvajal Ortiz y Dario Bustamante Camargo
 */
@WebServlet("/ProductoServlet")
public class ProductoServlet extends HttpServlet {

    private final ProductoDAO dao = new ProductoDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";

        switch (accion) {
            case "listar" -> {
                List<Producto> lista = dao.consultarTodos();
                request.setAttribute("lista", lista);
                request.getRequestDispatcher("listar.jsp").forward(request, response);
            }
            case "editar" -> {
                int id = Integer.parseInt(request.getParameter("id"));
                Producto producto = dao.consultarPorId(id);
                request.setAttribute("producto", producto);
                request.getRequestDispatcher("editar.jsp").forward(request, response);
            }
            case "eliminar" -> {
                int id = Integer.parseInt(request.getParameter("id"));
                dao.eliminar(id);
                response.sendRedirect("ProductoServlet?accion=listar");
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion.equals("insertar")) {
            Producto p = new Producto();
            p.setNombre(request.getParameter("nombre"));
            p.setDescripcion(request.getParameter("descripcion"));
            p.setPrecio(Double.parseDouble(request.getParameter("precio")));
            p.setStock(Integer.parseInt(request.getParameter("stock")));
            boolean resultado = dao.insertar(p);
            System.out.println("Resultado insertar: " + resultado);
            if (!resultado) {
                System.out.println("ERROR: No se pudo insertar el producto");
            }

        } else if (accion.equals("actualizar")) {
            Producto p = new Producto();
            p.setId(Integer.parseInt(request.getParameter("id")));
            p.setNombre(request.getParameter("nombre"));
            p.setDescripcion(request.getParameter("descripcion"));
            p.setPrecio(Double.parseDouble(request.getParameter("precio")));
            p.setStock(Integer.parseInt(request.getParameter("stock")));
            dao.actualizar(p);
        }

        response.sendRedirect("ProductoServlet?accion=listar");
    }
}