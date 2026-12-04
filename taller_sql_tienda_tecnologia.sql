-- =====================================================
-- TALLER SQL: DDL, DML Y DQL - TiendaTecnologiaBD
-- =====================================================

-- ================= NIVEL 1: DDL =================

-- 1. Crear la base de datos (sin error si ya existe)
CREATE DATABASE IF NOT EXISTS TiendaTecnologiaBD;

-- 2. Seleccionar la base de datos
USE TiendaTecnologiaBD;

-- 3. Crear la tabla Categoria
CREATE TABLE Categoria (
    CategoriaID INT PRIMARY KEY AUTO_INCREMENT,
    NombreCategoria VARCHAR(60) NOT NULL,
    Descripcion VARCHAR(150)
);

-- 4. Crear la tabla Producto con clave foránea a Categoria
CREATE TABLE Producto (
    ProductoID INT PRIMARY KEY AUTO_INCREMENT,
    NombreProducto VARCHAR(100) NOT NULL,
    Marca VARCHAR(50),
    Precio DECIMAL(10,2) NOT NULL,
    Stock INT NOT NULL DEFAULT 0,
    CategoriaID INT NOT NULL,
    FOREIGN KEY (CategoriaID) REFERENCES Categoria(CategoriaID)
);

-- ================= NIVEL 2: DML =================

-- 5. Insertar cinco categorías
INSERT INTO Categoria (NombreCategoria, Descripcion) VALUES
('Computadores', 'Computadores portátiles y de escritorio'),
('Periféricos', 'Mouse, teclados y accesorios de entrada'),
('Almacenamiento', 'Memorias USB y discos duros'),
('Telefonía', 'Teléfonos celulares y accesorios'),
('Redes', 'Routers y equipos de conectividad');

-- 6. Insertar ocho productos
INSERT INTO Producto (NombreProducto, Marca, Precio, Stock, CategoriaID) VALUES
('Computador portátil HP 15', 'HP', 2800000, 8, 1),
('Computador de escritorio Lenovo', 'Lenovo', 2200000, 5, 1),
('Mouse inalámbrico M170', 'Logitech', 55000, 40, 2),
('Teclado mecánico K380', 'Logitech', 150000, 25, 2),
('Memoria USB 64GB', 'Kingston', 30000, 100, 3),
('Disco duro externo 1TB', 'Seagate', 280000, 15, 3),
('Celular Galaxy A15', 'Samsung', 750000, 12, 4),
('Router Archer C6', 'TP-Link', 180000, 3, 5);

-- Desactiva el modo seguro de Workbench para usar UPDATE y DELETE con WHERE por nombre
SET SQL_SAFE_UPDATES = 0;

-- 7. Modificar el precio del Mouse inalámbrico M170
UPDATE Producto
SET Precio = 70000
WHERE NombreProducto = 'Mouse inalámbrico M170';

-- 8. Actualizar el stock del Router Archer C6
UPDATE Producto
SET Stock = 10
WHERE NombreProducto = 'Router Archer C6';

-- 9. Eliminar la Memoria USB 64GB
DELETE FROM Producto
WHERE NombreProducto = 'Memoria USB 64GB';

-- ================= NIVEL 3: DQL =================

-- 10. Consultar todas las categorías
SELECT * FROM Categoria;

-- 11. Consultar todos los productos
SELECT * FROM Producto;

-- 12. Mostrar solo nombre, marca y precio
SELECT NombreProducto, Marca, Precio FROM Producto;

-- 13. Productos con precio superior a $200.000
SELECT * FROM Producto WHERE Precio > 200000;

-- 14. Productos con stock menor o igual a 10
SELECT * FROM Producto WHERE Stock <= 10;

-- 15. Productos de la marca Logitech
SELECT * FROM Producto WHERE Marca = 'Logitech';

-- 16. Productos con precio entre $100.000 y $1.000.000
SELECT * FROM Producto WHERE Precio BETWEEN 100000 AND 1000000;

-- 17. Productos cuyo nombre comienza por la letra C
SELECT * FROM Producto WHERE NombreProducto LIKE 'C%';

-- 18. Productos ordenados por precio de menor a mayor
SELECT * FROM Producto ORDER BY Precio ASC;

-- 19. Productos ordenados por stock de mayor a menor
SELECT * FROM Producto ORDER BY Stock DESC;

-- 20. Productos de las categorías 1 o 2
SELECT * FROM Producto WHERE CategoriaID IN (1, 2);