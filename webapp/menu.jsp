<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" session="true" import="com.productos.seguridad.*"%>
<%
    String usuario;
    HttpSession sesion = request.getSession();

    // Protección básica: si no está logueado redirige
    Boolean logged = (Boolean) sesion.getAttribute("logged");
    if (logged == null || !logged.booleanValue() || sesion.getAttribute("usuario") == null) {
%>
    <jsp:forward page="login.jsp">
        <jsp:param name="error" value="Debe registrarse en el sistema." />
    </jsp:forward>
<%
        return;
    } else {
        usuario = (String) sesion.getAttribute("usuario");

        // perfil guardado como entero en validarLogin.jsp
        Integer perfilObj = (Integer) sesion.getAttribute("perfil");
        int perfil = (perfilObj != null) ? perfilObj.intValue() : 2; // default cliente
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Sitio Privado</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/estilos.css">
</head>
<body>
    <header class="d-flex align-items-center p-3" style="background-color:#0046FF;color:#fff;">
        <img src="Iconos/logoB1.jpg" alt="Logo" width="60" height="60" style="margin-right:12px;">
        <div>
            <h1 class="h5 m-0">SMART TECH</h1>
            
        </div>
        <div class="ms-auto text-end">
            <div>Hola, <strong><%= usuario %></strong></div>
            <div><a href="cerrarSesion.jsp" class="btn btn-outline-light btn-sm mt-1">Cerrar sesión</a></div>
        </div>
    </header>

    <!-- Menú dinámico según rol -->
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
      <div class="container">
        <a class="navbar-brand" href="index.jsp">MiTienda</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav" aria-controls="mainNav">
          <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="mainNav">
          <ul class="navbar-nav me-auto mb-2 mb-lg-0">
            <%-- Enlaces comunes --%>
            <li class="nav-item"><a class="nav-link" href="index.jsp">Inicio</a></li>
            <li class="nav-item"><a class="nav-link" href="Productos1.jsp">Productos3D</a></li>

            <%-- Enlaces por perfil --%>
            <%
                if (perfil == 1) { // ADMIN
            %>
                <li class="nav-item"><a class="nav-link" href="AdminUser.jsp">Usuarios</a></li>
                <li class="nav-item"><a class="nav-link" href="bitacora.jsp">Bitácora</a></li>
            <%
                } else if (perfil == 2) { // CLIENTE
            %>
                <li class="nav-item"><a class="nav-link" href="carrito.jsp">Carrito</a></li>
            <%
                } else if (perfil == 3) { // EMPLEADO
            %>
                <li class="nav-item"><a class="nav-link" href="ofertas.jsp">Productos</a></li>
            <%
                }
            %>
          </ul>

          <%-- Zona de usuario/resumen (se muestra siempre) --%>
          <div class="d-flex align-items-center">
            <span class="me-3">Rol: 
                <strong>
                <%
                    String rolName = "Cliente";
                    if (perfil == 1) rolName = "Administrador";
                    else if (perfil == 2) rolName = "Cliente";
                    else if (perfil == 3) rolName = "Empleado";
                %>
                <%= rolName %>
                </strong>
            </span>
          </div>
        </div>
      </div>
    </nav>

    <!-- Contenido principal -->
    <div class="container mt-4">
        <div class="card shadow-sm">
            <div class="card-body">
                <h1 class="h4">Panel Privado</h1>
                <h4 class="mt-3">Bienvenido <%= usuario %></h4>
                <p>Rol asignado: <strong><%= rolName %></strong></p>
                <p>Fecha y hora de ingreso: <%= new java.util.Date() %></p>
                <hr/>
                <p class="text-muted">Usa el menú para navegar según tus permisos.</p>
            </div>
        </div>
    </div>

    <footer class="bg-light mt-5 p-4 text-center">
        <div class="container">
            <a href="#" class="text-decoration-none mx-2">Facebook</a>
            <a href="#" class="text-decoration-none mx-2">Instagram</a>
            <a href="#" class="text-decoration-none mx-2">TikTok</a>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<%
    } // cierre else sesión
%>
