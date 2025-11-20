package com.productos.seguridad;

import java.sql.ResultSet;
import com.productos.datos.Conexion;

public class Usuario {

	private int id;
    private Integer perfil;
    private int estadoCivil;
    private String cedula;
    private String nombre;
    private String correo;
    private String clave;
	
	public boolean verificarUsuario(String ncorreo, String nclave)
	{
		boolean respuesta=false;
		String sentencia= "SELECT * FROM tb_usuario where correo_us='"+ncorreo+
		"' and clave_us='"+nclave+"';";
		try
		{
			ResultSet rs;
			Conexion clsCon=new Conexion();
			rs=clsCon.Consulta(sentencia);
			if(rs.next())
			{
			respuesta=true;
			this.setCorreo(ncorreo);
			this.setClave(nclave);
			Integer nperfil=(Integer)(rs.getObject(2));
			this.setPerfil(nperfil);
			this.setNombre(rs.getString(4));
			}
			else
			respuesta=false;
			rs.close();
		}
		catch(Exception ex)
		{
			System.out.println( ex.getMessage());
		}
		return respuesta;
	}
	// 1. Método para INSERTAR un nuevo usuario
    public boolean agregarUsuario(int idPer, int idEst, String nombre, String cedula, String correo, String clave) {
        boolean agregado = false;
        // Nota: Ajusta la cadena de conexión según tu clase Conexion
        String sql = "INSERT INTO tb_usuario (id_per, id_est, nombre_us, cedula_us, correo_us, clave_us) VALUES (" 
                   + idPer + ", " + idEst + ", '" + nombre + "', '" + cedula + "', '" + correo + "', '" + clave + "')";
        try {
            Conexion clsCon = new Conexion();
            clsCon.Ejecutar(sql); // O el nombre que tenga tu método void para inserts
            agregado = true;
        } catch (Exception e) {
            System.out.println("Error al insertar: " + e.getMessage());
        }
        return agregado;
    }

    // 2. Método para ELIMINAR usuario
    public boolean eliminarUsuario(int idUsuario) {
        boolean eliminado = false;
        String sql = "DELETE FROM tb_usuario WHERE id_us = " + idUsuario;
        try {
            Conexion clsCon = new Conexion();
            clsCon.Ejecutar(sql); // Ajusta según tu clase Conexion
            eliminado = true;
        } catch (Exception e) {
            System.out.println("Error al eliminar: " + e.getMessage());
        }
        return eliminado;
    }

    // 3. Método para LISTAR usuarios en formato HTML (Tabla)
    // Esto sigue el patrón de tu ejemplo "producto.mostrarTodosProductos()"
    public String mostrarUsuariosHTML() {
        StringBuilder html = new StringBuilder();
        String sql = "SELECT u.id_us, u.nombre_us, u.cedula_us, u.correo_us, p.descripcion_per " +
                     "FROM tb_usuario u " +
                     "JOIN tb_perfil p ON u.id_per = p.id_per " +
                     "ORDER BY u.id_us ASC";
        
        html.append("<table class='table table-hover align-middle'>");
        html.append("<thead class='table-dark'><tr><th>ID</th><th>Nombre</th><th>Cédula</th><th>Correo</th><th>Perfil</th><th>Acciones</th></tr></thead>");
        html.append("<tbody>");

        try {
            Conexion clsCon = new Conexion();
            ResultSet rs = clsCon.Consulta(sql);
            
            while (rs.next()) {
                html.append("<tr>");
                html.append("<td>").append(rs.getInt("id_us")).append("</td>");
                html.append("<td class='fw-bold'>").append(rs.getString("nombre_us")).append("</td>");
                html.append("<td>").append(rs.getString("cedula_us")).append("</td>");
                html.append("<td>").append(rs.getString("correo_us")).append("</td>");
                html.append("<td><span class='badge bg-info text-dark'>").append(rs.getString("descripcion_per")).append("</span></td>");
                html.append("<td>");
                // Formulario para eliminar (botón rojo)
                html.append("<form method='post' style='display:inline;' onsubmit='return confirm(\"¿Eliminar a " + rs.getString("nombre_us") + "?\");'>");
                html.append("<input type='hidden' name='action' value='eliminar_usuario'>");
                html.append("<input type='hidden' name='id_usuario' value='").append(rs.getInt("id_us")).append("'>");
                html.append("<button type='submit' class='btn btn-danger btn-sm'><i class='fas fa-trash'></i></button>");
                html.append("</form>");
                html.append("</td>");
                html.append("</tr>");
            }
            rs.close();
        } catch (Exception e) {
            html.append("<tr><td colspan='6'>Error cargando usuarios: ").append(e.getMessage()).append("</td></tr>");
        }
        html.append("</tbody></table>");
        return html.toString();
    }
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public Integer getPerfil() { return perfil; }
    public void setPerfil(Integer perfil) { this.perfil = perfil; }
    
    public int getEstadoCivil() { return estadoCivil; }
    public void setEstadoCivil(int estadoCivil) { this.estadoCivil = estadoCivil; }
    
    public String getCedula() { return cedula; }
    public void setCedula(String cedula) { this.cedula = cedula; }
    
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    
    public String getCorreo() { return correo; }
    public void setCorreo(String correo) { this.correo = correo; }
    
    public String getClave() { return clave; }
    public void setClave(String clave) { this.clave = clave; }
}
