<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" session="true" import="com.productos.seguridad.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Login del Sistema</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header">
                        <h3 class="text-center">Login del sistema</h3>
                    </div>
                    <div class="card-body">
                        <%
                        if(request.getParameter("error") != null) {
                            out.println("<div class='alert alert-danger'>" + 
                                       request.getParameter("error") + "</div>");
                        }
                        %>
                        
                        <form action="validarLogin.jsp" method="post">
                            <div class="mb-3">
                                <label for="usuario" class="form-label">Correo electrónico:</label>
                                <input type="email" class="form-control" id="usuario" name="usuario" required>
                                
                            </div>
                            <div class="mb-3">
                                <label for="clave" class="form-label">Clave:</label>
                                <input type="password" class="form-control" id="clave" name="clave" required>
                            </div>
                            <button type="submit" class="btn btn-primary w-100">Ingresar</button>
                        </form>
                        
                        <div class="mt-3 text-center">
                            <a href="Registro.jsp" class="text-decoration-none">Registrarse</a> | 
                            <a href="#" class="text-decoration-none">Cambio clave</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>