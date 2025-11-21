/*
 * Script: Base de datos - Tienda de perfumes
 * Curso: Programación Web
 * Autor: (pon tu nombre aquí)
 *
 * Uso rápido:
 * - Si lo abres en phpMyAdmin puedes importar el archivo o pegar su contenido y ejecutarlo.
 * - Incluye la estructura (tablas y llaves) y algunos datos de ejemplo.
 * - Recomendación: revisar precios y rutas de imagen antes de usarlo en un entorno real.
 *
 * Nota para quien lo vaya a usar:
 * - Es un ejemplo didáctico pensado para practicar modelado relacional y consultas.
 * - Haz una copia de seguridad de tu base de datos antes de importar nada en producción.
 */

-- --------------------------------------------------------
-- PARTE 1: CREACIÓN DE LAS TABLAS (EL 'PLANO')
-- --------------------------------------------------------

-- Creación de la tabla 'Categorias'
-- Aquí es donde guardo 'Femenino', 'Masculino', etc.
-- La separo para normalizar los datos y no repetir texto.
CREATE TABLE Categorias (
    id_categoria INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL
);

-- Creación de la tabla 'Productos'
-- Esta es la tabla principal de la tienda.
CREATE TABLE Productos (
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(255) NOT NULL,
    descripcion TEXT,
    -- Uso DECIMAL(10, 2) porque es el tipo de dato correcto para dinero (10 dígitos, 2 decimales)
    precio DECIMAL(10, 2) NOT NULL,
    precio_original DECIMAL(10, 2),
    en_oferta BOOLEAN DEFAULT false,
    ruta_imagen VARCHAR(255),
    
    -- Esta columna 'id_categoria' es el 'pegamento'
    id_categoria INT,
    
    -- Aquí defino la LLAVE FORÁNEA (Foreign Key)
    -- Le digo que esta columna 'id_categoria' HACE REFERENCIA
    -- a la columna 'id_categoria' de la tabla 'Categorias'.
    FOREIGN KEY (id_categoria) REFERENCES Categorias(id_categoria)
);

-- Creación de la tabla 'Comentarios'
-- Aquí se guardan las reseñas que los usuarios dejan.
CREATE TABLE Comentarios (
    id_comentario INT PRIMARY KEY AUTO_INCREMENT,
    nombre_autor VARCHAR(150),
    texto_comentario TEXT NOT NULL,
    -- La calificación de 1 a 5 estrellas
    calificacion INT,
    
    -- Esto pone la fecha y hora automáticamente cuando se crea el comentario
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    -- El 'pegamento' que une el comentario con el producto
    id_producto INT,
    
    -- La LLAVE FORÁNEA que conecta con la tabla 'Productos'
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto)
);

-- --------------------------------------------------------
-- PARTE 2: INSERCIÓN DE DATOS DE PRUEBA (POBLAR LA BASE)
-- --------------------------------------------------------
-- Aviso importante (datos de ejemplo):
-- Los registros que siguen son solo muestras para que pruebes la tienda.
-- Cambia nombres, precios y rutas de imagen según tu proyecto antes de llevar esto a
-- un entorno real. Si vas a importar datos reales, haz una copia de seguridad primero.

-- Inserto las 3 categorías base
INSERT INTO Categorias (nombre) VALUES 
('Femenino'), 
('Masculino'), 
('Unisex');

-- Inserto 4 productos de ejemplo, cada uno conectado a su categoría por el ID
-- (Como 'Femenino' fue el primero, tiene ID=1. 'Masculino' ID=2, 'Unisex' ID=3)
INSERT INTO Productos (nombre, descripcion, precio, id_categoria, ruta_imagen, en_oferta, precio_original) VALUES
(
    'Inspiración Nº 18 - Good Girl', 
    'Una fragancia audaz y sofisticada, inspirada en la dualidad de la mujer moderna.',
    75000,
    1,
    'img/perfume-1.jpg',
    true,
    85000
),
(
    'Inspiración Nº 22 - La Vie Est Belle', 
    'Un aroma que celebra la belleza de la vida. Con notas dulces y florales.',
    90000,
    1,
    'img/perfume-2.jpg',
    false,
    NULL
),
(
    'Inspiración Nº 05 - Sauvage', 
    'Una composición radicalmente fresca, dictada por un nombre que suena como un manifiesto.',
    85000,
    2,
    'img/perfume-3.jpg',
    false,
    NULL
),
(
    'Inspiración Nº 77 - CK One', 
    'La fragancia icónica que desafía las convenciones. Un aroma limpio y universal.',
    80000,
    3,
    'img/perfume-4.jpg',
    false,
    NULL
);

-- Inserto 2 comentarios de ejemplo para el primer producto (ID=1)
INSERT INTO Comentarios (nombre_autor, texto_comentario, calificacion, id_producto) VALUES
(
    'Ana María', 
    '¡Me encantó esta fragancia! Huele delicioso y dura todo el día.', 
    5,
    1
),
(
    'Carlos R.', 
    'Se lo regalé a mi esposa y le fascinó. 100% recomendado.', 
    5,
    1
);

-- Inserto 1 comentario para el tercer producto (ID=3)
INSERT INTO Comentarios (nombre_autor, texto_comentario, calificacion, id_producto) VALUES
(
    'David', 
    'Muy buena, huele casi idéntica a la original. Buena compra.', 
    4,
    3
);

