<%-- 
    Document   : Lista
    Created on : Feb 17, 2026, 3:41:05 PM
    Author     : PC
--%>

<%@page import="java.util.List"%>
<%@page import="Model.pckg.myapp.Producto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Lista de Productos</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <nav class="navbar navbar-dark bg-dark px-3 mb-4">
            <span class="navbar-brand">🛒 Tienda</span>
        </nav>

        <div class="container">
            <h2 class="mb-3">Productos</h2>
            <a href="productos-form.jsp" class="btn btn-primary mb-3">+ Registrar nuevo producto</a>

            <table class="table table-striped table-hover">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Nombre</th>
                        <th>Precio</th>
                        <th>Stock</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        List<Producto> productoList = (List<Producto>) request.getAttribute("productoList");
                        for (Producto producto : productoList) {
                    %>
                    <tr>
                        <td><%= producto.getId() %></td>
                        <td><%= producto.getNombre() %></td>
                        <td><%= producto.getPrecio() %></td>
                        <td><%= producto.getStock() %></td>
                        <td>
                            <a href="ProductoServlet?action=edit&id=<%= producto.getId() %>" 
                               class="btn btn-warning btn-sm">Editar</a>

                            <a href="ProductoServlet?action=delete&id=<%= producto.getId() %>"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('¿Seguro que deseas eliminar este producto?')">
                               Eliminar
                            </a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>

            <a href="index.jsp" class="btn btn-secondary">Regresar</a>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
