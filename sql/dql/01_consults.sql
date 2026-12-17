-- Consulta 1: vehiculos disponibles
SELECT id, marca, modelo, anio, precio, estado, color, kilometraje
FROM vehiculos
WHERE disponible = TRUE
ORDER BY precio ASC;

-- Consulta 2: clientes con compras recientes
SELECT c.id, c.nombre, c.apellido, c.email, v.marca, v.modelo, v.anio, ve.precio_venta, ve.fecha_venta
FROM ventas ve
INNER JOIN clientes c ON c.id = ve.cliente_id
INNER JOIN vehiculos v ON v.id = ve.vehiculo_id
WHERE ve.fecha_venta >= '2024-06-01'
ORDER BY ve.fecha_venta DESC;