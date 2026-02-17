package controller.pckg.myapp;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import Model.pckg.myapp.Producto;

@WebServlet("/ProductoServlet")
public class ProductoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        ProductoDAO dao = new ProductoDAO();
        List<Producto> productoList = dao.getAllProductos();
        request.setAttribute("productoList", productoList);
        request.getRequestDispatcher("lista.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String nombre = request.getParameter("txtNombre");
        String precio = request.getParameter("txtPrecio");
        String stock  = request.getParameter("txtStock");
        Producto producto = new Producto();
        producto.setNombre(nombre);
        producto.setPrecio(Double.parseDouble(precio));
        producto.setStock(Integer.parseInt(stock));
        ProductoDAO dao = new ProductoDAO();
        dao.insertProducto(producto);
        response.sendRedirect("ProductoServlet");
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}