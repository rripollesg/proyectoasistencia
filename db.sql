-- =============================================
-- CREACIÓN DE BASE DE DATOS PARA SISTEMA DE FICHAJE
-- =============================================

-- Crear la base de datos (si no existe)
CREATE DATABASE IF NOT EXISTS systemfichaje 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

-- Usar la base de datos creada
USE systemfichaje;

-- =============================================
-- TABLA: USUARIOS
-- =============================================
CREATE TABLE IF NOT EXISTS users (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    usuario VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    rol ENUM('admin', 'usuario') NOT NULL DEFAULT 'usuario',
    nie VARCHAR(20) DEFAULT NULL,
    
    -- Índices para mejorar rendimiento
    INDEX idx_usuario (usuario),
    INDEX idx_rol (rol)
    
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- TABLA: REGISTROS DE ACCESO (ENTRADA/SALIDA)
-- =============================================
CREATE TABLE IF NOT EXISTS access_log (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id INT UNSIGNED NOT NULL,
    type ENUM('entrada', 'salida') NOT NULL,
    timestamp DATETIME NOT NULL,
    latitude DECIMAL(10, 8) DEFAULT NULL,
    longitude DECIMAL(11, 8) DEFAULT NULL,
    
    -- Clave foránea para relacionar con usuarios
    CONSTRAINT fk_access_user 
        FOREIGN KEY (user_id) 
        REFERENCES users(id) 
        ON DELETE CASCADE 
        ON UPDATE CASCADE,
    
    -- Índices para consultas frecuentes
    INDEX idx_user_timestamp (user_id, timestamp DESC),
    INDEX idx_timestamp (timestamp DESC),
    INDEX idx_type (type)
    
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- DATOS DE PRUEBA (OPCIONAL)
-- =============================================

-- Usuario administrador de prueba (contraseña: admin123)
--INSERT INTO users (usuario, password, rol, nie) VALUES 
--('admin', '$2y$10$YOUR_HASH_HERE', 'admin', 'ADMIN001');

-- Usuario normal de prueba (contraseña: user123)
--INSERT INTO users (usuario, password, rol, nie) VALUES 
--('usuario1', '$2y$10$YOUR_HASH_HERE', 'usuario', 'USER001');

-- =============================================
-- INSTRUCCIONES PARA GENERAR CONTRASEÑAS
-- =============================================
/*
Para crear contraseñas seguras, usa PHP:
$password_hash = password_hash('tu_contraseña', PASSWORD_DEFAULT);
echo $password_hash;
*/