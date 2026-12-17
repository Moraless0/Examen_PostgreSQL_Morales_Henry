-- Consulta 1: vehiculos disponibles
SELECT id, marca, modelo, anio, precio, estado, color, kilometraje
FROM vehiculos
WHERE disponible = TRUE
ORDER BY precio ASC;
