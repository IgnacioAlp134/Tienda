<%-- 
    Document   : Productos-form
    Created on : Feb 17, 2026, 3:40:49 PM
    Author     : PC
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        <h1>Registrar nuevo producto</h1>
        <form method="POST" action="ProductoServlet">
            Nombre:
            <input type="text" name="txtNombre" /><br>
            Precio:
            <input type="text" name="txtPrecio" /><br>
            Stock:
            <input type="text" name="txtStock" /><br>
            <button type="submit">Guardar</button>
        </form>
    </body>
</html>
