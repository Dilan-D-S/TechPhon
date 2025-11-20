package com.productos.seguridad;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.productos.datos.Conexion; // ✔ IMPORT CORRECTO

public class AuditoriaDAO {

    public List<Auditoria> obtenerBitacora() {
        List<Auditoria> lista = new ArrayList<>();

        try {
            Conexion con = new Conexion();
            Connection cn = con.crearConexion();

            if (cn == null) {
                System.out.println("❌ ERROR: La conexión es null");
                return lista;
            }

            String sql = "SELECT id_aud, tabla_aud, operacion_aud, "
                       + "valoranterior_aud, valornuevo_aud, fecha_aud, usuario_aud "
                       + "FROM auditoria.tb_auditoria ORDER BY id_aud DESC";

            PreparedStatement ps = cn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Auditoria a = new Auditoria();
                a.setId(rs.getInt("id_aud"));
                a.setTabla(rs.getString("tabla_aud"));
                a.setOperacion(rs.getString("operacion_aud"));
                a.setValorAnterior(rs.getString("valoranterior_aud"));
                a.setValorNuevo(rs.getString("valornuevo_aud"));
                a.setFecha(rs.getTimestamp("fecha_aud"));
                a.setUsuarioDb(rs.getString("usuario_aud"));

                lista.add(a);
            }

            rs.close();
            ps.close();
            cn.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }
}
