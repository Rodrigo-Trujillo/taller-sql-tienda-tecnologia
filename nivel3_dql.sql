USE TiendaTecnologiaBD;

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