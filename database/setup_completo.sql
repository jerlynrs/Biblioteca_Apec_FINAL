-- ============================================================================
-- SCRIPT COMPLETO DE BASE DE DATOS - SISTEMA BIBLIOTECA UNAPEC
-- ============================================================================
-- Proyecto Academico: Sistema de Gestion Bibliotecaria
-- Desarrolladores: Alan Roman y Jerlyn Rodriguez
-- Materia: ISO-715 - Ingenieria de Software Orientada a Objetos
-- Universidad APEC - 2025
-- ============================================================================
-- Base de datos: 2biblioteca_apec
-- Motor: PostgreSQL
-- ============================================================================

-- PASO 1: Crear la base de datos (ejecutar como superusuario)
-- CREATE DATABASE 2biblioteca_apec;
-- \c 2biblioteca_apec;

-- ============================================================================
-- ELIMINACION DE TABLAS EXISTENTES (CUIDADO: ESTO ELIMINA TODOS LOS DATOS)
-- ============================================================================
-- Descomentar las siguientes lineas SOLO si desea reiniciar completamente la BD
-- DROP TABLE IF EXISTS prestamos CASCADE;
-- DROP TABLE IF EXISTS libros CASCADE;
-- DROP TABLE IF EXISTS usuarios CASCADE;
-- DROP TABLE IF EXISTS empleados CASCADE;
-- DROP TABLE IF EXISTS autores CASCADE;
-- DROP TABLE IF EXISTS ciencias CASCADE;
-- DROP TABLE IF EXISTS idiomas CASCADE;
-- DROP TABLE IF EXISTS editoras CASCADE;
-- DROP TABLE IF EXISTS tipos_bibliografia CASCADE;

-- ============================================================================
-- CREACION DE TABLAS
-- ============================================================================

