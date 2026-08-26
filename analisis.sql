-- Consultas de limpieza y análisis para PostgreSQL
-- ============================================================================
-- 1. LIMPIEZA DE DATOS (Gestión de Nulos con COALESCE)
-- ============================================================================

-- Reemplazo de teléfonos nulos en clientes
SELECT 
    id,
    nombre,
    email,
    COALESCE(telefono, 'Sin teléfono') AS telefono_limpio,
    fecha_registro
FROM clientes;

-- Reemplazo de descripciones nulas en productos
SELECT 
    id,
    nombre,
    COALESCE(descripcion, 'Sin descripción') AS descripcion_limpia,
    precio,
    stock
FROM productos;


-- ============================================================================
-- 2. CONSULTAS DE ANÁLISIS DE NEGOCIO
-- ============================================================================

-- Consulta A: Top 5 clientes por gasto total
-- Muestra el ID del cliente, su nombre, la suma total gastada y la cantidad de pedidos realizados.
SELECT 
    c.id AS cliente_id,
    c.nombre AS cliente,
    SUM(p.total) AS gasto_total,
    COUNT(p.id) AS cantidad_pedidos
FROM clientes c
JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.id, c.nombre
ORDER BY gasto_total DESC
LIMIT 5;


-- Consulta B: Ventas totales por mes
-- Agrupa las ventas por año y mes usando truncamiento de fecha para evaluar la estacionalidad.
SELECT 
    DATE_TRUNC('month', fecha_pedido) AS mes,
    SUM(total) AS ventas_totales,
    COUNT(id) AS cantidad_pedidos
FROM pedidos
GROUP BY mes
ORDER BY mes ASC;


-- Consulta C: Ranking de pedidos individuales por cliente (Window Function)
-- Clasifica jerárquicamente cada compra efectuada por un cliente en función de su valor.
SELECT 
    p.id AS pedido_id,
    c.nombre AS cliente,
    pr.nombre AS producto,
    p.total AS monto_pedido,
    p.fecha_pedido,
    RANK() OVER (PARTITION BY p.cliente_id ORDER BY p.total DESC) AS rank_pedido_cliente
FROM pedidos p
JOIN clientes c ON p.cliente_id = c.id
JOIN productos pr ON p.producto_id = pr.id
ORDER BY c.nombre, rank_pedido_cliente;
