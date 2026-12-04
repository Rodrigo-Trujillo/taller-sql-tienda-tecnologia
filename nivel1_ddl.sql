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