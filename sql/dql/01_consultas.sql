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

-- Consulta 3: historial de servicios por vehiculo
SELECT s.id, s.tipo_servicio, s.descripcion, s.fecha_servicio, s.costo_total, e.nombre, e.apellido, e.cargo, v.marca, v.modelo
FROM servicios s
INNER JOIN vehiculos v ON v.id = s.vehiculo_id
INNER JOIN empleados e ON e.id = s.empleado_id
WHERE s.vehiculo_id = 1
ORDER BY s.fecha_servicio DESC;

-- Consulta 4: proveedores de piezas usadas en servicios
SELECT p.id, p.nombre, p.contacto, p.telefono, p.email, pi.nombre, COUNT(DISTINCT s.id)
FROM proveedores p
INNER JOIN piezas pi ON pi.proveedor_id = p.id
INNER JOIN servicio_piezas sp ON sp.pieza_id = pi.id
INNER JOIN servicios s ON s.id = sp.servicio_id
GROUP BY p.id, p.nombre, p.contacto, p.telefono, p.email, pi.nombre
ORDER BY p.nombre;

-- Consulta 5: comisiones del personal de ventas
SELECT e.id, e.nombre, e.apellido, e.cargo, d.nombre, COUNT(ve.id), SUM(ve.precio_venta), SUM(ve.comision)
FROM empleados e
INNER JOIN departamentos d ON d.id = e.departamento_id
INNER JOIN ventas ve ON ve.empleado_id = e.id
WHERE d.nombre = 'Ventas' AND ve.fecha_venta >= '2024-06-01'
GROUP BY e.id, e.nombre, e.apellido, e.cargo, d.nombre
ORDER BY SUM(ve.comision) DESC;

-- Consulta 6: servicios por empleado
SELECT s.id, s.tipo_servicio, s.descripcion, s.fecha_servicio, s.costo_total, v.marca, v.modelo, v.anio, v.estado
FROM servicios s
INNER JOIN vehiculos v ON v.id = s.vehiculo_id
INNER JOIN empleados e ON e.id = s.empleado_id
WHERE s.empleado_id = 5
ORDER BY s.fecha_servicio DESC;

-- Consulta 7: clientes potenciales
SELECT cp.id, cp.nombre, cp.apellido, cp.email, cp.telefono, cp.estado, cp.fecha_contacto, v.marca, v.modelo, v.anio, v.precio, v.estado
FROM clientes_potenciales cp
LEFT JOIN vehiculos v ON v.id = cp.vehiculo_interes_id
ORDER BY cp.fecha_contacto DESC;

-- Consulta 8: empleados del departamento de servicio
SELECT e.id, e.nombre, e.apellido, e.cargo, e.fecha_contratacion, e.salario, h.dia_semana, h.hora_entrada, h.hora_salida
FROM empleados e
INNER JOIN departamentos d ON d.id = e.departamento_id
LEFT JOIN horarios_trabajo h ON h.empleado_id = e.id
WHERE d.nombre = 'Servicio'
ORDER BY e.apellido, h.dia_semana;

-- Consulta 9: vehiculos vendidos en rango de precios
SELECT ve.id, ve.fecha_venta, c.nombre, c.apellido, e.nombre, e.apellido, v.marca, v.modelo, v.anio, ve.precio_venta, ve.comision
FROM ventas ve
INNER JOIN clientes c ON c.id = ve.cliente_id
INNER JOIN vehiculos v ON v.id = ve.vehiculo_id
INNER JOIN empleados e ON e.id = ve.empleado_id
WHERE ve.precio_venta BETWEEN 200000 AND 300000
ORDER BY ve.precio_venta DESC;

-- Consulta 10: clientes con multiples compras
SELECT c.id, c.nombre, c.apellido, c.email, COUNT(ve.id), SUM(ve.precio_venta), MAX(ve.fecha_venta)
FROM clientes c
INNER JOIN ventas ve ON ve.cliente_id = c.id
GROUP BY c.id, c.nombre, c.apellido, c.email
HAVING COUNT(ve.id) > 1
ORDER BY COUNT(ve.id) DESC;
