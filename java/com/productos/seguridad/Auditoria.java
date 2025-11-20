package com.productos.seguridad; // Ajusta el paquete según tu proyecto

import java.sql.Timestamp;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class Auditoria {
    private int id;
    private String tabla;
    private String operacion;
    private String valorAnterior;
    private String valorNuevo;
    private Timestamp fecha;
    private String usuarioDb;

    // Constructor vacío y con campos
    public Auditoria() {}
    
    
    // Getters y Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTabla() { return tabla; }
    public void setTabla(String tabla) { this.tabla = tabla; }
    public String getOperacion() { return operacion; }
    public void setOperacion(String operacion) { this.operacion = operacion; }
    public String getValorAnterior() { return valorAnterior; }
    public void setValorAnterior(String valorAnterior) { this.valorAnterior = valorAnterior; }
    public String getValorNuevo() { return valorNuevo; }
    public void setValorNuevo(String valorNuevo) { this.valorNuevo = valorNuevo; }
    public Timestamp getFecha() { return fecha; }
    public void setFecha(Timestamp fecha) { this.fecha = fecha; }
    public String getUsuarioDb() { return usuarioDb; }
    public void setUsuarioDb(String usuarioDb) { this.usuarioDb = usuarioDb; }
}