-- Creación de la base de datos en PostgreSQL
-- ============================================================================
-- 1. ESTRUCTURA DE LAS TABLAS (DDL)
-- ============================================================================

-- Tabla de Clientes
CREATE TABLE IF NOT EXISTS clientes (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de Productos
CREATE TABLE IF NOT EXISTS productos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio NUMERIC(10, 2) NOT NULL CHECK (precio >= 0),
    stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0)
);

-- Tabla de Pedidos (Relaciona clientes y productos)
CREATE TABLE IF NOT EXISTS pedidos (
    id SERIAL PRIMARY KEY,
    cliente_id INTEGER REFERENCES clientes(id) ON DELETE CASCADE,
    producto_id INTEGER REFERENCES productos(id) ON DELETE RESTRICT,
    cantidad INTEGER NOT NULL CHECK (cantidad > 0),
    fecha_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total NUMERIC(10, 2) NOT NULL CHECK (total >= 0)
);

-- Índices para optimizar búsquedas y cruces de tablas
CREATE INDEX IF NOT EXISTS idx_pedidos_cliente ON pedidos(cliente_id);
CREATE INDEX IF NOT EXISTS idx_pedidos_producto ON pedidos(producto_id);

-- ============================================================================
-- 2. INSERCIÓN DE DATOS (DML)
-- ============================================================================

-- Insertar Clientes (30 clientes)
INSERT INTO clientes (nombre, email, telefono, fecha_registro) VALUES
('Juan Pérez', 'juan.perez@email.com', '1122334455', '2026-01-10 10:00:00'),
('María López', 'maria.lopez@email.com', '9988776655', '2026-01-15 11:30:00'),
('Carlos Gómez', 'carlos.gomez@email.com', NULL, '2026-02-01 09:15:00'),
('Ana Rodríguez', 'ana.rod@email.com', '1133445566', '2026-02-10 14:20:00'),
('Luis Fernández', 'luis.fer@email.com', '1144556677', '2026-02-18 16:45:00'),
('Sofía Martínez', 'sofia.m@email.com', NULL, '2026-03-01 12:00:00'),
('Diego Silva', 'diego.silva@email.com', '1155667788', '2026-03-05 10:10:00'),
('Laura Castro', 'laura.c@email.com', '1166778899', '2026-03-12 15:30:00'),
('Pedro Morales', 'pedro.m@email.com', NULL, '2026-03-20 17:00:00'),
('Lucía Herrera', 'lucia.h@email.com', '1177889900', '2026-03-25 08:45:00'),
('Esteban Quito', 'esteban.quito@email.com', '1188990011', '2026-04-02 11:15:00'),
('Clara Bella', 'clara.bella@email.com', NULL, '2026-04-10 13:25:00'),
('Javier Ruiz', 'javier.ruiz@email.com', '1199001122', '2026-04-15 10:00:00'),
('Patricia Sosa', 'patricia.s@email.com', '1122112211', '2026-04-20 14:50:00'),
('Gabriel Barbosa', 'gabigol@email.com', NULL, '2026-04-28 16:10:00'),
('Andrés Mendoza', 'andres.mendoza@email.com', '1133221100', '2026-05-01 09:00:00'),
('Camila Fuentes', 'camila.f@email.com', '1144332211', '2026-05-05 11:20:00'),
('Mateo Flores', 'mateo.flores@email.com', NULL, '2026-05-12 14:15:00'),
('Valentina Paz', 'valen.paz@email.com', '1155443322', '2026-05-18 10:45:00'),
('Nicolás Ortiz', 'nico.ortiz@email.com', '1166554433', '2026-05-24 16:30:00'),
('Isabella Díaz', 'isabella.d@email.com', NULL, '2026-06-01 12:00:00'),
('Tomás Silva', 'tomas.silva@email.com', '1177665544', '2026-06-05 15:10:00'),
('Agustina Romero', 'agus.romero@email.com', '1188776655', '2026-06-12 09:30:00'),
('Joaquín Torres', 'joaco.torres@email.com', NULL, '2026-06-18 11:00:00'),
('Florencia Benítez', 'flor.b@email.com', '1199887766', '2026-06-25 14:45:00'),
('Martín Palermo', 'eltitan@email.com', '1109122018', '2026-07-02 10:15:00'),
('Victoria Ocampo', 'victoria.o@email.com', NULL, '2026-07-08 13:25:00'),
('Bautista Soler', 'bauti.soler@email.com', '1122339988', '2026-07-15 15:50:00'),
('Delfina Cruz', 'delfi.cruz@email.com', '1133449988', '2026-07-22 17:10:00'),
('Santiago Bernabéu', 'santiago.b@email.com', NULL, '2026-07-29 11:40:00');

