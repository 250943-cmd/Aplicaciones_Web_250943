-- COMANDOS PARA CREAR LA BASE DE DATOS
-- PARA MECAGEST Y SU INTERACCIÓN CON PHP 

-- 1. Creae la base de datos
CREATE database db_mecagest;

-- 2. Usar/Activar la Base De Datos 
USE db_mecagest;

-- 3. Crear la Tabla de Usuarios
CREATE TABLE usuarios (
id INT AUTO_INCREMENT PRIMARY KEY,
nombre VARCHAR(100) NOT NULL,
email VARCHAR (100) NOT NULL UNIQUE,
pasword VARCHAR (255) NOT NULL,
create_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
update_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
   ON UPDATE CURRENT_TIMESTAMP,
status TINYINT DEFAULT 1
);

-- 4. Visualizar la estructura de la tabla
DESCRIBE usuarios;

-- 5. Seleccionar los registros de la tabla
SELECT * FROM usuarios;

-- 6. Ejemplo de inserción de un nuevo usuario
INSERT INTO usuarios VALUES(DEFAULT,"Yair Sampayo" , "yair@gmail.com",
md5("querty123"), now(), null, 1);

-- 7. Inserción multiple de otros  dos usuarios
INSERT INTO usuarios (nombre,email,password) values
("Albertho Salas", "albertsalas@gmail.com", md5("12345")),
("Jose Martinez", "Jose@gmail.com", md5("6789"))





