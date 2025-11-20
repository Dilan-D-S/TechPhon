package com.productos.negocio;

import com.productos.datos.Conexion;
import java.sql.*;

public class Producto {
    private int id;
    private int idCategoria;
    private String nombre;
    private int cantidad;
    private double precio;
    private double precioOferta;
    private double descuento;
    private String fechaFinOferta;
    private byte[] foto;
    
    public boolean crearProducto(String nombre, int idCategoria, double precio, int cantidad, String descripcion) {
        String sql = "INSERT INTO tb_producto (nombre_pr, id_cat, precio_pr, cantidad_pr, descripcion_pr) VALUES (?, ?, ?, ?, ?)";
        
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, nombre);
            ps.setInt(2, idCategoria);
            ps.setDouble(3, precio);
            ps.setInt(4, cantidad);
            ps.setString(5, descripcion);
            
            int filas = ps.executeUpdate();
            return filas > 0;
            
        } catch (SQLException e) {
            System.out.println("Error al crear producto: " + e.getMessage());
            return false;
        }
    }
    public boolean eliminarProducto(int idProducto) {
        String sql = "DELETE FROM tb_producto WHERE id_pr = ?";
        
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, idProducto);
            int filas = ps.executeUpdate();
            return filas > 0;
            
        } catch (SQLException e) {
            System.out.println("Error al eliminar producto: " + e.getMessage());
            return false;
        }
    }
    public String reporteProducto() {
        StringBuilder sb = new StringBuilder();
        sb.append("<table class='table table-striped'>");
        sb.append("<thead><tr><th>ID</th><th>Nombre</th><th>Categoría</th><th>Cantidad</th><th>Precio</th><th>Imagen</th><th>Acciones</th></tr></thead>");
        sb.append("<tbody>");
        Conexion cx = new Conexion();
        Connection con = cx.getConexion();
        if (con == null) return "<p class='text-danger'>Error: no hay conexión a BD</p>";
        String sql = "SELECT id, nombre, categoria, cantidad, precio, imagen FROM productos ORDER BY id DESC";
        try (Statement st = con.createStatement(); ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                int id = rs.getInt("id");
                String nombre = rs.getString("nombre");
                int categoria = rs.getInt("categoria");
                int cantidad = rs.getInt("cantidad");
                double precio = rs.getDouble("precio");
                String imagen = rs.getString("imagen");
                sb.append("<tr>");
                sb.append("<td>").append(id).append("</td>");
                sb.append("<td>").append(nombre).append("</td>");
                sb.append("<td>").append(categoria).append("</td>");
                sb.append("<td>").append(cantidad).append("</td>");
                sb.append("<td>$").append(String.format("%.2f", precio)).append("</td>");
                if (imagen != null && !imagen.trim().isEmpty()) {
                    sb.append("<td><img src='").append(imagen).append("' alt='img' style='width:60px;height:auto;'></td>");
                } else {
                    sb.append("<td>-</td>");
                }
                // Acciones: editar (puedes crear) y eliminar (va a eliminarProducto.jsp)
                sb.append("<td>");
                sb.append("<a class='btn btn-sm btn-warning me-1' href='editarProducto.jsp?id=").append(id).append("'><i class='fa fa-edit'></i></a>");
                sb.append("<form style='display:inline' id='formEliminar_").append(id).append("' method='post' action='eliminarProducto.jsp'>");
                sb.append("<input type='hidden' name='id' value='").append(id).append("'>");
                sb.append("<button type='button' class='btn btn-sm btn-danger' onclick=\"if(confirm('Eliminar producto ID ").append(id).append(" - ").append(nombre).append("?')) document.getElementById('formEliminar_").append(id).append("').submit();\"><i class='fa fa-trash'></i></button>");
                sb.append("</form>");
                sb.append("</td>");
                sb.append("</tr>");
            }
        } catch (Exception e) {
            e.printStackTrace();
            sb.append("<tr><td colspan='7' class='text-danger'>Error al cargar productos</td></tr>");
        } finally {
            try { con.close(); } catch (Exception e) {}
        }
        sb.append("</tbody></table>");
        return sb.toString();
    }
    // Método para crear oferta
    public boolean crearOferta(int idProducto, double descuento, String fechaFin) {
        String sql = "UPDATE tb_producto SET descuento_pr = ?, fecha_fin_oferta_pr = ? WHERE id_pr = ?";
        
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setDouble(1, descuento);
            ps.setString(2, fechaFin);
            ps.setInt(3, idProducto);
            
            int filas = ps.executeUpdate();
            return filas > 0;
            
        } catch (SQLException e) {
            System.out.println("Error al crear oferta: " + e.getMessage());
            return false;
        }
    }
    
    // Método para eliminar oferta
    public boolean eliminarOferta(int idProducto) {
        String sql = "UPDATE tb_producto SET descuento_pr = NULL, fecha_fin_oferta_pr = NULL WHERE id_pr = ?";
        
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, idProducto);
            int filas = ps.executeUpdate();
            return filas > 0;
            
        } catch (SQLException e) {
            System.out.println("Error al eliminar oferta: " + e.getMessage());
            return false;
        }
    }
    
    // Método para mostrar productos para ofertas (select)
    public String mostrarProductosParaOfertas() {
        StringBuilder html = new StringBuilder();
        String sql = "SELECT p.id_pr, p.nombre_pr, p.precio_pr, c.descripcion_cat " +
                    "FROM tb_producto p " +
                    "LEFT JOIN tb_categoria c ON p.id_cat = c.id_cat " +
                    "WHERE p.descuento_pr IS NULL OR p.descuento_pr = 0 " +
                    "ORDER BY p.nombre_pr";
        
        try {
            Conexion con = new Conexion();
            ResultSet rs = con.Consulta(sql);
            
            while (rs != null && rs.next()) {
                html.append("<option value='").append(rs.getInt("id_pr"))
                    .append("'>").append(rs.getString("nombre_pr"))
                    .append(" - $").append(rs.getDouble("precio_pr"))
                    .append(" (").append(rs.getString("descripcion_cat")).append(")")
                    .append("</option>");
            }
            
        } catch (SQLException e) {
            System.out.println("Error en mostrarProductosParaOfertas: " + e.getMessage());
        }
        
        return html.toString();
    }
    
    // Método para mostrar ofertas activas
    public String mostrarOfertasActivas() {
        StringBuilder html = new StringBuilder();
        String sql = "SELECT p.id_pr, p.nombre_pr, p.precio_pr, p.descuento_pr, " +
                    "p.fecha_fin_oferta_pr, c.descripcion_cat, " +
                    "(p.precio_pr * (1 - p.descuento_pr/100)) as precio_final " +
                    "FROM tb_producto p " +
                    "LEFT JOIN tb_categoria c ON p.id_cat = c.id_cat " +
                    "WHERE p.descuento_pr IS NOT NULL AND p.descuento_pr > 0 " +
                    "AND (p.fecha_fin_oferta_pr IS NULL OR p.fecha_fin_oferta_pr >= CURRENT_DATE) " +
                    "ORDER BY p.descuento_pr DESC";
        
        try {
            Conexion con = new Conexion();
            ResultSet rs = con.Consulta(sql);
            
            html.append("<div class='row'>");
            
            while (rs != null && rs.next()) {
                int id = rs.getInt("id_pr");
                String nombre = rs.getString("nombre_pr");
                double precioOriginal = rs.getDouble("precio_pr");
                double descuento = rs.getDouble("descuento_pr");
                double precioFinal = rs.getDouble("precio_final");
                String categoria = rs.getString("descripcion_cat");
                String fechaFin = rs.getString("fecha_fin_oferta_pr");
                
                html.append("<div class='col-md-6 col-lg-4 mb-4'>")
                    .append("<div class='card h-100 position-relative'>")
                    .append("<span class='offer-badge'>-" + descuento + "%</span>")
                    .append("<div class='card-body'>")
                    .append("<h6 class='card-title'>").append(nombre).append("</h6>")
                    .append("<p class='card-text'><small class='text-muted'>").append(categoria).append("</small></p>")
                    .append("<div class='mb-2'>")
                    .append("<span class='price-original me-2'>$").append(String.format("%.2f", precioOriginal)).append("</span>")
                    .append("<span class='price-offer'>$").append(String.format("%.2f", precioFinal)).append("</span>")
                    .append("</div>")
                    .append("<p class='text-success'><small><i class='fas fa-clock me-1'></i>Válido hasta: ").append(fechaFin).append("</small></p>")
                    .append("</div>")
                    .append("<div class='card-footer bg-transparent'>")
                    .append("<form method='post' id='eliminarForm_").append(id).append("' class='d-inline'>")
                    .append("<input type='hidden' name='action' value='eliminar_oferta'>")
                    .append("<input type='hidden' name='id_producto' value='").append(id).append("'>")
                    .append("<button type='button' class='btn btn-outline-danger btn-sm' onclick=\"confirmarEliminacion(").append(id).append(",'").append(nombre).append("')\">")
                    .append("<i class='fas fa-times me-1'></i>Eliminar Oferta")
                    .append("</button>")
                    .append("</form>")
                    .append("</div>")
                    .append("</div>")
                    .append("</div>");
            }
            
            html.append("</div>");
            
        } catch (SQLException e) {
            System.out.println("Error en mostrarOfertasActivas: " + e.getMessage());
        }
        
        return html.toString();
    }
    
    // Método para mostrar todos los productos
    public String mostrarTodosProductos() {
        StringBuilder html = new StringBuilder();
        String sql = "SELECT p.id_pr, p.nombre_pr, p.precio_pr, p.cantidad_pr, " +
                    "p.descuento_pr, p.fecha_fin_oferta_pr, c.descripcion_cat, " +
                    "CASE WHEN p.descuento_pr IS NOT NULL THEN (p.precio_pr * (1 - p.descuento_pr/100)) ELSE p.precio_pr END as precio_final " +
                    "FROM tb_producto p " +
                    "LEFT JOIN tb_categoria c ON p.id_cat = c.id_cat " +
                    "ORDER BY p.descuento_pr DESC NULLS LAST, p.nombre_pr";
        
        try {
            Conexion con = new Conexion();
            ResultSet rs = con.Consulta(sql);
            
            html.append("<div class='table-responsive'>")
                .append("<table class='table table-striped table-hover'>")
                .append("<thead class='table-dark'>")
                .append("<tr>")
                .append("<th>Producto</th>")
                .append("<th>Categoría</th>")
                .append("<th>Precio Original</th>")
                .append("<th>Descuento</th>")
                .append("<th>Precio Final</th>")
                .append("<th>Stock</th>")
                .append("<th>Estado Oferta</th>")
                .append("</tr>")
                .append("</thead>")
                .append("<tbody>");
            
            while (rs != null && rs.next()) {
                String nombre = rs.getString("nombre_pr");
                double precioOriginal = rs.getDouble("precio_pr");
                Double descuento = rs.getObject("descuento_pr") != null ? rs.getDouble("descuento_pr") : null;
                double precioFinal = rs.getDouble("precio_final");
                int stock = rs.getInt("cantidad_pr");
                String categoria = rs.getString("descripcion_cat");
                String fechaFin = rs.getString("fecha_fin_oferta_pr");
                
                html.append("<tr>")
                    .append("<td><strong>").append(nombre).append("</strong></td>")
                    .append("<td>").append(categoria).append("</td>")
                    .append("<td>$").append(String.format("%.2f", precioOriginal)).append("</td>");
                
                if (descuento != null && descuento > 0) {
                    html.append("<td><span class='badge bg-danger'>-").append(descuento).append("%</span></td>")
                        .append("<td><strong class='text-success'>$").append(String.format("%.2f", precioFinal)).append("</strong></td>")
                        .append("<td>").append(stock).append("</td>")
                        .append("<td><span class='badge bg-warning text-dark'>Activa</span><br><small>Hasta: ").append(fechaFin).append("</small></td>");
                } else {
                    html.append("<td>-</td>")
                        .append("<td>$").append(String.format("%.2f", precioFinal)).append("</td>")
                        .append("<td>").append(stock).append("</td>")
                        .append("<td><span class='badge bg-secondary'>Sin oferta</span></td>");
                }
                
                html.append("</tr>");
            }
            
            html.append("</tbody></table></div>");
            
        } catch (SQLException e) {
            System.out.println("Error en mostrarTodosProductos: " + e.getMessage());
        }
        
        return html.toString();
    }
    
    public Producto cargarProducto(int idProducto) {
        String sql = "SELECT * FROM tb_producto WHERE id_pr = ?";
        Producto producto = new Producto();
        
        try (Connection con = new Conexion().crearConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, idProducto);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                producto.setId(rs.getInt("id_pr"));
                producto.setIdCategoria(rs.getInt("id_cat"));
                producto.setNombre(rs.getString("nombre_pr"));
                producto.setPrecio(rs.getDouble("precio_pr"));
                producto.setCantidad(rs.getInt("cantidad_pr"));
                producto.setDescripcion(rs.getString("descripcion_pr"));
                producto.setDescuento(rs.getDouble("descuento_pr"));
                producto.setFechaFinOferta(rs.getString("fecha_fin_oferta_pr"));
            }
        } catch (SQLException e) {
            System.out.println("Error al cargar producto: " + e.getMessage());
        }
        
        return producto;
    }
    // Getters y Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getIdCategoria() { return idCategoria; }
    public void setIdCategoria(int idCategoria) { this.idCategoria = idCategoria; }
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    public int getCantidad() { return cantidad; }
    public void setCantidad(int cantidad) { this.cantidad = cantidad; }
    public double getPrecio() { return precio; }
    public void setPrecio(double precio) { this.precio = precio; }
    public double getPrecioOferta() { return precioOferta; }
    public void setPrecioOferta(double precioOferta) { this.precioOferta = precioOferta; }
    public double getDescuento() { return descuento; }
    public void setDescuento(double descuento) { this.descuento = descuento; }
    public String getFechaFinOferta() { return fechaFinOferta; }
    public void setFechaFinOferta(String fechaFinOferta) { this.fechaFinOferta = fechaFinOferta; }
    public byte[] getFoto() { return foto; }
    public void setFoto(byte[] foto) { this.foto = foto; }
}