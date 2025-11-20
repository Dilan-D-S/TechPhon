<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Respuesta del Registro</title>

    <!-- Bootstrap (para mantener coherencia visual) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" 
          rel="stylesheet"
          integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB"
          crossorigin="anonymous">

    <!-- Tu hoja de estilos -->
    <link rel="stylesheet" href="estilos.css">
</head>

<body>
    <!-- Encabezado -->
    <header>
        <h2>Datos Registrados</h2>
    </header>

    <nav>
        <a href="index.jsp">Inicio</a>
        <a href="productos.jsp">Productos</a>
        <a href="registro.jsp">Registro</a>
        <a href="#">Contacto</a>
    </nav>

    <div id="content">
        <section>
            <article class="formulario-registro">
                <h3 class="text-primary text-center">Información del Usuario</h3>

                <%
                    // Captura de datos enviados desde registro.jsp
                    String nombre = request.getParameter("txtNombre");
                    String cedula = request.getParameter("txtCedula");
                    String estado = request.getParameter("cmbEstado");
                    String residencia = request.getParameter("rdresidencia");
                    String foto = request.getParameter("filefoto");
                    String fecha = request.getParameter("mFecha");
                    String color = request.getParameter("cColor");
                    String correo = request.getParameter("correo");
                    String clave = request.getParameter("txtClave");
                %>

                <table class="tabla-registro">
                    <tr>
                        <td><strong>Nombre:</strong></td>
                        <td><%=nombre%></td>
                    </tr>

                    <tr>
                        <td><strong>Cédula:</strong></td>
                        <td><%=cedula%></td>
                    </tr>

                    <tr>
                        <td><strong>Estado Civil:</strong></td>
                        <td><%=estado%></td>
                    </tr>

                    <tr>
                        <td><strong>Residencia:</strong></td>
                        <td><%=residencia%></td>
                    </tr>

                    <tr>
                        <td><strong>Archivo de Foto:</strong></td>
                        <td>El archivo seleccionado para foto del perfil es:
                            <u><%=foto%></u>
                        </td>
                    </tr>

                    <tr>
                        <td><strong>Fecha de Nacimiento:</strong></td>
                        <td>
                            El año y mes de nacimiento son:
                            <strong><%=fecha%></strong>
                        </td>
                    </tr>

                    <tr>
                        <td><strong>Color Favorito:</strong></td>
                        <td>
                            <font color="<%=color%>">Este es tu color favorito</font>
                        </td>
                    </tr>

                    <tr>
                        <td><strong>Correo:</strong></td>
                        <td><%=correo%></td>
                    </tr>

                    <tr>
                        <td><strong>Clave:</strong></td>
                        <td><%=clave%></td>
                    </tr>
                </table>

                <div class="text-center mt-4">
                    <a href="registro.jsp" class="btn btn-primary">Volver al registro</a>
                </div>
            </article>
        </section>
    </div>

    <footer>
        <p>© 2025 Mi Sistema Web - Todos los derechos reservados</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" 
            integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
            crossorigin="anonymous"></script>
</body>
</html>
