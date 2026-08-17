-- Script de creacion de la base de datos para el proyecto servlet-login-demo
-- Ejecutar en phpMyAdmin o con: mysql -u root < servlet_demo.sql

CREATE DATABASE IF NOT EXISTS servlet_demo
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_general_ci;

USE servlet_demo;

CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(50) NOT NULL
);

-- Usuario de prueba para la demo (usuario: admin / contraseña: admin123)
INSERT INTO usuarios (nombre, password)
VALUES ('admin', 'admin123')
ON DUPLICATE KEY UPDATE password = VALUES(password);
