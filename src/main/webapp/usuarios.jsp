<%--
    Document   : usuarios
    Descripcion: Alta, edicion y baja de usuarios (CRUD)
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.demo.app.Html"%>
<%@page import="com.demo.app.Usuario"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Gestión de usuarios</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background: #f2f4f7;
                margin: 0;
                padding: 2rem;
            }
            .contenedor {
                max-width: 640px;
                margin: 0 auto;
            }
            .caja {
                background: #fff;
                padding: 1.5rem 2rem;
                border-radius: 8px;
                box-shadow: 0 2px 10px rgba(0,0,0,0.15);
                margin-bottom: 1.5rem;
            }
            h1, h2 {
                color: #333;
            }
            a {
                color: #2d6cdf;
            }
            label {
                display: block;
                margin-top: 1rem;
                margin-bottom: 0.3rem;
                color: #555;
            }
            input[type="text"], input[type="password"] {
                width: 100%;
                padding: 0.5rem;
                box-sizing: border-box;
                border: 1px solid #ccc;
                border-radius: 4px;
            }
            .botones {
                margin-top: 1.5rem;
                display: flex;
                gap: 0.5rem;
            }
            input[type="submit"] {
                padding: 0.6rem 1.2rem;
                background: #2d6cdf;
                color: #fff;
                border: none;
                border-radius: 4px;
                cursor: pointer;
            }
            input[type="submit"]:hover {
                background: #1e54b7;
            }
            table {
                width: 100%;
                border-collapse: collapse;
            }
            th, td {
                text-align: left;
                padding: 0.6rem;
                border-bottom: 1px solid #eee;
            }
            .acciones form {
                display: inline;
            }
            .acciones button {
                border: none;
                background: none;
                color: #c0392b;
                cursor: pointer;
                padding: 0;
                font-size: 0.9rem;
            }
            .mensaje {
                color: #c0392b;
                margin-top: 0;
            }
        </style>
    </head>
    <body>
        <%
            if (session.getAttribute("nombre") == null) {
                response.sendRedirect("index.html");
                return;
            }

            Usuario usuarioEditar = (Usuario) request.getAttribute("usuarioEditar");
            List<Usuario> usuarios = (List<Usuario>) request.getAttribute("usuarios");
            String error = request.getParameter("error");
        %>
        <div class="contenedor">
            <p><a href="panel.jsp">&larr; Volver al panel</a></p>
            <h1>Gestión de usuarios</h1>

            <% if ("duplicado".equals(error)) { %>
                <p class="mensaje">Ya existe un usuario con ese nombre.</p>
            <% } else if ("datos".equals(error)) { %>
                <p class="mensaje">Usuario y contraseña son obligatorios.</p>
            <% } else if ("bd".equals(error)) { %>
                <p class="mensaje">Ocurrió un error al acceder a la base de datos.</p>
            <% } %>

            <div class="caja">
                <h2><%= usuarioEditar != null ? "Editar usuario" : "Agregar usuario" %></h2>
                <form action="usuarios" method="post">
                    <input type="hidden" name="accion" value="guardar">
                    <% if (usuarioEditar != null) { %>
                        <input type="hidden" name="id" value="<%= usuarioEditar.getId() %>">
                    <% } %>

                    <label for="nombre">Usuario:</label>
                    <input type="text" id="nombre" name="nombre" required
                           value="<%= usuarioEditar != null ? Html.escapar(usuarioEditar.getNombre()) : "" %>">

                    <label for="password">Contraseña:</label>
                    <input type="password" id="password" name="password" required
                           value="<%= usuarioEditar != null ? Html.escapar(usuarioEditar.getPassword()) : "" %>">

                    <div class="botones">
                        <input type="submit" value="<%= usuarioEditar != null ? "Actualizar" : "Agregar" %>">
                        <% if (usuarioEditar != null) { %>
                            <a href="usuarios">Cancelar</a>
                        <% } %>
                    </div>
                </form>
            </div>

            <div class="caja">
                <h2>Usuarios registrados</h2>
                <table>
                    <thead>
                        <tr>
                            <th>Usuario</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (usuarios != null) {
                            for (Usuario u : usuarios) { %>
                        <tr>
                            <td><%= Html.escapar(u.getNombre()) %></td>
                            <td class="acciones">
                                <a href="usuarios?editar=<%= u.getId() %>">Editar</a>
                                &nbsp;|&nbsp;
                                <form action="usuarios" method="post"
                                      onsubmit="return confirm('¿Eliminar este usuario?');">
                                    <input type="hidden" name="accion" value="eliminar">
                                    <input type="hidden" name="id" value="<%= u.getId() %>">
                                    <button type="submit">Eliminar</button>
                                </form>
                            </td>
                        </tr>
                        <% } } %>
                    </tbody>
                </table>
            </div>
        </div>
    </body>
</html>
