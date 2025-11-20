<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" session="true" import="com.productos.seguridad.*, java.util.*"%>
<%
    // 1. Verificar sesión y perfil de ADMINISTRADOR
    HttpSession sesion = request.getSession();
    if (sesion.getAttribute("usuario") == null || sesion.getAttribute("perfil") == null) {
%>
        <jsp:forward page="login.jsp">
            <jsp:param name="error" value="Debe iniciar sesión." />
        </jsp:forward>
<%
    }
    
    int perfil = (Integer)sesion.getAttribute("perfil");
    if (perfil != 1) { // 1 = Administrador (ASUMIENDO QUE 1 ES ADMIN)
%>
        <jsp:forward page="menu.jsp">
            <jsp:param name="error" value="Acceso denegado. Solo Administradores." />
        </jsp:forward>
<%
    }

    String usuarioLogueado = (String)sesion.getAttribute("usuario");
    String mensaje = "";
    
    // 2. Procesar formularios (Crear / Eliminar)
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        request.setCharacterEncoding("UTF-8"); // Para tildes
        String action = request.getParameter("action");
        Usuario userObj = new Usuario();
        
        if ("crear_usuario".equals(action)) {
            // Recoger datos del formulario
            String nombre = request.getParameter("txt_nombre");
            String cedula = request.getParameter("txt_cedula");
            String correo = request.getParameter("txt_correo");
            String clave = request.getParameter("txt_clave");
            int idPer = Integer.parseInt(request.getParameter("cmb_perfil"));
            int idEst = Integer.parseInt(request.getParameter("cmb_estadocivil"));
            
            // Llamar al método de guardar (asegúrate de haber actualizado tu clase Usuario)
            if (userObj.agregarUsuario(idPer, idEst, nombre, cedula, correo, clave)) {
                mensaje = "<div class='alert alert-success alert-dismissible fade show'> <i class='fas fa-check-circle'></i> Usuario creado exitosamente <button type='button' class='btn-close' data-bs-dismiss='alert'></button></div>";
            } else {
                mensaje = "<div class='alert alert-danger alert-dismissible fade show'> <i class='fas fa-exclamation-circle'></i> Error al crear usuario. Verifique la consola. <button type='button' class='btn-close' data-bs-dismiss='alert'></button></div>";
            }
        }
        else if ("eliminar_usuario".equals(action)) {
            int idUserEliminar = Integer.parseInt(request.getParameter("id_usuario"));
            if (userObj.eliminarUsuario(idUserEliminar)) {
                mensaje = "<div class='alert alert-warning alert-dismissible fade show'> <i class='fas fa-trash-alt'></i> Usuario eliminado. <button type='button' class='btn-close' data-bs-dismiss='alert'></button></div>";
            } else {
                mensaje = "<div class='alert alert-danger alert-dismissible fade show'> Error al eliminar. <button type='button' class='btn-close' data-bs-dismiss='alert'></button></div>";
            }
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Gestión de Usuarios - Admin</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
    /* Mismos estilos que tu página de vendedor */
    .hero-section {
        background: linear-gradient(135deg, #0046FF 0%, #00c6ff 100%); /* Azul corporativo */
        color: white;
        padding: 50px 0;
        margin-bottom: 30px;
    }
    .admin-card {
        border: none;
        border-radius: 15px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        transition: transform 0.3s ease;
        margin-bottom: 20px;
    }
    .admin-card:hover {
        transform: translateY(-3px);
    }
    .nav-custom {
        background: #212529 !important; /* Dark header */
        padding: 15px 0;
    }
</style>
</head>
<body>
    <nav class="navbar navbar-expand-lg nav-custom navbar-dark">
        <div class="container">
            <a class="navbar-brand fw-bold" href="menu.jsp">
                <i class="fas fa-shield-alt"></i> SMART TECH ADMIN
            </a>
            <div class="navbar-nav ms-auto">
                <span class="nav-item nav-link text-white">
                    <i class="fas fa-user-cog"></i> Admin: <%= usuarioLogueado %>
                </span>
                <a class="nav-item nav-link text-white" href="menu.jsp">
                    <i class="fas fa-home"></i> Menú
                </a>
                <a class="nav-item nav-link text-white" href="cerrarsesion.jsp">
                    <i class="fas fa-sign-out-alt"></i> Salir
                </a>
            </div>
        </div>
    </nav>

    <div class="hero-section">
        <div class="container text-center">
            <h1 class="display-5 fw-bold mb-3"><i class="fas fa-users-cog me-2"></i>Administración de Usuarios</h1>
            <p class="lead">Gestiona permisos, cuentas y acceso al sistema</p>
        </div>
    </div>

    <div class="container">
        <%= mensaje %>

        <div class="row mb-5">
            <div class="col-lg-10 mx-auto">
                <div class="card admin-card">
                    <div class="card-header bg-primary text-white">
                        <h4 class="mb-0"><i class="fas fa-user-plus me-2"></i>Registrar Nuevo Usuario</h4>
                    </div>
                    <div class="card-body">
                        <form method="post">
                            <input type="hidden" name="action" value="crear_usuario">
                            
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label class="form-label fw-bold">Nombre Completo</label>
                                    <input type="text" class="form-control" name="txt_nombre" required placeholder="Ej: Juan Perez">
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-bold">Cédula</label>
                                    <input type="text" class="form-control" name="txt_cedula" required maxlength="13" placeholder="DNI / RUC">
                                </div>
                                
                                <div class="col-md-6">
                                    <label class="form-label fw-bold">Correo Electrónico</label>
                                    <input type="email" class="form-control" name="txt_correo" required placeholder="usuario@smarttech.com">
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label fw-bold">Contraseña</label>
                                    <input type="password" class="form-control" name="txt_clave" required placeholder="********">
                                </div>
                                
                                <div class="col-md-4">
                                    <label class="form-label fw-bold">Perfil de Acceso</label>
                                    <select class="form-select" name="cmb_perfil" required>
                                        <option value="">Seleccionar...</option>
                                        <option value="1">Administrador</option>
                                        <option value="2">Cliente</option>
                                        <option value="3">Vendedor</option>
                                    </select>
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label fw-bold">Estado Civil</label>
                                    <select class="form-select" name="cmb_estadocivil" required>
                                        <option value="1">Casado</option>
                                        <option value="2">Soltero</option>
                                        <option value="3">Divorciado</option>
                                        <option value="4">Viudo</option>
                                    </select>
                                </div>
                                
                                <div class="col-md-4 d-flex align-items-end">
                                    <button type="submit" class="btn btn-success w-100 fw-bold">
                                        <i class="fas fa-save me-2"></i> Guardar Usuario
                                    </button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-12">
                <div class="card admin-card">
                    <div class="card-header bg-dark text-white d-flex justify-content-between align-items-center">
                        <h4 class="mb-0"><i class="fas fa-list-ul me-2"></i>Listado de Usuarios</h4>
                        <button class="btn btn-sm btn-outline-light" onclick="location.reload();"><i class="fas fa-sync"></i> Actualizar</button>
                    </div>
                    <div class="card-body p-0">
                        <div class="table-responsive">
                            <%
                                // Instanciamos la clase Usuario y llamamos al método que genera el HTML
                                Usuario usuarioHelper = new Usuario();
                                String tablaUsuarios = usuarioHelper.mostrarUsuariosHTML();
                                
                                if (tablaUsuarios == null || tablaUsuarios.isEmpty()) {
                                    out.print("<div class='p-4 text-center text-muted'>No hay usuarios registrados o error de conexión.</div>");
                                } else {
                                    out.print(tablaUsuarios);
                                }
                            %>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <footer class="bg-dark text-white mt-5 py-4">
        <div class="container text-center">
            <p class="mb-0">&copy; 2025 Smart Tech Security - Panel Administrativo</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>