<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Página de Productos</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- MODEL VIEWER -->
    <script type="module" src="https://unpkg.com/@google/model-viewer/dist/model-viewer.min.js"></script>

    <link rel="stylesheet" href="css/estilos.css">
</head>

<body>
    <!-- ENCABEZADO -->
    <header>
        <img src="Iconos/logoB1.jpg" alt="Logo de la empresa" width="80" height="80">
        <h1>SMART TECH</h1>
    </header>

    <!-- MENÚ DE NAVEGACIÓN -->
    <nav>
        <a href="index.jsp">Home</a>
        <a href="Registro.jsp">Registro</a>
        <a href="ServRoom.jsp">Servicios</a>
        <a href="Registro.jsp">Contacto</a>
        <a href="login.jsp">Login</a>
        <a href="cerrarSesion.jsp">Exit</a>
    </nav>

    <!-- CONTENIDO PRINCIPAL -->
    <main class="container my-5">

        <div id="carouselProductos3D" class="carousel slide" data-bs-ride="carousel">

    <!-- INDICADORES -->
    <div class="carousel-indicators">
        <button type="button" data-bs-target="#carouselProductos3D" data-bs-slide-to="0" class="active"></button>
        <button type="button" data-bs-target="#carouselProductos3D" data-bs-slide-to="1"></button>
        <button type="button" data-bs-target="#carouselProductos3D" data-bs-slide-to="2"></button>
        <button type="button" data-bs-target="#carouselProductos3D" data-bs-slide-to="3"></button>
        <button type="button" data-bs-target="#carouselProductos3D" data-bs-slide-to="4"></button>
        <button type="button" data-bs-target="#carouselProductos3D" data-bs-slide-to="5"></button>
        <button type="button" data-bs-target="#carouselProductos3D" data-bs-slide-to="6"></button>
        <button type="button" data-bs-target="#carouselProductos3D" data-bs-slide-to="7"></button>
        <button type="button" data-bs-target="#carouselProductos3D" data-bs-slide-to="8"></button>
        <button type="button" data-bs-target="#carouselProductos3D" data-bs-slide-to="9"></button>
    </div>

    <!-- ITEMS DEL CARRUSEL -->
    <div class="carousel-inner">

        <!-- 1. iPhone 17 -->
        <div class="carousel-item active text-center p-4">
            <model-viewer src="3D/iphone_17_pro.glb" camera-controls autoplay shadow-intensity="1"
                style="width: 400px; height: 400px; margin:auto;"></model-viewer>
            <h3>iPhone 17</h3>
            <p>Pantalla holográfica y máximo rendimiento.</p>
            <a class="btn btn-primary">Ver más</a>
        </div>

        <!-- 2. iPhone Air -->
        <div class="carousel-item text-center p-4">
            <model-viewer src="3D/iphone_air.glb" camera-controls autoplay shadow-intensity="1"
                style="width: 400px; height: 400px; margin:auto;"></model-viewer>
            <h3>iPhone Air</h3>
            <p>El smartphone más ligero y delgado.</p>
            <a class="btn btn-primary">Ver más</a>
        </div>

        <!-- 3. iPhone 12 Pro -->
        <div class="carousel-item text-center p-4">
            <model-viewer src="3D/iphone_12_pro.glb" camera-controls autoplay shadow-intensity="1"
                style="width: 400px; height: 400px; margin:auto;"></model-viewer>
            <h3>iPhone 12 Pro</h3>
            <p>Potencia y fotografía profesional.</p>
            <a class="btn btn-primary">Ver más</a>
        </div>

        <!-- 4. Samsung Galaxy S -->
        <div class="carousel-item text-center p-4">
            <model-viewer src="3D/samsung_phone.glb" camera-controls autoplay shadow-intensity="1"
                style="width: 400px; height: 400px; margin:auto;"></model-viewer>
            <h3>Samsung Galaxy S</h3>
            <p>Cámara avanzada y pantalla dinámica.</p>
            <a class="btn btn-primary">Ver más</a>
        </div>

        <!-- 5. Xiaomi Pro -->
        <div class="carousel-item text-center p-4">
            <model-viewer src="3D/phone.glb" camera-controls autoplay shadow-intensity="1"
                style="width: 400px; height: 400px; margin:auto;"></model-viewer>
            <h3>Xiaomi Pro</h3>
            <p>Potencia extrema y precio accesible.</p>
            <a class="btn btn-primary">Ver más</a>
        </div>

        <!-- 6. Google Pixel -->
        <div class="carousel-item text-center p-4">
            <model-viewer src="3D/phone (1).glb" camera-controls autoplay shadow-intensity="1"
                style="width: 400px; height: 400px; margin:auto;"></model-viewer>
            <h3>Google Pixel 9</h3>
            <p>La mejor cámara computacional.</p>
            <a class="btn btn-primary">Ver más</a>
        </div>

        <!-- 7. Huawei Nova -->
        <div class="carousel-item text-center p-4">
            <model-viewer src="3D/apple_ipad_pro.glb" camera-controls autoplay shadow-intensity="1"
                style="width: 400px; height: 400px; margin:auto;"></model-viewer>
            <h3>Huawei Nova</h3>
            <p>Batería de larga duración y diseño premium.</p>
            <a class="btn btn-primary">Ver más</a>
        </div>

        <!-- 8. OnePlus 12 -->
        <div class="carousel-item text-center p-4">
            <model-viewer src="3D/emergency_phone_sos.glb" camera-controls autoplay shadow-intensity="1"
                style="width: 400px; height: 400px; margin:auto;"></model-viewer>
            <h3>OnePlus 12</h3>
            <p>Velocidad extrema y carga ultra rápida.</p>
            <a class="btn btn-primary">Ver más</a>
        </div>

        <!-- 9. Realme GT -->
        <div class="carousel-item text-center p-4">
            <model-viewer src="3D/stylized_cell_phone.glb" camera-controls autoplay shadow-intensity="1"
                style="width: 400px; height: 400px; margin:auto;"></model-viewer>
            <h3>Realme GT</h3>
            <p>Estilo y potencia combinados.</p>
            <a class="btn btn-primary">Ver más</a>
        </div>

        <!-- 10. Modelo Genérico -->
        <div class="carousel-item text-center p-4">
            <model-viewer src="3D/cell_phone.glb" camera-controls autoplay shadow-intensity="1"
                style="width: 400px; height: 400px; margin:auto;"></model-viewer>
            <h3>Modelo Genérico</h3>
            <p>Perfecto para uso diario.</p>
            <a class="btn btn-primary">Ver más</a>
        </div>

    </div>

    <!-- CONTROLES -->
    <button class="carousel-control-prev" type="button" data-bs-target="#carouselProductos3D" data-bs-slide="prev">
        <span class="carousel-control-prev-icon"></span>
    </button>
    <button class="carousel-control-next" type="button" data-bs-target="#carouselProductos3D" data-bs-slide="next">
        <span class="carousel-control-next-icon"></span>
    </button>

</div>
        
    </main>

    <!-- PIE DE PÁGINA -->
    <footer class="bg-dark text-white text-center py-3">
        © 2025 Smart Tech - Todos los derechos reservados
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
