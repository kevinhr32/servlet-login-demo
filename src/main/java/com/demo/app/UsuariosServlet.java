package com.demo.app;

import java.io.IOException;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "UsuariosServlet", urlPatterns = {"/usuarios"})
public class UsuariosServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("nombre") == null) {
            response.sendRedirect("index.html");
            return;
        }

        try {
            String editarId = request.getParameter("editar");
            if (editarId != null && !editarId.isEmpty()) {
                request.setAttribute("usuarioEditar", usuarioDAO.obtenerPorId(Integer.parseInt(editarId)));
            }
            request.setAttribute("usuarios", usuarioDAO.listar());
        } catch (SQLException ex) {
            Logger.getLogger(UsuariosServlet.class.getName()).log(Level.SEVERE, null, ex);
            request.setAttribute("mensajeError", "No se pudo conectar con la base de datos.");
        }

        RequestDispatcher dispatcher = request.getRequestDispatcher("usuarios.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("nombre") == null) {
            response.sendRedirect("index.html");
            return;
        }

        String accion = request.getParameter("accion");

        try {
            if ("eliminar".equals(accion)) {
                usuarioDAO.eliminar(Integer.parseInt(request.getParameter("id")));
            } else if ("guardar".equals(accion)) {
                String idParam = request.getParameter("id");
                String nombre = request.getParameter("nombre");
                String password = request.getParameter("password");

                if (nombre == null || nombre.trim().isEmpty() || password == null || password.trim().isEmpty()) {
                    response.sendRedirect("usuarios?error=datos");
                    return;
                }

                if (idParam != null && !idParam.isEmpty()) {
                    usuarioDAO.actualizar(Integer.parseInt(idParam), nombre.trim(), password);
                } else {
                    usuarioDAO.crear(nombre.trim(), password);
                }
            }
            response.sendRedirect("usuarios");
        } catch (SQLIntegrityConstraintViolationException ex) {
            response.sendRedirect("usuarios?error=duplicado");
        } catch (SQLException ex) {
            Logger.getLogger(UsuariosServlet.class.getName()).log(Level.SEVERE, null, ex);
            response.sendRedirect("usuarios?error=bd");
        }
    }
}
