<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Página de Productos</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" 
          rel="stylesheet"
          integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" 
          crossorigin="anonymous">

    <!-- Tus estilos personalizados -->
    <link rel="stylesheet" href="estilos.css">
</head>

<body>
    <!-- ENCABEZADO -->
    <header class="text-center p-4 bg-light">
        <h1 class="text-primary">Nuestros Productos</h1>
        <p class="lead">Descubre los artículos más destacados</p>
    </header>

    <!-- CONTENIDO PRINCIPAL -->
    <main class="container my-5">
        <div class="row justify-content-center">
            <!-- Producto 1 -->
            <div class="col-md-4 mb-4">
                <div class="card shadow-sm h-100">
                    <img src="Imagenes/iphone-4.png" class="card-img-top" alt="Producto 1">
                    <div class="card-body">
                        <h5 class="card-title">Smartphone 4</h5>
                        <p class="card-text">Pantalla AMOLED de 6.7”, cámara y batería de larga duración.</p>
                        <button class="btn btn-primary">Ver más</button>
                    </div>
                </div>
            </div>

            <!-- Producto 2 -->
            <div class="col-md-4 mb-4">
                <div class="card shadow-sm h-100">
                    <img src="Imagenes/iphones.jpg" class="card-img-top" alt="Producto 2">
                    <div class="card-body">
                        <h5 class="card-title">Smartphone Pro X</h5>
                        <p class="card-text">Pantalla AMOLED de 6.7”, cámara triple y batería de larga duración</p>
                        <button class="btn btn-primary">Ver más</button>
                    </div>
                </div>
            </div>

            <!-- Producto 3 -->
            <div class="col-md-4 mb-4">
                <div class="card shadow-sm h-100">
                    <img src="Imagenes/mobileS8.jpg" class="card-img-top" alt="Producto 3">
                    <div class="card-body">
                        <h5 class="card-title">Smartphone</h5>
                        <p class="card-text">>Pantalla AMOLED de 6.7”, cámara triple y batería de larga duración</p>
                        <button class="btn btn-primary">Ver más</button>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <!-- PIE DE PÁGINA -->
    <footer class="bg-dark text-white text-center py-3">
        © 2025 Mi Tienda JSP - Todos los derechos reservados
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" 
            integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" 
            crossorigin="anonymous"></script>
</body>
</html>
