package controller.pckg.myapp;

import db.pckg.myapp.Conexion;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import Model.pckg.myapp.Producto;

public class ProductoDAO {

    public List<Producto> getAllProductos() {
        try {
            List<Producto> productoList = new ArrayList<>();
            Conexion db = new Conexion();
            ResultSet rs = db.ExecuteQuery("SELECT * FROM productos;");
            while (rs.next()) {
                Producto producto = new Producto();
                producto.setId(rs.getInt("id"));
                producto.setNombre(rs.getString("nombre"));
                producto.setPrecio(rs.getDouble("precio"));
                producto.setStock(rs.getInt("stock"));
                productoList.add(producto);
            }
            db.Close();
            return productoList;
        } catch (SQLException ex) {
            System.getLogger(ProductoDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
            return null;
        }
    }

    public void insertProducto(Producto producto) {
        Conexion db = new Conexion();
        String sql = "INSERT INTO productos (nombre, precio, stock) "
                   + "VALUES ('" + producto.getNombre() + "', "
                   + producto.getPrecio() + ", "
                   + producto.getStock() + ");";
        db.ExecuteUpdate(sql);
        db.Close();
    }
}