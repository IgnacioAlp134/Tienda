<%-- 
    Document   : editar
    Created on : Feb 24, 2026, 1:08:27 PM
    Author     : PC
--%>

<%@page import="Model.pckg.myapp.Producto"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Editar Producto</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <nav class="navbar navbar-dark bg-dark px-3 mb-4">
            <span class="navbar-brand">🛒 Tienda</span>
        </nav>

        <div class="container" style="max-width: 500px;">
            <h2 class="mb-4">Editar Producto</h2>
            <%
                Producto producto = (Producto) request.getAttribute("producto");
            %>
            <form action="ProductoServlet" method="post">
                <input type="hidden" name="txtId" value="<%= producto.getId() %>">
                <input type="hidden" name="action" value="update">

                <div class="mb-3">
                    <label class="form-label">Nombre</label>
                    <input type="text" name="txtNombre" class="form-control" 
                           value="<%= producto.getNombre() %>" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Precio</label>
                    <input type="number" step="0.01" name="txtPrecio" class="form-control" 
                           value="<%= producto.getPrecio() %>" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Stock</label>
                    <input type="number" name="txtStock" class="form-control" 
                           value="<%= producto.getStock() %>" required>
                </div>

                <button type="submit" class="btn btn-success">Guardar cambios</button>
                <a href="ProductoServlet" class="btn btn-secondary">Cancelar</a>
            </form>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