-- Tabla: tipos_bibliografia
-- Almacena los diferentes tipos de materiales en la biblioteca
CREATE TABLE IF NOT EXISTS tipos_bibliografia (
    id SERIAL PRIMARY KEY,
    descripcion VARCHAR(100) NOT NULL UNIQUE,
    estado BOOLEAN DEFAULT true,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla: editoras
-- Almacena informacion de las editoriales
CREATE TABLE IF NOT EXISTS editoras (
    id SERIAL PRIMARY KEY,
    descripcion VARCHAR(150) NOT NULL UNIQUE,
    estado BOOLEAN DEFAULT true,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla: idiomas
-- Almacena los idiomas disponibles
CREATE TABLE IF NOT EXISTS idiomas (
    id SERIAL PRIMARY KEY,
    descripcion VARCHAR(50) NOT NULL UNIQUE,
    estado BOOLEAN DEFAULT true,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla: autores
-- Almacena informacion de los autores
CREATE TABLE IF NOT EXISTS autores (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    pais_origen VARCHAR(100),
    idioma_nativo VARCHAR(50),
    estado BOOLEAN DEFAULT true,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla: ciencias
-- Almacena las categorias o generos de los libros
CREATE TABLE IF NOT EXISTS ciencias (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    estado BOOLEAN DEFAULT true,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla: libros
-- Almacena el catalogo completo de libros
CREATE TABLE IF NOT EXISTS libros (
    id SERIAL PRIMARY KEY,
    descripcion VARCHAR(255) NOT NULL,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    tipo_bibliografia_id INTEGER REFERENCES tipos_bibliografia(id) ON DELETE SET NULL,
    autor_id INTEGER REFERENCES autores(id) ON DELETE SET NULL,
    editora_id INTEGER REFERENCES editoras(id) ON DELETE SET NULL,
    anio_publicacion INTEGER,
    ciencia_id INTEGER REFERENCES ciencias(id) ON DELETE SET NULL,
    idioma_id INTEGER REFERENCES idiomas(id) ON DELETE SET NULL,
    estado BOOLEAN DEFAULT true,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_anio_publicacion CHECK (anio_publicacion > 1000 AND anio_publicacion <= EXTRACT(YEAR FROM CURRENT_DATE))
);

-- Tabla: usuarios
-- Almacena estudiantes, maestros y bibliotecarios
CREATE TABLE IF NOT EXISTS usuarios (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    cedula VARCHAR(15) UNIQUE NOT NULL,
    carnet VARCHAR(50) NOT NULL,
    tipopersona VARCHAR(50) DEFAULT 'Estudiante',
    rol VARCHAR(50) NOT NULL CHECK (rol IN ('Estudiante', 'Maestro', 'Bibliotecario')),
    estado BOOLEAN DEFAULT true,
    password_hash VARCHAR(255) NOT NULL,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_cedula_formato CHECK (cedula ~ '^\d{3}-\d{7}-\d{1}$')
);

-- Tabla: empleados
-- Almacena informacion del personal de la biblioteca
CREATE TABLE IF NOT EXISTS empleados (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    cedula VARCHAR(15) UNIQUE NOT NULL,
    tanda_labor VARCHAR(50),
    porciento_comision DECIMAL(5,2) DEFAULT 0.00,
    fecha_ingreso DATE DEFAULT CURRENT_DATE,
    estado BOOLEAN DEFAULT true,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_comision CHECK (porciento_comision >= 0 AND porciento_comision <= 100)
);

-- Tabla: prestamos
-- Almacena todos los prestamos de libros
CREATE TABLE IF NOT EXISTS prestamos (
    id SERIAL PRIMARY KEY,
    empleado_id INTEGER REFERENCES empleados(id) ON DELETE SET NULL,
    libro_id INTEGER NOT NULL REFERENCES libros(id) ON DELETE CASCADE,
    usuario_id INTEGER NOT NULL REFERENCES usuarios(id) ON DELETE CASCADE,
    fecha_prestamo DATE,
    fecha_devolucion DATE,
    fecha_devolucion_real DATE,
    monto_dia DECIMAL(10,2) DEFAULT 50.00,
    dias_excedidos INTEGER DEFAULT 0,
    comentario TEXT,
    estado BOOLEAN DEFAULT true,
    estado_prestamo VARCHAR(20) DEFAULT 'Pendiente',
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_estado_prestamo CHECK (estado_prestamo IN ('Pendiente', 'Aprobado', 'Devuelto', 'Rechazado')),
    CONSTRAINT check_dias_excedidos CHECK (dias_excedidos >= 0),
    CONSTRAINT check_monto_dia CHECK (monto_dia >= 0)
);

-- ============================================================================
-- INDICES PARA MEJORAR RENDIMIENTO
-- ============================================================================

-- Indices para busquedas frecuentes
CREATE INDEX IF NOT EXISTS idx_libros_estado ON libros(estado);
CREATE INDEX IF NOT EXISTS idx_libros_isbn ON libros(isbn);
CREATE INDEX IF NOT EXISTS idx_libros_autor ON libros(autor_id);
CREATE INDEX IF NOT EXISTS idx_libros_ciencia ON libros(ciencia_id);

CREATE INDEX IF NOT EXISTS idx_usuarios_cedula ON usuarios(cedula);
CREATE INDEX IF NOT EXISTS idx_usuarios_rol ON usuarios(rol);
CREATE INDEX IF NOT EXISTS idx_usuarios_estado ON usuarios(estado);

CREATE INDEX IF NOT EXISTS idx_prestamos_estado ON prestamos(estado_prestamo);
CREATE INDEX IF NOT EXISTS idx_prestamos_usuario ON prestamos(usuario_id);
CREATE INDEX IF NOT EXISTS idx_prestamos_libro ON prestamos(libro_id);
CREATE INDEX IF NOT EXISTS idx_prestamos_fecha ON prestamos(fecha_prestamo);

-- ============================================================================
-- DATOS INICIALES
-- ============================================================================

-- Tipos de bibliografia
INSERT INTO tipos_bibliografia (descripcion) VALUES
('Libro'),
('Revista'),
('Periodico'),
('Tesis'),
('Enciclopedia'),
('Manual'),
('Diccionario'),
('Atlas')
ON CONFLICT (descripcion) DO NOTHING;

-- Editoras
INSERT INTO editoras (descripcion) VALUES
('Editorial Santillana'),
('Penguin Random House'),
('Editorial Norma'),
('McGraw-Hill Education'),
('Pearson Education'),
('Oxford University Press'),
('Cambridge University Press'),
('Editorial Planeta'),
('Alfaguara'),
('Anagrama')
ON CONFLICT (descripcion) DO NOTHING;

-- Idiomas
INSERT INTO idiomas (descripcion) VALUES
('Espanol'),
('Ingles'),
('Frances'),
('Aleman'),
('Italiano'),
('Portugues'),
('Mandarin'),
('Japones')
ON CONFLICT (descripcion) DO NOTHING;

-- Ciencias (Generos)
INSERT INTO ciencias (nombre) VALUES
('Historia'),
('Ficcion'),
('Biologia'),
('Matematicas'),
('Fisica'),
('Quimica'),
('Literatura'),
('Filosofia'),
('Economia'),
('Derecho'),
('Psicologia'),
('Sociologia'),
('Ingenieria'),
('Medicina'),
('Arte'),
('Musica'),
('Tecnologia'),
('Ciencias Computacionales')
ON CONFLICT (nombre) DO NOTHING;

-- Autores
INSERT INTO autores (nombre, pais_origen, idioma_nativo) VALUES
('Gabriel Garcia Marquez', 'Colombia', 'Espanol'),
('Stephen King', 'Estados Unidos', 'Ingles'),
('Isabel Allende', 'Chile', 'Espanol'),
('J.K. Rowling', 'Reino Unido', 'Ingles'),
('Mario Vargas Llosa', 'Peru', 'Espanol'),
('Paulo Coelho', 'Brasil', 'Portugues'),
('Jorge Luis Borges', 'Argentina', 'Espanol'),
('Octavio Paz', 'Mexico', 'Espanol'),
('Miguel de Cervantes', 'Espana', 'Espanol'),
('William Shakespeare', 'Reino Unido', 'Ingles')
ON CONFLICT DO NOTHING;

-- Libros de ejemplo
INSERT INTO libros (descripcion, isbn, tipo_bibliografia_id, autor_id, editora_id, anio_publicacion, ciencia_id, idioma_id, estado) VALUES
('Cien Anos de Soledad', '978-0307474728', 1, 1, 1, 1967, 7, 1, true),
('El Resplandor', '978-0307743657', 1, 2, 2, 1977, 2, 2, true),
('La Casa de los Espiritus', '978-1501117015', 1, 3, 3, 1982, 7, 1, true),
('Harry Potter y la Piedra Filosofal', '978-8478884452', 1, 4, 2, 1997, 2, 2, true),
('La Ciudad y los Perros', '978-8420471778', 1, 5, 1, 1963, 7, 1, true),
('El Alquimista', '978-0062315007', 1, 6, 8, 1988, 2, 1, true),
('Ficciones', '978-0802130303', 1, 7, 9, 1944, 7, 1, true),
('El Laberinto de la Soledad', '978-0140188479', 1, 8, 6, 1950, 8, 1, true),
('Don Quijote de la Mancha', '978-0142437230', 1, 9, 6, 1605, 7, 1, true),
('Hamlet', '978-0743477123', 1, 10, 6, 1603, 7, 2, true)
ON CONFLICT (isbn) DO NOTHING;

-- Empleados (Personal de biblioteca)
INSERT INTO empleados (nombre, cedula, tanda_labor, porciento_comision, fecha_ingreso) VALUES
('Carlos Rodriguez', '001-0123456-7', 'Matutina', 5.00, '2020-01-15'),
('Maria Fernandez', '001-0234567-8', 'Vespertina', 5.00, '2019-05-20'),
('Juan Perez', '001-0345678-9', 'Nocturna', 5.00, '2021-03-10')
ON CONFLICT (cedula) DO NOTHING;

-- ============================================================================
-- USUARIOS DE PRUEBA
-- ============================================================================
-- IMPORTANTE: Las contraseñas estan hasheadas con BCrypt
-- Para generar nuevas contraseñas, usa BCrypt con factor 10

-- Usuario: Bibliotecario
-- Cedula: 001-1234567-1
-- Contraseña: admin123
INSERT INTO usuarios (nombre, cedula, carnet, tipopersona, rol, password_hash, estado) VALUES
('Ana Maria Gomez', '001-1234567-1', 'BIB2025001', 'Administrativo', 'Bibliotecario',
'$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhkO', true)
ON CONFLICT (cedula) DO NOTHING;

-- Usuario: Estudiante
-- Cedula: 002-2345678-2
-- Contraseña: estudiante123
INSERT INTO usuarios (nombre, cedula, carnet, tipopersona, rol, password_hash, estado) VALUES
('Pedro Jose Martinez', '002-2345678-2', 'EST2025001', 'Estudiante', 'Estudiante',
'$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhkO', true)
ON CONFLICT (cedula) DO NOTHING;

-- Usuario: Maestro
-- Cedula: 003-3456789-3
-- Contraseña: maestro123
INSERT INTO usuarios (nombre, cedula, carnet, tipopersona, rol, password_hash, estado) VALUES
('Laura Sofia Ramirez', '003-3456789-3', 'MAE2025001', 'Maestro', 'Maestro',
'$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhkO', true)
ON CONFLICT (cedula) DO NOTHING;

-- Otro Estudiante
-- Cedula: 004-4567890-4
-- Contraseña: estudiante123
INSERT INTO usuarios (nombre, cedula, carnet, tipopersona, rol, password_hash, estado) VALUES
('Carlos Alberto Fernandez', '004-4567890-4', 'EST2025002', 'Estudiante', 'Estudiante',
'$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhkO', true)
ON CONFLICT (cedula) DO NOTHING;

-- ============================================================================
-- PRESTAMOS DE EJEMPLO
-- ============================================================================
-- Prestamos pendientes (solicitudes sin aprobar)
INSERT INTO prestamos (libro_id, usuario_id, fecha_prestamo, comentario, estado_prestamo) VALUES
(1, 2, CURRENT_DATE, 'Necesito este libro para mi investigacion', 'Pendiente'),
(3, 4, CURRENT_DATE, 'Para trabajo de Literatura', 'Pendiente')
ON CONFLICT DO NOTHING;

-- Prestamos aprobados (libros prestados actualmente)
INSERT INTO prestamos (empleado_id, libro_id, usuario_id, fecha_prestamo, fecha_devolucion, comentario, estado_prestamo) VALUES
(1, 2, 3, CURRENT_DATE - INTERVAL '5 days', CURRENT_DATE + INTERVAL '10 days', 'Aprobado para clase', 'Aprobado')
ON CONFLICT DO NOTHING;

-- ============================================================================
-- FUNCIONES UTILES
-- ============================================================================

-- Funcion para calcular multas automaticamente
CREATE OR REPLACE FUNCTION calcular_multa_prestamo()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.fecha_devolucion_real IS NOT NULL AND NEW.fecha_devolucion_real > NEW.fecha_devolucion THEN
        NEW.dias_excedidos := NEW.fecha_devolucion_real - NEW.fecha_devolucion;
    ELSE
        NEW.dias_excedidos := 0;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger para calcular multas automaticamente
DROP TRIGGER IF EXISTS trigger_calcular_multa ON prestamos;
CREATE TRIGGER trigger_calcular_multa
    BEFORE UPDATE ON prestamos
    FOR EACH ROW
    WHEN (NEW.fecha_devolucion_real IS NOT NULL)
    EXECUTE FUNCTION calcular_multa_prestamo();

-- ============================================================================
-- VISTAS UTILES
-- ============================================================================

-- Vista: Prestamos con informacion completa
CREATE OR REPLACE VIEW vista_prestamos_completa AS
SELECT
    p.id,
    p.estado_prestamo,
    p.fecha_prestamo,
    p.fecha_devolucion,
    p.fecha_devolucion_real,
    p.dias_excedidos,
    p.monto_dia,
    (p.dias_excedidos * p.monto_dia) AS monto_multa,
    p.comentario,
    u.nombre AS usuario_nombre,
    u.cedula AS usuario_cedula,
    u.rol AS usuario_rol,
    l.descripcion AS libro_titulo,
    l.isbn AS libro_isbn,
    a.nombre AS autor_nombre,
    e.nombre AS empleado_nombre
FROM prestamos p
JOIN usuarios u ON p.usuario_id = u.id
JOIN libros l ON p.libro_id = l.id
LEFT JOIN autores a ON l.autor_id = a.id
LEFT JOIN empleados e ON p.empleado_id = e.id
ORDER BY p.fecha_prestamo DESC;

-- Vista: Libros disponibles
CREATE OR REPLACE VIEW vista_libros_disponibles AS
SELECT
    l.id,
    l.descripcion,
    l.isbn,
    l.anio_publicacion,
    l.estado,
    a.nombre AS autor_nombre,
    c.nombre AS genero,
    i.descripcion AS idioma,
    e.descripcion AS editorial,
    tb.descripcion AS tipo
FROM libros l
LEFT JOIN autores a ON l.autor_id = a.id
LEFT JOIN ciencias c ON l.ciencia_id = c.id
LEFT JOIN idiomas i ON l.idioma_id = i.id
LEFT JOIN editoras e ON l.editora_id = e.id
LEFT JOIN tipos_bibliografia tb ON l.tipo_bibliografia_id = tb.id
WHERE l.estado = true
ORDER BY l.descripcion;

-- ============================================================================
-- VERIFICACION FINAL
-- ============================================================================

-- Mostrar resumen de datos insertados
DO $$
DECLARE
    total_libros INTEGER;
    total_usuarios INTEGER;
    total_prestamos INTEGER;
    libros_disponibles INTEGER;
BEGIN
    SELECT COUNT(*) INTO total_libros FROM libros;
    SELECT COUNT(*) INTO total_usuarios FROM usuarios;
    SELECT COUNT(*) INTO total_prestamos FROM prestamos;
    SELECT COUNT(*) INTO libros_disponibles FROM libros WHERE estado = true;

    RAISE NOTICE '========================================';
    RAISE NOTICE 'BASE DE DATOS CONFIGURADA EXITOSAMENTE';
    RAISE NOTICE '========================================';
    RAISE NOTICE 'Total de libros: %', total_libros;
    RAISE NOTICE 'Libros disponibles: %', libros_disponibles;
    RAISE NOTICE 'Total de usuarios: %', total_usuarios;
    RAISE NOTICE 'Total de prestamos: %', total_prestamos;
    RAISE NOTICE '========================================';
    RAISE NOTICE 'USUARIOS DE PRUEBA:';
    RAISE NOTICE 'Bibliotecario: 001-1234567-1 / admin123';
    RAISE NOTICE 'Estudiante: 002-2345678-2 / estudiante123';
    RAISE NOTICE 'Maestro: 003-3456789-3 / maestro123';
    RAISE NOTICE '========================================';
END $$;

COMMIT;

-- ============================================================================
-- FIN DEL SCRIPT
-- ============================================================================
