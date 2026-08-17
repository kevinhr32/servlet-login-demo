package com.demo.app;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class Conexion {

    private static final String URL = "jdbc:mysql://localhost:3306/servlet_demo?serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "";

    private Conexion() {
    }

    public static Connection obtener() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException ex) {
            throw new SQLException("Driver de MySQL no encontrado", ex);
        }
        return DriverManager.getConnection(URL, DB_USER, DB_PASSWORD);
    }
}
