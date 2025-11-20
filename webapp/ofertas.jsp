<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1" session="true" import="com.productos.seguridad.*, com.productos.negocio.*, java.util.*"%>
<%
    // Verificar sesión y perfil de vendedor
    HttpSession sesion = request.getSession();
    if (sesion.getAttribute("usuario") == null || sesion.getAttribute("perfil") == null) {
%>
        <jsp:forward page="login.jsp">
            <jsp:param name="error" value="Debe registrarse en el sistema." />
        </jsp:forward>
<%
    }
    
    int perfil = (Integer)sesion.getAttribute("perfil");
    if (perfil != 3) { // 3 = vendedor
%>
        <jsp:forward page="menu.jsp">
            <jsp:param name="error" value="No tiene permisos para acceder a esta sección." />
        </jsp:forward>
<%
    }

    String usuario = (String)sesion.getAttribute("usuario");
    String mensaje = "";
    
    // Procesar formularios
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String action = request.getParameter("action");
        Producto producto = new Producto();
        
        if ("crear_oferta".equals(action)) {
            int idProducto = Integer.parseInt(request.getParameter("id_producto"));
            double descuento = Double.parseDouble(request.getParameter("descuento"));
            String fechaFin = request.getParameter("fecha_fin");
            
            if (producto.crearOferta(idProducto, descuento, fechaFin)) {
                mensaje = "<div class='alert alert-success'> Oferta creada exitosamente</div>";
            } else {
                mensaje = "<div class='alert alert-danger'> Error al crear la oferta</div>";
            }
        }
        else if ("eliminar_oferta".equals(action)) {
            int idProducto = Integer.parseInt(request.getParameter("id_producto"));
            if (producto.eliminarOferta(idProducto)) {
                mensaje = "<div class='alert alert-success'> Oferta eliminada exitosamente</div>";
            } else {
                mensaje = "<div class='alert alert-danger'> Error al eliminar la oferta</div>";
            }
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Gestion de Ofertas - Vendedor</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<style>
    .hero-section {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 60px 0;
        margin-bottom: 30px;
    }
    .product-card {
        border: none;
        border-radius: 15px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        transition: transform 0.3s ease;
        margin-bottom: 20px;
    }
    .product-card:hover {
        transform: translateY(-5px);
    }
    .offer-badge {
        position: absolute;
        top: 10px;
        right: 10px;
        background: #ff4757;
        color: white;
        padding: 5px 10px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: bold;
    }
    .price-original {
        text-decoration: line-through;
        color: #888;
        font-size: 14px;
    }
    .price-offer {
        color: #ff4757;
        font-size: 18px;
        font-weight: bold;
    }
    .nav-custom {
        background: #2c3e50 !important;
        padding: 15px 0;
    }
</style>
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg nav-custom">
        <div class="container">
            <a class="navbar-brand text-white fw-bold" href="menu.jsp">
                <i class="fas fa-store"></i> Techphones
            </a>
            <div class="navbar-nav ms-auto">
                <span class="nav-item nav-link text-white">
                    <i class="fas fa-user-tie"></i> Vendedor: <%= usuario %>
                </span>
                <a class="nav-item nav-link text-white" href="menu.jsp">
                    <i class="fas fa-home"></i> Menu Principal
                </a>
                <a class="nav-item nav-link text-white" href="cerrarsesion.jsp">
                    <i class="fas fa-sign-out-alt"></i> Cerrar Sesion
                </a>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <div class="hero-section">
        <div class="container text-center">
            <h1 class="display-5 fw-bold mb-3"><i class="fas fa-tags me-2"></i>Gestion de Ofertas</h1>
            <p class="lead">Administra promociones y descuentos en tus productos</p>
        </div>
    </div>

    <div class="container">
        <!-- Mensajes -->
        <%= mensaje %>

        <!-- Formulario para Crear Oferta -->
        <div class="row mb-5">
            <div class="col-lg-8 mx-auto">
                <div class="card product-card">
                    <div class="card-header bg-primary text-white">
                        <h4 class="mb-0"><i class="fas fa-plus-circle me-2"></i>Crear Nueva Oferta</h4>
                    </div>
                    <div class="card-body">
                        <form method="post" id="formOferta">
                            <input type="hidden" name="action" value="crear_oferta">
                            <div class="row">
                                <div class="col-md-4 mb-3">
                                    <label class="form-label">Producto:</label>
                                    <select class="form-select" name="id_producto" required>
                                        <option value="">Seleccionar producto...</option>
                                        <%
                                            Producto prod = new Producto();
                                            String productos = prod.mostrarProductosParaOfertas();
                                            out.print(productos);
                                        %>
                                    </select>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <label class="form-label">Descuento (%):</label>
                                    <input type="number" class="form-control" name="descuento" 
                                           min="1" max="90" step="1" required placeholder="Ej: 20">
                                </div>
                                <div class="col-md-3 mb-3">
                                    <label class="form-label">Valido hasta:</label>
                                    <input type="date" class="form-control" name="fecha_fin" required 
                                           min="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new Date()) %>">
                                </div>
                                <div class="col-md-2 mb-3 d-flex align-items-end">
                                    <button type="submit" class="btn btn-success w-100">
                                        <i class="fas fa-check me-1"></i> Aplicar
                                    </button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <!-- Productos con Ofertas Activas -->
        <div class="row">
            <div class="col-12">
                <div class="card product-card">
                    <div class="card-header bg-warning text-dark">
                        <h4 class="mb-0"><i class="fas fa-fire me-2"></i>Ofertas Activas</h4>
                    </div>
                    <div class="card-body">
                        <%
                            Producto producto = new Producto();
                            String ofertasActivas = producto.mostrarOfertasActivas();
                            if (ofertasActivas.isEmpty()) {
                                out.print("<div class='text-center py-4'>" +
                                         "<i class='fas fa-tags fa-3x text-muted mb-3'></i>" +
                                         "<p class='text-muted'>No hay ofertas activas en este momento</p>" +
                                         "</div>");
                            } else {
                                out.print(ofertasActivas);
                            }
                        %>
                    </div>
                </div>
            </div>
        </div>
		<!-- Form nuevo producto -->
		<div class="card mb-4">
		    <div class="card-header bg-primary text-white">Agregar Producto</div>
		    <div class="card-body">
		        <form action="crearProducto.jsp" method="post" enctype="multipart/form-data">
		            <div class="row g-2">
		                <div class="col-md-4">
		                    <label class="form-label">Nombre</label>
		                    <input type="text" name="txt_nombre" class="form-control" required>
		                </div>
		                <div class="col-md-2">
		                    <label class="form-label">Categoría</label>
		                    <select name="cmb_categoria" class="form-select" required>
		                        <option value="">Seleccionar</option>
		                        <!-- Ajusta categorías según tu tabla tb_categoria -->
		                        <option value="1">1 - Electrónica</option>
		                        <option value="2">2 - Accesorios</option>
		                        <option value="3">3 - Otros</option>
		                    </select>
		                </div>
		                <div class="col-md-2">
		                    <label class="form-label">Cantidad</label>
		                    <input type="number" name="txt_cantidad" class="form-control" min="0" required>
		                </div>
		                <div class="col-md-2">
		                    <label class="form-label">Precio</label>
		                    <input type="text" name="txt_precio" class="form-control" required>
		                </div>
		                <div class="col-md-2">
		                    <label class="form-label">Imagen (opcional)</label>
		                    <input type="file" name="file_foto" class="form-control">
		                </div>
		            </div>
		            <div class="row mt-3">
		                <div class="col-12">
		                    <label class="form-label">Descripción</label>
		                    <textarea name="txt_descripcion" class="form-control" rows="2"></textarea>
		                </div>
		            </div>
		            <div class="mt-3">
		                <button class="btn btn-success">Enviar</button>
		                <button type="reset" class="btn btn-secondary">Borrar</button>
		            </div>
		        </form>
		    </div>
		</div>

        <!-- Todos los Productos -->
        <div class="row mt-5">
            <div class="col-12">
                <div class="card product-card">
                    <div class="card-header bg-info text-white">
                        <h4 class="mb-0"><i class="fas fa-boxes me-2"></i>Todos los Productos</h4>
                    </div>
                    <div class="card-body">
                        <%
                            String todosProductos = producto.mostrarTodosProductos();
                            out.print(todosProductos);
                        %>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="bg-dark text-white mt-5 py-4">
        <div class="container text-center">
            <p class="mb-0">&copy; Área de Vendedor - Gestion de Ofertas</p>
        </div>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <!-- Script para confirmaciones -->
    <script>
        function confirmarEliminacion(idProducto, nombreProducto) {
            if (confirm('¿Esta seguro de eliminar la oferta del producto: ' + nombreProducto + '?')) {
                document.getElementById('eliminarForm_' + idProducto).submit();
            }
        }
        
        // Actualizar fecha mínima para ofertas
        document.addEventListener('DOMContentLoaded', function() {
            var today = new Date().toISOString().split('T')[0];
            document.querySelector('input[name="fecha_fin"]').min = today;
        });
    </script>
</body>
</html>