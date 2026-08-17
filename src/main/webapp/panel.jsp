<%--
    Document   : panel
    Descripcion: Pagina protegida que solo se muestra si hay una sesion activa
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.demo.app.Html"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Panel</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background: #f2f4f7;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                margin: 0;
            }
            .caja {
                background: #fff;
                padding: 2rem 2.5rem;
                border-radius: 8px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.15);
                text-align: center;
            }
            a {
                color: #2d6cdf;
            }
        </style>
    </head>
    <body>
        <%
            if (session.getAttribute("nombre") == null) {
                response.sendRedirect("index.html");
                return;
            }
        %>
        <div class="caja">
            <h1>Bienvenido</h1>
            <p>Usuario: <%= Html.escapar((String) session.getAttribute("nombre")) %></p>
            <p><a href="usuarios">Gestionar usuarios</a></p>
            <p><a href="logout">Cerrar sesión</a></p>
        </div>
    </body>
</html>
