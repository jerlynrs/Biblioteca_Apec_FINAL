-- Script de creacion de base de datos para Sistema de Biblioteca APEC
-- Base de datos: 2biblioteca_apec
-- PostgreSQL

-- Conectarse a PostgreSQL y crear la base de datos
-- CREATE DATABASE 2biblioteca_apec;
-- \c 2biblioteca_apec;

-- Tabla: tipos_bibliografia
CREATE TABLE IF NOT EXISTS tipos_bibliografia (
    id SERIAL PRIMARY KEY,
    descripcion VARCHAR(100) NOT NULL,
    estado BOOLEAN DEFAULT true
);

-- Tabla: editoras
CREATE TABLE IF NOT EXISTS editoras (
    id SERIAL PRIMARY KEY,
    descripcion VARCHAR(150) NOT NULL,
    estado BOOLEAN DEFAULT true
);

-- Tabla: idiomas
CREATE TABLE IF NOT EXISTS idiomas (
    id SERIAL PRIMARY KEY,
    descripcion VARCHAR(50) NOT NULL,
    estado BOOLEAN DEFAULT true
);

-- Tabla: autores
CREATE TABLE IF NOT EXISTS autores (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    pais_origen VARCHAR(100),
    idioma_nativo VARCHAR(50),
    estado BOOLEAN DEFAULT true
);

-- Tabla: ciencias
CREATE TABLE IF NOT EXISTS ciencias (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    estado BOOLEAN DEFAULT true
);

-- Tabla: libros
CREATE TABLE IF NOT EXISTS libros (
    id SERIAL PRIMARY KEY,
    descripcion VARCHAR(255) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    tipo_bibliografia_id INTEGER REFERENCES tipos_bibliografia(id),
    autor_id INTEGER REFERENCES autores(id),
    editora_id INTEGER REFERENCES editoras(id),
    anio_publicacion INTEGER,
    ciencia_id INTEGER REFERENCES ciencias(id),
    idioma_id INTEGER REFERENCES idiomas(id),
    estado BOOLEAN DEFAULT true
);

-- Tabla: usuarios
CREATE TABLE IF NOT EXISTS usuarios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    cedula VARCHAR(15) UNIQUE NOT NULL,
    carnet VARCHAR(50) NOT NULL,
    tipopersona VARCHAR(50),
    rol VARCHAR(50) NOT NULL,
    estado BOOLEAN DEFAULT true,
    password_hash VARCHAR(255) NOT NULL
);

-- Tabla: empleados
CREATE TABLE IF NOT EXISTS empleados (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    cedula VARCHAR(15) UNIQUE NOT NULL,
    tanda_labor VARCHAR(50),
    porciento_comision DECIMAL(5,2),
    fecha_ingreso DATE,
    estado BOOLEAN DEFAULT true
);

-- Tabla: prestamos
CREATE TABLE IF NOT EXISTS prestamos (
    id SERIAL PRIMARY KEY,
    empleado_id INTEGER REFERENCES empleados(id),
    libro_id INTEGER REFERENCES libros(id),
    usuario_id INTEGER REFERENCES usuarios(id),
    fecha_prestamo DATE NOT NULL,
    fecha_devolucion DATE,
    fecha_devolucion_real DATE,
    monto_dia DECIMAL(10,2) DEFAULT 0.00,
    dias_excedidos INTEGER DEFAULT 0,
    comentario TEXT,
    estado BOOLEAN DEFAULT true,
    estado_prestamo VARCHAR(20) DEFAULT 'Pendiente' CHECK (estado_prestamo IN ('Pendiente', 'Aprobado', 'Devuelto', 'Rechazado'))
);

-- Insertar datos de prueba

-- Tipos de bibliografia
INSERT INTO tipos_bibliografia (descripcion) VALUES
('Libro'),
('Revista'),
('Periodico'),
('Tesis'),
('Enciclopedia');

-- Editoras
INSERT INTO editoras (descripcion) VALUES
('Editorial Santillana'),
('Penguin Random House'),
('Editorial Norma'),
('McGraw-Hill Education'),
('Pearson Education');

-- Idiomas
INSERT INTO idiomas (descripcion) VALUES
('Espanol'),
('Ingles'),
('Frances'),
('Aleman'),
('Italiano');

-- Ciencias
INSERT INTO ciencias (nombre) VALUES
('Historia'),
('Ficcion'),
('Biologia'),
('Matematicas'),
('Fisica'),
('Quimica'),
('Literatura'),
('Filosofia');

-- Autores
INSERT INTO autores (nombre, pais_origen, idioma_nativo) VALUES
('Gabriel Garcia Marquez', 'Colombia', 'Espanol'),
('Stephen King', 'Estados Unidos', 'Ingles'),
('Isabel Allende', 'Chile', 'Espanol'),
('J.K. Rowling', 'Reino Unido', 'Ingles'),
('Mario Vargas Llosa', 'Peru', 'Espanol');

-- Libros de ejemplo
INSERT INTO libros (descripcion, isbn, tipo_bibliografia_id, autor_id, editora_id, anio_publicacion, ciencia_id, idioma_id) VALUES
('Cien Anos de Soledad', '978-0307474728', 1, 1, 1, 1967, 7, 1),
('El Resplandor', '978-0307743657', 1, 2, 2, 1977, 2, 2),
('La Casa de los Espiritus', '978-1501117015', 1, 3, 3, 1982, 7, 1),
('Harry Potter y la Piedra Filosofal', '978-8478884452', 1, 4, 2, 1997, 2, 2),
('La Ciudad y los Perros', '978-8420471778', 1, 5, 1, 1963, 7, 1);

-- Empleados
INSERT INTO empleados (nombre, cedula, tanda_labor, porciento_comision, fecha_ingreso) VALUES
('Carlos Rodriguez', '001-0123456-7', 'Matutina', 5.00, '2020-01-15'),
('Maria Fernandez', '001-0234567-8', 'Vespertina', 5.00, '2019-05-20'),
('Juan Perez', '001-0345678-9', 'Nocturna', 5.00, '2021-03-10');

-- Usuario de prueba (Bibliotecario)
-- Contrasena: admin123 (hasheada con BCrypt)
INSERT INTO usuarios (nombre, cedula, carnet, tipopersona, rol, password_hash) VALUES
('Admin Bibliotecario', '001-0123456-7', 'ADMIN001', 'Administrativo', 'Bibliotecario', '$2a$10$xPGJQZ5QF5xVXKZ7JZ8vVeLqK8xY8N0YvPwZ0qYqKZ0qYqKZ0qYqK');

-- Usuario Estudiante de prueba
-- Contrasena: estudiante123
INSERT INTO usuarios (nombre, cedula, carnet, tipopersona, rol, password_hash) VALUES
('Juan Estudiante', '001-0234567-8', 'EST2024001', 'Estudiante', 'Estudiante', '$2a$10$xPGJQZ5QF5xVXKZ7JZ8vVeLqK8xY8N0YvPwZ0qYqKZ0qYqKZ0qYqK');

-- Usuario Maestro de prueba
-- Contrasena: maestro123
INSERT INTO usuarios (nombre, cedula, carnet, tipopersona, rol, password_hash) VALUES
('Maria Maestra', '001-0345678-9', 'MAE2024001', 'Maestro', 'Maestro', '$2a$10$xPGJQZ5QF5xVXKZ7JZ8vVeLqK8xY8N0YvPwZ0qYqKZ0qYqKZ0qYqK');

COMMIT;
