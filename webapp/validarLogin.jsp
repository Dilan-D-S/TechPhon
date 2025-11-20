<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" session="true" import="com.productos.seguridad.*"%>
<%
    Usuario usuario = new Usuario();
    String nlogin = request.getParameter("usuario");
    String nclave = request.getParameter("clave");

    HttpSession sesion = request.getSession(); // Se crea la variable de sesión
    boolean respuesta = usuario.verificarUsuario(nlogin, nclave);

    if (respuesta) {
        // Guardamos en sesión la info necesaria
        // nombre de usuario visible
        sesion.setAttribute("usuario", usuario.getNombre() != null ? usuario.getNombre() : nlogin);

        // perfil puede venir como string o numero; normalizamos en mayúsculas/entero
        // perfil puede venir como Integer o String -> lo convertimos a String seguro
		Object perfilObjRaw = usuario.getPerfil();  // puede ser Integer o String
		String perfilRaw = "";
		
		if (perfilObjRaw != null) {
		    perfilRaw = perfilObjRaw.toString();  
		}


        // Guardamos el valor original por si lo necesitas
        sesion.setAttribute("perfilRaw", perfilRaw);

        // Normalizamos a un código entero:
        // 1 = ADMIN, 2 = CLIENTE, 3 = EMPLEADO (ajusta según tu DB)
        int perfilCode = 0;
        try {
            perfilCode = Integer.parseInt(perfilRaw);
        } catch (NumberFormatException e) {
            // si no es número, comparamos por texto
            String p = perfilRaw.trim().toLowerCase();
            if (p.equals("admin") || p.equals("administrator") || p.equals("administrador")) perfilCode = 1;
            else if (p.equals("cliente") || p.equals("client") || p.equals("user")) perfilCode = 2;
            else if (p.equals("empleado") || p.equals("employee") || p.equals("staff")) perfilCode = 3;
            else perfilCode = 2; // por defecto cliente
        }

        sesion.setAttribute("perfil", perfilCode);

        // Marcador de sesión iniciada
        sesion.setAttribute("logged", true);

        // Redirige a la página de menú
        response.sendRedirect("menu.jsp");
    } else {
%>
    <jsp:forward page="login.jsp">
        <jsp:param name="error" value="Datos incorrectos.<br>Vuelva a intentarlo." />
    </jsp:forward>
<%
    }
%>
