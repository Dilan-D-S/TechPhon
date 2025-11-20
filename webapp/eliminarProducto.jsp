<%@ page contentType="text/html;charset=ISO-8859-1" language="java" pageEncoding="ISO-8859-1" %>
<%@ page import="com.productos.negocio.Producto" %>
<%
    String id = request.getParameter("id");
    if (id == null) {
        response.sendRedirect("ofertas.jsp?msg=ID+no+proporcionado");
        return;
    }

    // (Opcional) chequear sesión y rol
    HttpSession ses = request.getSession(false);
    if (ses == null || ses.getAttribute("usuario") == null) {
        response.sendRedirect("login.jsp?error=Debe+iniciar+sesion");
        return;
    }

    Producto p = new Producto();
    boolean ok = p.eliminarProducto(Integer.parseInt(id));

    if (ok) {
        response.sendRedirect("ofertas.jsp?msg=Producto+eliminado+correctamente");
    } else {
        response.sendRedirect("ofertas.jsp?msg=Error+al+eliminar+producto");
    }
%>
