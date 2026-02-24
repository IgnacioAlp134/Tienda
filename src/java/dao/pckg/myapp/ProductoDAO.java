package dao.pckg.myapp;

import db.pckg.myapp.Conexion;
import Model.pckg.myapp.Producto;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ProductoDAO {

    public List<Producto> getAllProductos() {
        List<Producto> productoList = new ArrayList<>();
        try {
            Conexion db = new Conexion();
            ResultSet rs = db.ExecuteQuery("SELECT * FROM productos");
            while (rs.next()) {
                Producto producto = new Producto();
                producto.setId(rs.getInt("id"));
                producto.setNombre(rs.getString("nombre"));
                producto.setPrecio(rs.getDouble("precio"));
                producto.setStock(rs.getInt("stock"));
                productoList.add(producto);
            }
            db.Close();
        } catch (SQLException ex) {
            System.getLogger(ProductoDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
        return productoList;
    }

    public void insertProducto(Producto producto) {
        try {
            Conexion db = new Conexion();
            String sql = "INSERT INTO productos (nombre, precio, stock) VALUES (?, ?, ?)";
            PreparedStatement ps = db.getConnection().prepareStatement(sql);
            ps.setString(1, producto.getNombre());
            ps.setDouble(2, producto.getPrecio());
            ps.setInt(3, producto.getStock());
            ps.executeUpdate();
            db.Close();
        } catch (SQLException ex) {
            System.getLogger(ProductoDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public void updateProducto(Producto producto) {
        try {
            Conexion db = new Conexion();
            String sql = "UPDATE productos SET nombre=?, precio=?, stock=? WHERE id=?";
            PreparedStatement ps = db.getConnection().prepareStatement(sql);
            ps.setString(1, producto.getNombre());
            ps.setDouble(2, producto.getPrecio());
            ps.setInt(3, producto.getStock());
            ps.setInt(4, producto.getId());
            ps.executeUpdate();
            db.Close();
        } catch (SQLException ex) {
            System.getLogger(ProductoDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public void deleteProducto(int id) {
        try {
            Conexion db = new Conexion();
            String sql = "DELETE FROM productos WHERE id=?";
            PreparedStatement ps = db.getConnection().prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
            db.Close();
        } catch (SQLException ex) {
            System.getLogger(ProductoDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
    }

    public Producto getProductoById(int id) {
        Producto producto = null;
        try {
            Conexion db = new Conexion();
            String sql = "SELECT * FROM productos WHERE id=?";
            PreparedStatement ps = db.getConnection().prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                producto = new Producto();
                producto.setId(rs.getInt("id"));
                producto.setNombre(rs.getString("nombre"));
                producto.setPrecio(rs.getDouble("precio"));
                producto.setStock(rs.getInt("stock"));
            }
            db.Close();
        } catch (SQLException ex) {
            System.getLogger(ProductoDAO.class.getName()).log(System.Logger.Level.ERROR, (String) null, ex);
        }
        return producto;
    }
}