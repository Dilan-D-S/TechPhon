<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registro de Cliente</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" 
          rel="stylesheet"
          integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" 
          crossorigin="anonymous">

    <!-- Tus estilos personalizados -->
    <link rel="stylesheet" href="css/estilos.css">
</head>

<body>
    <!-- ENCABEZADO Y MENÚ -->
    <header>
        <img src="Iconos/logoB1.jpg" alt="Logo del sitio">  <!-- opcional -->
        <h2>Smart Tech</h2>
    </header>

    <nav>
        <a href="index.jsp">Inicio</a>
        <a href="Productos1.jsp">Productos</a>
        <a href="Registro.jsp">Contacto</a>
        <a href="login.jsp">Login</a>
    </nav>

    <!-- CONTENIDO PRINCIPAL -->
    <div id="content">
        <section>
            <article class="formulario-registro">
                <h3>Registro de Nuevo Cliente</h3>

                <form action="respuesta1.jsp" method="post" >
                    <table class="tabla-registro">
                        <tr>
                            <td>Nombre:</td>
                            <td><input type="text" id="nombre" name="txtNombre" required></td>
                        </tr>

                        <tr>
                            <td>Cédula:</td>
                            <td><input type="text" id="cedula" name="txtCedula" maxlength="10" required></td>
                        </tr>

                        <tr>
                            <td>Estado Civil:</td>
                            <td>
                                <select id="estado" name="cmbEstado" class="form-select">
                                    <option value="2">Soltero</option>
                                    <option value="1">Casado</option>
                                    <option value="3">Divorciado</option>
                                    <option value="4">Viudo</option>
                                </select>
                            </td>
                        </tr>

                        <tr>
                            <td>Lugar de Residencia:</td>
                            <td>
                                <label><input type="radio" id="residencia" name="rdresidencia" value="Sur" required> Sur</label>
                                <label><input type="radio" id="residencia" name="rdresidencia" value="Norte"> Norte</label>
                                <label><input type="radio" id="residencia" name="rdresidencia" value="Centro"> Centro</label>
                            </td>
                        </tr>

                        <tr>
                            <td>Foto:</td>
                            <td><input type="file" id="foto" name="filefoto" accept=".jpg, .jpeg, .png"></td>
                        </tr>

                        <tr>
                            <td>Mes y Año de Nacimiento:</td>
                            <td>
                                <input type="month" id="fecha" name="mFecha">
                            </td>
                        </tr>

                        <tr>
                            <td>Color Favorito:</td>
                            <td><input type="color" id="color" name="cColor" value="#000000"></td>
                        </tr>

                        <tr>
                            <td>Correo:</td>
                            <td><input type="email" id="correo" name="correo" placeholder="ejemplo@email.com" required></td>
                        </tr>

                        <tr>
                            <td>Clave:</td>
                            <td><input type="password" id="clave" name="txtClave" required></td>
                        </tr>

                        <tr>
                            <td colspan="2" class="text-center botones">
                                <button type="submit" class="btn btn-primary">Enviar</button>
                                <button type="reset" class="btn btn-secondary">Restablecer</button>
                                <a href="respuesta1.jsp" class="btn btn-info">Ver registro</a>
                            </td>
                        </tr>
                    </table>
                </form>
            </article>
        </section>
    </div>

    <!-- PIE DE PÁGINA -->
    <footer>
        <p>© 2025 Mi Sistema Web - Todos los derechos reservados</p>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" 
            integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" 
            crossorigin="anonymous"></script>
</body>
</html>