-- Insertar Productos (15 productos de tecnología y accesorios de oficina)
INSERT INTO productos (nombre, descripcion, precio, stock) VALUES
('Laptop Pro', 'Notebook de alto rendimiento de 16 pulgadas', 1200.00, 15),
('Mouse Inalámbrico', 'Mouse ergonómico con conexión Bluetooth', 25.50, 50),
('Teclado Mecánico', 'Teclado retroiluminado RGB switches rojos', 80.00, 30),
('Monitor 27" 4K', 'Monitor IPS con resolución Ultra HD y 144Hz', 350.00, 20),
('Auriculares Noise Cancelling', 'Auriculares over-ear con cancelación de ruido activa', 150.00, 25),
('Disco Externo 2TB', 'Disco rígido portátil USB 3.0', 75.00, 40),
('Hub USB-C', 'Adaptador multiporta HDMI, USB 3.0 y lector SD', 45.00, 35),
('Silla Gamer', 'Silla ergonómica reclinable con soporte lumbar', 250.00, 12),
('Webcam 1080p', 'Cámara web Full HD con micrófono incorporado', 60.00, 18),
('Pad Mouse XL', 'Alfombrilla antideslizante extra grande', 15.00, 60),
('Micrófono Condensador', 'Micrófono USB para streaming y podcasts', 110.00, 15),
('Soporte Monitor Doble', 'Brazo articulado para escritorio de doble pantalla', 70.00, 22),
('Cargador Rápido 65W', 'Cargador de pared GaN con múltiples puertos USB-C', 35.00, 45),
('Luz de Escritorio LED', 'Lámpara con brillo y temperatura de color regulables', 28.00, 28),
('Cable HDMI 2.1 2m', 'Cable ultra alta velocidad compatible con 8K', 12.50, 80);

