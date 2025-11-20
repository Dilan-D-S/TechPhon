<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" session="true" 
    import="com.productos.seguridad.*,com.productos.seguridad.*, java.util.List, java.util.ArrayList"%>
    
<%-- IMPORTANTE: Asegúrate de importar tu clase DAO aquí, ej: import com.tuproyecto.dao.AuditoriaDAO; --%>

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

        // perfil guardado como entero
        Integer perfilObj = (Integer) sesion.getAttribute("perfil");
        int perfil = (perfilObj != null) ? perfilObj.intValue() : 2; 

        // VALIDACIÓN DE SEGURIDAD: Solo el Admin (perfil 1) debería ver esto
        if (perfil != 1) {
            response.sendRedirect("index.jsp");
            return;
        }
        
        // LÓGICA PARA OBTENER DATOS (Simulada, debes llamar a tu DAO real)
        // AuditoriaDAO dao = new AuditoriaDAO();
        // List<Auditoria> logs = dao.obtenerBitacora();
        
        // NOTA: Como no tengo tu código Java compilado, crearé una lista vacía para que no de error al compilar
        // Debes descomentar las líneas de arriba y borrar la lista dummy de abajo cuando tengas tu DAO.
        AuditoriaDAO dao = new AuditoriaDAO();
		List<Auditoria> logs = dao.obtenerBitacora(); 
		
        // logs = dao.obtenerBitacora(); <--- AQUÍ LLAMARÍAS A TU BASE DE DATOS
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Bitácora de Auditoría</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="css/estilos.css">
<style>
    .valor-col { font-size: 0.85em; max-width: 250px; word-wrap: break-word; }
    .badge-op { font-size: 0.9em; }
</style>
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

    <nav class="navbar navbar-expand-lg navbar-light bg-light">
      <div class="container">
        <a class="navbar-brand" href="index.jsp">MiTienda</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#mainNav">
          <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="mainNav">
          <ul class="navbar-nav me-auto mb-2 mb-lg-0">
            <li class="nav-item"><a class="nav-link" href="index.jsp">Inicio</a></li>
            <li class="nav-item"><a class="nav-link" href="Productos1.jsp">Productos3D</a></li>

            <% if (perfil == 1) { // ADMIN %>
                <li class="nav-item"><a class="nav-link" href="AdminUser.jsp">Usuarios</a></li>
                <li class="nav-item"><a class="nav-link active" href="bitacora.jsp">Bitácora</a></li>
            <% } else if (perfil == 2) { // CLIENTE %>
                <li class="nav-item"><a class="nav-link" href="carrito.jsp">Carrito</a></li>
            <% } else if (perfil == 3) { // EMPLEADO %>
                <li class="nav-item"><a class="nav-link" href="ofertas.jsp">Productos</a></li>
            <% } %>
          </ul>

          <div class="d-flex align-items-center">
             <span class="me-3">Rol: <strong>Administrador</strong></span>
          </div>
        </div>
      </div>
    </nav>

    <div class="container mt-4">
        <div class="card shadow-sm">
            <div class="card-header bg-dark text-white d-flex justify-content-between align-items-center">
                <h4 class="m-0">Registro de Auditoría del Sistema</h4>
                <button class="btn btn-sm btn-light" onclick="location.reload();">Actualizar</button>
            </div>
            <div class="card-body">
                <p class="text-muted">Mostrando cambios realizados en las tablas monitoreadas (Insert, Update, Delete).</p>
                
                <div class="table-responsive">
                    <table class="table table-striped table-hover table-bordered align-middle">
                        <thead class="table-primary text-center">
                            <tr>
                                <th>ID</th>
                                <th>Tabla</th>
                                <th>Operación</th>
                                <th>Fecha / Hora</th>
                                <th>Usuario DB</th>
                                <th>Valor Anterior</th>
                                <th>Valor Nuevo</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% 
                            if (logs != null && !logs.isEmpty()) {
                                for (Auditoria log : logs) { 
                                    String opClass = "bg-secondary";
                                    if ("INSERTAR".equals(log.getOperacion())) opClass = "bg-success";
                                    else if ("ACTUALIZAR".equals(log.getOperacion())) opClass = "bg-warning text-dark";
                                    else if ("ELIMINAR".equals(log.getOperacion())) opClass = "bg-danger";
                            %>
                            <tr>
                                <td class="text-center"><%= log.getId() %></td>
                                <td class="fw-bold"><%= log.getTabla() %></td>
                                <td class="text-center">
                                    <span class="badge <%= opClass %> badge-op"><%= log.getOperacion() %></span>
                                </td>
                                <td class="text-center"><%= log.getFecha() %></td>
                                <td class="text-center"><%= log.getUsuarioDb() %></td>
                                <td class="valor-col text-muted"><small><%= (log.getValorAnterior() != null) ? log.getValorAnterior() : "-" %></small></td>
                                <td class="valor-col"><small><%= (log.getValorNuevo() != null) ? log.getValorNuevo() : "-" %></small></td>
                            </tr>
                            <% 
                                } 
                            } else { 
                            %>
                            <tr>
                                <td colspan="7" class="text-center p-4">
                                    <em>No se encontraron registros de auditoría o no se ha conectado el DAO.</em>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <footer class="bg-light mt-5 p-4 text-center">
        <div class="container">
            <span class="text-muted">Sistema de Auditoría - Smart Tech &copy; 2025</span>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
<%
    } // cierre else sesión
%>