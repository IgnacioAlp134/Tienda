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
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <style>
            table, th, td {
                border: 1px solid black;
                border-collapse: collapse;
            }
        </style>
    </head>
    <body>
        <a href="productos-form.jsp">Registrar nuevo producto</a>
        <%
            List<Producto> productoList = (List<Producto>) request.getAttribute("productoList");
        %>
        <table>
            <tr>
                <th>ID</th>
                <th>Nombre</th>
                <th>Precio</th>
                <th>Stock</th>
            </tr>
            <% for (Producto producto : productoList) {%>
            <tr>
                <td><%=producto.getId()%></td>
                <td><%=producto.getNombre()%></td>
                <td><%=producto.getPrecio()%></td>
                <td><%=producto.getStock()%></td>
            </tr>
            <%}%>
        </table>
        <a href="index.jsp">Regresar</a>
    </body>
</html>
