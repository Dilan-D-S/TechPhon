<%@page contentType="text/html" pageEncoding="UTF-8" import="com.productos.negocio.Producto, java.io.*, jakarta.servlet.http.Part"%>
<%
    request.setCharacterEncoding("UTF-8");
    String nombre = request.getParameter("txt_nombre");
    String catS = request.getParameter("cmb_categoria");
    String cantidadS = request.getParameter("txt_cantidad");
    String precioS = request.getParameter("txt_precio");

    int cat = Integer.parseInt(catS);
    int cantidad = Integer.parseInt(cantidadS);
    Double precio = Double.parseDouble(precioS);

    // Procesar archivo (si existe) - usa Servlet 3.0 API (Part)
    String imagenPath = "";
    try {
        Part filePart = request.getPart("file_foto");
        if (filePart != null && filePart.getSize() > 0) {
            String submitted = filePart.getSubmittedFileName();
            // Generar nombre único
            String ext = submitted.substring(submitted.lastIndexOf('.'));
            String nombreArchivo = "prod_" + System.currentTimeMillis() + ext;
            // Carpeta relativa dentro de la app: /uploads
            String uploadsDir = application.getRealPath("/uploads");
            File uploads = new File(uploadsDir);
            if (!uploads.exists()) uploads.mkdirs();
            String fileFullPath = uploadsDir + File.separator + nombreArchivo;
            try (InputStream in = filePart.getInputStream(); FileOutputStream fos = new FileOutputStream(fileFullPath)) {
                byte[] buffer = new byte[1024];
                int len;
                while ((len = in.read(buffer)) != -1) {
                    fos.write(buffer, 0, len);
                }
            }
            // Ruta accesible desde web: /uploads/nombreArchivo
            imagenPath = request.getContextPath() + "/uploads/" + nombreArchivo;
        }
    } catch (Exception e) {
        e.printStackTrace();
    }

    Producto prod = new Producto();
    boolean ok = prod.crearProducto(cat, nombre, cantidad, precio, imagenPath);

    if (ok) {
        response.sendRedirect("productos.jsp?msg=Producto+ingresado+correctamente");
    } else {
        out.println("<p class='text-danger'>Error al ingresar el producto</p>");
    }
%>