-- Insertar Pedidos (80 pedidos simulando transacciones a lo largo del tiempo)
INSERT INTO pedidos (cliente_id, producto_id, cantidad, fecha_pedido, total) VALUES
(1, 1, 1, '2026-01-12 14:30:00', 1200.00),
(1, 2, 2, '2026-01-12 14:35:00', 51.00),
(2, 3, 1, '2026-01-18 10:15:00', 80.00),
(3, 4, 1, '2026-02-05 16:20:00', 350.00),
(3, 2, 1, '2026-02-05 16:22:00', 25.50),
(4, 5, 2, '2026-02-12 11:00:00', 300.00),
(4, 7, 1, '2026-02-15 09:40:00', 45.00),
(5, 6, 1, '2026-02-20 18:10:00', 75.00),
(2, 8, 1, '2026-02-25 15:30:00', 250.00),
(6, 10, 3, '2026-03-02 10:50:00', 45.00),
(7, 1, 1, '2026-03-06 13:15:00', 1200.00),
(7, 3, 1, '2026-03-06 13:20:00', 80.00),
(8, 2, 1, '2026-03-15 14:00:00', 25.50),
(8, 9, 1, '2026-03-15 14:05:00', 60.00),
(9, 5, 1, '2026-03-22 11:30:00', 150.00),
(10, 6, 2, '2026-03-28 16:45:00', 150.00),
(10, 7, 1, '2026-03-28 16:45:00', 45.00),
(11, 4, 1, '2026-04-05 10:25:00', 350.00),
(12, 10, 2, '2026-04-12 12:40:00', 30.00),
(13, 1, 1, '2026-04-18 15:00:00', 1200.00),
(13, 8, 1, '2026-04-18 15:10:00', 250.00),
(13, 3, 1, '2026-04-18 15:10:00', 80.00),
(14, 5, 1, '2026-04-22 09:30:00', 150.00),
(14, 2, 1, '2026-04-25 17:15:00', 25.50),
(15, 6, 1, '2026-04-30 11:20:00', 75.00),
(1, 9, 1, '2026-05-02 14:00:00', 60.00),
(2, 7, 2, '2026-05-05 10:30:00', 90.00),
(3, 10, 1, '2026-05-10 16:00:00', 15.00),
(5, 4, 1, '2026-05-12 09:15:00', 350.00),
(6, 8, 1, '2026-05-15 13:45:00', 250.00),
(16, 11, 1, '2026-05-02 10:00:00', 110.00),
(17, 13, 2, '2026-05-06 14:30:00', 70.00),
(17, 15, 3, '2026-05-06 14:35:00', 37.50),
(18, 12, 1, '2026-05-13 11:15:00', 70.00),
(19, 14, 1, '2026-05-19 16:00:00', 28.00),
(19, 2, 2, '2026-05-19 16:05:00', 51.00),
(20, 1, 1, '2026-05-25 09:45:00', 1200.00),
(21, 5, 1, '2026-06-02 13:00:00', 150.00),
(22, 6, 2, '2026-06-06 15:20:00', 150.00),
(23, 7, 1, '2026-06-13 10:30:00', 45.00),
(24, 11, 1, '2026-06-20 16:50:00', 110.00),
(24, 10, 1, '2026-06-20 16:55:00', 15.00),
(25, 4, 1, '2026-06-26 12:15:00', 350.00),
(26, 8, 1, '2026-07-03 11:00:00', 250.00),
(27, 13, 1, '2026-07-10 14:40:00', 35.00),
(28, 12, 1, '2026-07-16 10:10:00', 70.00),
(28, 15, 2, '2026-07-16 10:15:00', 25.00),
(29, 14, 1, '2026-07-23 15:30:00', 28.00),
(30, 1, 1, '2026-07-30 09:00:00', 1200.00),
(30, 2, 1, '2026-07-30 09:05:00', 25.50),
(4, 11, 1, '2026-05-04 11:30:00', 110.00),
(8, 13, 1, '2026-05-16 14:20:00', 35.00),
(12, 15, 4, '2026-05-20 10:10:00', 50.00),
(16, 3, 1, '2026-05-28 17:00:00', 80.00),
(20, 4, 1, '2026-06-03 09:45:00', 350.00),
(24, 5, 1, '2026-06-22 15:20:00', 150.00),
(28, 8, 1, '2026-07-17 11:30:00', 250.00),
(2, 11, 2, '2026-05-08 16:15:00', 220.00),
(6, 12, 1, '2026-05-18 10:50:00', 70.00),
(10, 13, 2, '2026-05-22 15:35:00', 70.00),
(14, 14, 1, '2026-05-26 12:40:00', 28.00),
(18, 15, 2, '2026-06-02 14:15:00', 25.00),
(22, 1, 1, '2026-06-12 11:10:00', 1200.00),
(26, 2, 2, '2026-07-05 09:30:00', 51.00),
(27, 3, 1, '2026-07-12 16:50:00', 80.00),
(29, 6, 1, '2026-07-25 10:20:00', 75.00),
(1, 12, 1, '2026-06-10 15:45:00', 70.00),
(5, 13, 3, '2026-06-15 11:10:00', 105.00),
(9, 14, 2, '2026-06-22 14:20:00', 56.00),
(13, 15, 5, '2026-07-02 09:30:00', 62.50),
(17, 2, 1, '2026-07-07 13:40:00', 25.50),
(21, 3, 2, '2026-07-14 11:15:00', 160.00),
(25, 6, 1, '2026-07-20 15:50:00', 75.00),
(29, 7, 2, '2026-07-28 10:05:00', 90.00),
(3, 11, 1, '2026-07-02 16:45:00', 110.00),
(7, 12, 1, '2026-07-08 14:10:00', 70.00),
(11, 13, 1, '2026-07-15 09:35:00', 35.00),
(15, 14, 1, '2026-07-23 11:00:00', 28.00),
(19, 15, 3, '2026-07-27 16:15:00', 37.50),
(23, 2, 2, '2026-07-31 15:00:00', 51.00);
