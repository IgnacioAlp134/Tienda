package servlet.pckg.myapp;

import dao.pckg.myapp.ProductoDAO;
import Model.pckg.myapp.Producto;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/ProductoServlet")
public class ProductosServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if (action == null) action = "list";

        ProductoDAO dao = new ProductoDAO();

        switch (action) {
            case "edit" -> {
                int id = Integer.parseInt(request.getParameter("id"));
                Producto producto = dao.getProductoById(id);
                request.setAttribute("producto", producto);
                request.getRequestDispatcher("editar.jsp").forward(request, response);
            }
            case "delete" -> {
                int id = Integer.parseInt(request.getParameter("id"));
                dao.deleteProducto(id);
                response.sendRedirect("ProductoServlet");
            }
            default -> {
                List<Producto> productoList = dao.getAllProductos();
                request.setAttribute("productoList", productoList);
                request.getRequestDispatcher("lista.jsp").forward(request, response);
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        ProductoDAO dao = new ProductoDAO();

        String nombre = request.getParameter("txtNombre");
        double precio = Double.parseDouble(request.getParameter("txtPrecio"));
        int stock     = Integer.parseInt(request.getParameter("txtStock"));

        Producto producto = new Producto();
        producto.setNombre(nombre);
        producto.setPrecio(precio);
        producto.setStock(stock);

        if ("update".equals(action)) {
            int id = Integer.parseInt(request.getParameter("txtId"));
            producto.setId(id);
            dao.updateProducto(producto);
        } else {
            dao.insertProducto(producto);
        }

        response.sendRedirect("ProductoServlet");
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}