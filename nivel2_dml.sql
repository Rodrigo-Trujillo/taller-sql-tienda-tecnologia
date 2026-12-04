USE TiendaTecnologiaBD;

-- 5. Insertar cinco categorías
INSERT INTO Categoria (NombreCategoria, Descripcion) VALUES
('Computadores','Computadores portátiles y de escritorio'),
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

-- Desactiva el modo seguro de Workbench para poder usar UPDATE y DELETE con WHERE por nombre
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