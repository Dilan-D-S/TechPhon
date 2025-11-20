package com.productos.seguridad;

import java.sql.ResultSet;
import java.sql.SQLException;
import com.productos.datos.Conexion;

public class Pagina {
    private int id;
    private String nombre;
    private String path;
    
    public String mostrarMenu(Integer nperfil) {
        String menu = "<nav class='navbar navbar-expand-lg navbar-light bg-light'>";
        menu += "<div class='container-fluid'>";
        menu += "<div class='collapse navbar-collapse' id='navbarNav'>";
        menu += "<ul class='navbar-nav'>";
        
        String sql = "SELECT * FROM tb_pagina pag, tb_perfil per, tb_perfilpagina pper " +
                    "WHERE pag.id_pag=pper.id_pag AND pper.id_per=per.id_per " +
                    "AND pper.id_per=" + nperfil;
        Conexion con = new Conexion();
        ResultSet rs = null;
        try {
            rs = con.Consulta(sql);
            while (rs.next()) {
                menu += "<li class='nav-item'>";
                menu += "<a class='nav-link' href='" + rs.getString("path_pag") + 
                        "' accesskey='" + rs.getInt("id_pag") + "'>" + 
                        rs.getString("description_pag") + "</a>";
                menu += "</li>";
            }
        } catch (SQLException e) {
            System.out.print(e.getMessage());
        }
        
        menu += "</ul>";
        menu += "</div>";
        menu += "</div>";
        menu += "</nav>";
        return menu;
    }
    
    // Getters y Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    
    public String getPath() { return path; }
    public void setPath(String path) { this.path = path; }
}