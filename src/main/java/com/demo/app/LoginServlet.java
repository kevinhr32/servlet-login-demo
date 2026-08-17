package com.demo.app;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet que valida credenciales contra la base de datos MySQL "servlet_demo".
 */
@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String nombre = request.getParameter("nombre");
        String password = request.getParameter("password");

        String sql = "SELECT * FROM usuarios WHERE nombre = ? AND password = ?";

        try (Connection conexion = Conexion.obtener();
             PreparedStatement statement = conexion.prepareStatement(sql)) {

            statement.setString(1, nombre);
            statement.setString(2, password);

            try (ResultSet rs = statement.executeQuery()) {
                if (rs.next()) {
                    request.getSession().setAttribute("nombre", nombre);
                    response.sendRedirect("panel.jsp");
                } else {
                    response.sendRedirect("index.html?error=1");
                }
            }

        } catch (SQLException ex) {
            Logger.getLogger(LoginServlet.class.getName()).log(Level.SEVERE, null, ex);
            response.sendRedirect("index.html?error=1");
        }
    }

    @Override
    public String getServletInfo() {
        return "Servlet de autenticacion contra MySQL - proyecto demo";
    }
}
