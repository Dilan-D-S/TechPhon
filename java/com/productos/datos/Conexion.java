package com.productos.datos;

import java.sql.*;

public class Conexion {
    private String driver;
    private String user;
    private String pwd;
    private String cadena;
    private Connection con;
    
    public Conexion() {
        this.driver = "org.postgresql.Driver";
        this.user = "alumno";
        this.pwd = "alumno";
        //this.cadena = "jdbc:postgresql://localhost:5432/RegistroP";
        this.cadena = "jdbc:postgresql://172.17.42.121:5432/bd_phone";
        this.con = this.crearConexion();
        
    }
    
    public Connection crearConexion() {
        try {
            Class.forName(driver);
            con = DriverManager.getConnection(cadena, user, pwd);
        } catch (ClassNotFoundException | SQLException e) {
            System.out.println("Error en conexión: " + e.getMessage());
        }
        return con;
    }
    
    public ResultSet Consulta(String sql) {
        ResultSet rs = null;
        try {
            Statement st = con.createStatement();
            rs = st.executeQuery(sql);
        } catch (SQLException e) {
            System.out.println("Error en consulta: " + e.getMessage());
        }
        return rs;
    }
    
    public boolean Ejecutar(String sql) {
        try {
            Statement st = con.createStatement();
            st.executeUpdate(sql);
            return true;
        } catch (SQLException e) {
            System.out.println("Error en ejecución: " + e.getMessage());
            return false;
        }
    }
    
    public void cerrarConexion() {
        try {
            if (con != null && !con.isClosed()) {
                con.close();
            }
        } catch (SQLException e) {
            System.out.println("Error al cerrar conexión: " + e.getMessage());
        }
    }
}