<%-- 
    Document   : index.jsp
    Created on : Feb 17, 2026, 3:38:42 PM
    Author     : PC
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Tienda</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <nav class="navbar navbar-dark bg-dark px-3 mb-4">
            <span class="navbar-brand">🛒 Tienda</span>
        </nav>

        <div class="container">
            <div class="p-5 bg-light rounded mb-4">
                <h1 class="display-5 fw-bold">Bienvenido a la Tienda</h1>
                <p class="lead">Gestiona tus productos fácilmente.</p>
                <hr class="my-4">
                <a href="ProductoServlet" class="btn btn-primary btn-lg me-2">Ver productos</a>
                <a href="productos-form.jsp" class="btn btn-success btn-lg">Registrar producto</a>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
