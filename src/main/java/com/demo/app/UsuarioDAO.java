package com.demo.app;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UsuarioDAO {

    public List<Usuario> listar() throws SQLException {
        String sql = "SELECT id, nombre, password FROM usuarios ORDER BY id";
        List<Usuario> usuarios = new ArrayList<>();

        try (Connection conexion = Conexion.obtener();
             PreparedStatement statement = conexion.prepareStatement(sql);
             ResultSet rs = statement.executeQuery()) {

            while (rs.next()) {
                usuarios.add(new Usuario(rs.getInt("id"), rs.getString("nombre"), rs.getString("password")));
            }
        }
        return usuarios;
    }

    public Usuario obtenerPorId(int id) throws SQLException {
        String sql = "SELECT id, nombre, password FROM usuarios WHERE id = ?";

        try (Connection conexion = Conexion.obtener();
             PreparedStatement statement = conexion.prepareStatement(sql)) {

            statement.setInt(1, id);
            try (ResultSet rs = statement.executeQuery()) {
                if (rs.next()) {
                    return new Usuario(rs.getInt("id"), rs.getString("nombre"), rs.getString("password"));
                }
                return null;
            }
        }
    }

    public void crear(String nombre, String password) throws SQLException {
        String sql = "INSERT INTO usuarios (nombre, password) VALUES (?, ?)";

        try (Connection conexion = Conexion.obtener();
             PreparedStatement statement = conexion.prepareStatement(sql)) {

            statement.setString(1, nombre);
            statement.setString(2, password);
            statement.executeUpdate();
        }
    }

    public void actualizar(int id, String nombre, String password) throws SQLException {
        String sql = "UPDATE usuarios SET nombre = ?, password = ? WHERE id = ?";

        try (Connection conexion = Conexion.obtener();
             PreparedStatement statement = conexion.prepareStatement(sql)) {

            statement.setString(1, nombre);
            statement.setString(2, password);
            statement.setInt(3, id);
            statement.executeUpdate();
        }
    }

    public void eliminar(int id) throws SQLException {
        String sql = "DELETE FROM usuarios WHERE id = ?";

        try (Connection conexion = Conexion.obtener();
             PreparedStatement statement = conexion.prepareStatement(sql)) {

            statement.setInt(1, id);
            statement.executeUpdate();
        }
    }
}
