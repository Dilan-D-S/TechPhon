<%@ page contentType="text/html;charset=UTF-8" language="java" 
    import="com.productos.seguridad.Usuario" %>
<%
    // Configuración para caracteres latinos
    request.setCharacterEncoding("UTF-8");

    String mensaje = "";
    boolean registroExitoso = false;

    // Variables para mostrar (se inicializan vacías para evitar error si entras directo)
    String nombre = "";
    String cedula = "";
    String correo = "";
    
    // LOGICA DE GUARDADO EN BASE DE DATOS
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        try {
            // 1. Recibir datos que van a la BD
            nombre = request.getParameter("txtNombre");
            cedula = request.getParameter("txtCedula");
            correo = request.getParameter("correo");
            String clave = request.getParameter("txtClave");
            
            // Convertimos el estado civil a entero (ID)
            // Esto fallaba antes porque el formulario enviaba texto "Soltero" en vez de "1"
            int idEstadoCivil = Integer.parseInt(request.getParameter("cmbEstado"));
            
            // 2. Definir Perfil: 2 = CLIENTE (Fijo para registros web)
            int idPerfilCliente = 2; 

            // 3. Guardar en Base de Datos usando tu clase Usuario
            Usuario usuario = new Usuario();
            
            // IMPORTANTE: Este método debe existir en tu clase Usuario.java
            if (usuario.agregarUsuario(idPerfilCliente, idEstadoCivil, nombre, cedula, correo, clave)) {
                mensaje = "¡Usuario registrado exitosamente en la Base de Datos!";
                registroExitoso = true;
            } else {
                mensaje = "Error: No se pudo guardar. Es posible que la cédula o correo ya existan.";
            }
        } catch (NumberFormatException e) {
            mensaje = "Error de formato: El estado civil debe ser numérico. " + e.getMessage();
        } catch (Exception e) {
            mensaje = "Error técnico: " + e.getMessage();
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Respuesta del Registro</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
    <header>
        <h2>Estado del Registro</h2>
    </header>

    <nav>
        <a href="index.jsp">Inicio</a>
        <a href="Productos1.jsp">Productos</a>
        <a href="Registro.jsp">Registro</a>
        <a href="login.jsp">Login</a>
    </nav>

    <div id="content">
        <section>
            <article class="formulario-registro text-center">
                
                <!-- BLOQUE DE MENSAJE DE BASE DE DATOS -->
                <% if (!mensaje.isEmpty()) { %>
                    <div class="alert <%= registroExitoso ? "alert-success" : "alert-danger" %>">
                        <h4><%= mensaje %></h4>
                    </div>
                <% } %>

                <% if (registroExitoso) { %>
                    <h3 class="text-primary">Bienvenido, <%= nombre %></h3>
                    <p>Tus datos han sido almacenados correctamente.</p>
                    
                    <div class="card mx-auto" style="max-width: 500px; text-align: left;">
                        <div class="card-body">
                            <p><strong>Cédula:</strong> <%= cedula %></p>
                            <p><strong>Correo:</strong> <%= correo %></p>
                            <!-- Los campos extra (foto, color, etc) son solo visuales en el form, 
                                 no se muestran aquí porque no se guardaron en BD -->
                        </div>
                    </div>

                    <div class="mt-4">
                        <a href="login.jsp" class="btn btn-success btn-lg">Iniciar Sesión Ahora</a>
                    </div>
                <% } else { %>
                    <div class="mt-4">
                        <p>Ocurrió un problema al intentar guardar tus datos.</p>
                        <a href="Registro.jsp" class="btn btn-warning">Volver a intentar</a>
                    </div>
                <% } %>

            </article>
        </section>
    </div>

    <footer>
        <p>© 2025 Mi Sistema Web - Todos los derechos reservados</p>
    </footer>
</body>
</html>