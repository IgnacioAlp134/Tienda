<%-- 
    Document   : Productos-form
    Created on : Feb 17, 2026, 3:40:49 PM
    Author     : PC
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Registrar Producto</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <nav class="navbar navbar-dark bg-dark px-3 mb-4">
            <span class="navbar-brand">🛒 Tienda</span>
        </nav>

        <div class="container" style="max-width: 500px;">
            <h2 class="mb-4">Registrar nuevo producto</h2>

            <form method="POST" action="ProductoServlet">
                <div class="mb-3">
                    <label class="form-label">Nombre</label>
                    <input type="text" name="txtNombre" class="form-control" placeholder="Nombre del producto" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Precio</label>
                    <input type="number" step="0.01" name="txtPrecio" class="form-control" placeholder="0.00" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">Stock</label>
                    <input type="number" name="txtStock" class="form-control" placeholder="0" required>
                </div>

                <button type="submit" class="btn btn-primary">Guardar</button>
                <a href="index.jsp" class="btn btn-secondary">Cancelar</a>
            </form>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
