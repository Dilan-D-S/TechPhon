<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
import="com.productos.seguridad.*, com.productos.negocio.*, java.util.*"%>
<%
    HttpSession ses = request.getSession(false);
    String usuarioLog = null;

    if (ses != null) {
        usuarioLog = (String) ses.getAttribute("usuario");
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Smart Tech</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" 
    	  rel="stylesheet" 
    	  integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" 
    	  crossorigin="anonymous">  
    <!-- Librería de <model-viewer> -->
	<script type="module" src="https://unpkg.com/@google/model-viewer/dist/model-viewer.min.js"></script>
    
     <link href="css/estilos.css" rel="stylesheet" type="text/css">
</head>
<!-- Mascota robot animada -->
<div id="robot-mascota">
    
    <model-viewer 
    camera-controls touch-action="pan-y" 
    autoplay animation-name=attackminigun ar 
    ar-modes="webxr scene-viewer" 
    scale="0.2 0.2 0.2" 
    shadow-intensity="1" 
    src="3D/robot.glb" 
    alt="An animate 3D model of a robot"
    ></model-viewer>
</div>

<body>
    <main>
        <!-- ENCABEZADO -->
        <header>
            <img src="Iconos/logoB1.jpg" alt="Logo de la empresa" width="80" height="80">
            <h1>SMART TECH</h1>
        </header>

        <!-- MENÚ DE NAVEGACIÓN -->
        <nav>
        	<a href="index.jsp">Inicio</a>
            <a href="Productos1.jsp">Productos</a>
            <a href="ServRoom.jsp">Servicios</a>
            <a href="Registro.jsp">Contacto</a>
            <a href="login.jsp">Login</a>
            <a href="cerrarSesion.jsp">Exit</a>
        </nav>

        <!-- CONTENIDO PRINCIPAL -->
        <div id="content">
            <section>
                <article>
                    <h2>Nuestra Vision</h2>
                    <p>
                        Ser el socio tecnológico de confianza para nuestros clientes, maximizando la vida útil y el rendimiento óptimo de sus dispositivos móviles, 
                        a través de soluciones expertas de optimización de software, gestión de almacenamiento en la nube y servicios de mantenimiento preventivo y 
                        correctivo
                    </p>
                    <img src="Imagenes/iphones.jpg" alt="Imagen de moda" width="400" height="250">
                </article>
                <article>
                
                <div id="carouselModelViewer" class="carousel slide" data-bs-ride="carousel" style="width: 400px; margin: 20px auto;">
    
				    <div class="carousel-indicators">
				        <button type="button" data-bs-target="#carouselModelViewer" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
				        <button type="button" data-bs-target="#carouselModelViewer" data-bs-slide-to="1" aria-label="Slide 2"></button>
				    </div>
				    
				    <div class="carousel-inner">
				        
				        <div class="carousel-item active">
				            <model-viewer 
				                camera-controls 
				                touch-action="pan-y" 
				                autoplay 
				                ar 
				                ar-modes="webxr scene-viewer"
				                scale="0.2 0.2 0.2"
				                shadow-intensity="1"
				                src="3D/cell_phone.glb" 
				                alt="Un modelo 3D animado de un CELULAR"
				                style="width: 400px; height: 400px; margin: auto;">
				            </model-viewer>
				        </div>
				        
				        <div class="carousel-item">
				            <model-viewer 
				                camera-controls 
				                touch-action="pan-y" 
				                autoplay 
				                ar 
				                ar-modes="webxr scene-viewer"
				                scale="0.2 0.2 0.2" 
				                shadow-intensity="1"
				                src="3D/samsung_phone.glb" alt="Un modelo 3D animado de otro dispositivo"
				                style="width: 400px; height: 400px;">
				            </model-viewer>
				        </div>
				    </div>
				    
				    <button class="carousel-control-prev" type="button" data-bs-target="#carouselModelViewer" data-bs-slide="prev">
				        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
				        <span class="visually-hidden">Previous</span>
				    </button>
				    <button class="carousel-control-next" type="button" data-bs-target="#carouselModelViewer" data-bs-slide="next">
				        <span class="carousel-control-next-icon" aria-hidden="true"></span>
				        <span class="visually-hidden">Next</span>
				    </button>
				</div>
                
                </article>
                <article>
                    <iframe src="https://www.google.com/maps/d/embed?mid=1xEPIepTEz6lv-qsovyibmKSvjO9U614&hl=es&ehbc=2E312F" width="640" height="480"></iframe>
                </article>
                
            </section>

            <!-- COLUMNA LATERAL -->
            <aside>
                <h3>Nuestra Informacion</h3>
                <ul>
                    <li><a href="www.linkedin.com" target="_blank">LinkedIn</a></li>
                    <li><a href="https://github.com/Dilan-D-S" target="_blank">GITHUB</a></li>
                </ul>
            </aside>
        </div>
        
		<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" 
                integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" 
                crossorigin="anonymous"></script>
                
        <!-- PIE DE PÁGINA -->
        <footer>
            <ul>
                <li><a href="#">Facebook</a></li>
                <li><a href="#">Instagram</a></li>
                <li><a href="#">TikTok</a></li>
            </ul>
        </footer>
    </main>
</body>
</html>
