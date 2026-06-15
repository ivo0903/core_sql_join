-- 1. CREAR LA BASE DE DATOS (Por si no tiene la base de datos creada)
CREATE DATABASE IF NOT EXISTS cliente;

-- 2. ACTIVAR LA BASE DE DATOS 
USE cliente;


-- Crear tabla 'clientes'
CREATE TABLE clientes (
    id INT AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    direccion VARCHAR(150),
    telefono VARCHAR(20),
    PRIMARY KEY (id)
);

-- Crear tabla 'pedidos'
CREATE TABLE pedidos (
    id INT AUTO_INCREMENT,
    cliente_id INT NOT NULL,
    fecha DATE NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT fk_pedidos_clientes
        FOREIGN KEY (cliente_id)
        REFERENCES clientes (id)
        ON DELETE CASCADE
);

-- 2. INSERCIÓN DE DATOS 
-- ---------------------------------------------------------------------

-- Insertar al menos 5 clientes
INSERT INTO clientes (nombre, direccion, telefono) VALUES
('Alejandro Silva', 'Av. Vitacura 1230, Santiago', '+56911112222'),
('María José Prieto', 'Calle Los Alerces 450, Concepción', '+56933334444'),
('Carlos Mendoza', 'Pasaje El Sol 89, Viña del Mar', '+56955556666'),
('Elena Roche', 'Av. El Mar 4321, Antofagasta', '+56977778888'),
('Patricia Toledo', 'Camino Real 76, Temuco', '+56999990000'),
('Critina Rojas', 'Av. El Mar 421,Valparaiso', '+569773579888'),
('Julieta Diaz', 'Camino El Rosario 76, Peñaflor', '+56999999753');


-- Insertar al menos 10 pedidos asignando correctamente cliente_id
INSERT INTO pedidos (cliente_id, fecha, total) VALUES
(1, '2026-05-10', 45000.50),  
(1, '2026-05-15', 12500.00),  
(2, '2026-05-20', 89990.00),  
(3, '2026-05-22', 150000.00), 
(4, '2026-05-25', 25500.00),  
(1, '2026-05-28', 32000.00),  
(3, '2026-06-01', 67500.90),  
(5, '2026-06-02', 18900.00),  
(2, '2026-06-05', 42000.00),  
(3, '2026-06-10', 10500.00),
(6, '2026-06-10', 23600.00),
(7, '2026-06-10', 105000.00),
(6, '2026-06-11', 9500.00),
(2, '2026-06-12', 55000.00);  


SELECT * FROM clientes;
SELECT * FROM pedidos;

-- Requerimiento: Proyectar todos los clientes y sus respectivos pedidos
SELECT 
    c.id AS cliente_id,
    c.nombre AS cliente_nombre,
    p.id AS pedido_id,
    p.fecha,
    p.total
FROM clientes c
INNER JOIN pedidos p ON c.id = p.cliente_id
ORDER BY c.id, p.fecha;

-- Requerimiento: Proyectar pedidos de un cliente específico por su ID
SELECT 
    id AS pedido_id,
    cliente_id,
    fecha,
    total
FROM pedidos
WHERE cliente_id = 1
ORDER BY fecha DESC;

-- Requerimiento: Calcular el total de todos los pedidos para cada cliente
SELECT 
    c.id AS cliente_id,
    c.nombre AS cliente_nombre,
    SUM(p.total) AS total_acumulado_compras,
    COUNT(p.id) AS cantidad_pedidos
FROM clientes c
INNER JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.id, c.nombre
ORDER BY total_acumulado_compras DESC;

-- Elimina al cliente con ID 4 (y sus pedidos se borrarán automáticamente en cascada)
DELETE FROM clientes WHERE id = 5;

-- Requerimiento: Proyectar los tres clientes con más pedidos
SELECT 
    c.id AS cliente_id,
    c.nombre AS cliente_nombre,
    COUNT(p.id) AS numero_de_pedidos
FROM clientes c
INNER JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.id, c.nombre
ORDER BY numero_de_pedidos DESC
LIMIT 3;

-- Requerimiento: Top 3 de clientes con el total de dinero sumado
SELECT 
    c.id AS cliente_id,
    c.nombre AS cliente_nombre,
    COUNT(p.id) AS numero_de_pedidos,
    SUM(p.total) AS total_dinero_sumado
FROM clientes c
INNER JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.id, c.nombre
ORDER BY total_dinero_sumado DESC
LIMIT 3;

-- Requerimiento: Buscar el Top 3 por cantidad de pedidos, pero ordenados por dinero
SELECT * FROM (
    -- 1. Esta subconsulta interna encuentra a los 3 clientes con más pedidos
    SELECT 
        c.id AS cliente_id,
        c.nombre AS cliente_nombre,
        COUNT(p.id) AS numero_de_pedidos,
        SUM(p.total) AS total_dinero_sumado
    FROM clientes c
    INNER JOIN pedidos p ON c.id = p.cliente_id
    GROUP BY c.id, c.nombre
    ORDER BY numero_de_pedidos DESC
    LIMIT 3
) AS top_3_pedidos
-- 2. La consulta externa toma a esos 3 ganadores y los re-ordena por dinero
ORDER BY total_dinero_sumado DESC;

