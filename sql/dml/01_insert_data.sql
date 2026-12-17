BEGIN;

-- Limpiar datos previos y reiniciar contadores
TRUNCATE TABLE
    servicio_piezas, servicios, ventas, clientes_potenciales,
    piezas, proveedores, clientes, horarios_trabajo,
    empleados, vehiculos, departamentos
RESTART IDENTITY CASCADE;

-- DEPARTAMENTOS
INSERT INTO departamentos (nombre, ubicacion) VALUES
    ('Ventas',   'Zona 10, Ciudad de Guatemala'),
    ('Servicio', 'Zona 9, Ciudad de Guatemala');

-- EMPLEADOS
INSERT INTO empleados (nombre, apellido, email, telefono, cargo, fecha_contratacion, salario, departamento_id) VALUES
    ('Carlos',   'Ramírez',  'carlos.ramirez@autogt.com',       '2423-4567', 'Vendedor Senior',        '2021-03-15', 15000.00, 1),
    ('María',    'López',    'maria.lopez@autogt.com',          '2255-1234', 'Vendedora',              '2022-07-01', 12500.00, 1),
    ('Jorge',    'Pérez',    'jorge.perez@autogt.com',          '2365-7890', 'Vendedor',               '2023-01-10', 12000.00, 1),
    ('Ana',      'García',   'ana.garcia@autogt.com',           '2234-5678', 'Jefa de Servicio',       '2020-05-20', 18000.00, 2),
    ('Luis',     'Martínez', 'luis.martinez@autogt.com',        '2456-8901', 'Mecánico',               '2021-09-01', 13500.00, 2),
    ('Sofía',    'Hernández','sofia.hernandez@autogt.com',     '2278-9012', 'Mecánica',              '2022-11-15', 13000.00, 2),
    ('Pedro',    'Sánchez', 'pedro.sanchez@autogt.com',        '2390-1234', 'Recepcionista',          '2023-04-01', 11000.00, 2);

-- HORARIOS DE TRABAJO
INSERT INTO horarios_trabajo (empleado_id, dia_semana, hora_entrada, hora_salida) VALUES
    (4, 'Lunes',    '08:00', '17:00'),
    (4, 'Martes',   '08:00', '17:00'),
    (4, 'Miércoles', '08:00', '17:00'),
    (4, 'Jueves',   '08:00', '17:00'),
    (4, 'Viernes',  '08:00', '16:00'),
    (5, 'Lunes',    '07:00', '16:00'),
    (5, 'Martes',   '07:00', '16:00'),
    (5, 'Miércoles', '07:00', '16:00'),
    (5, 'Jueves',   '07:00', '16:00'),
    (5, 'Viernes',  '07:00', '15:00'),
    (5, 'Sábado',   '08:00', '13:00'),
    (6, 'Lunes',    '09:00', '18:00'),
    (6, 'Martes',   '09:00', '18:00'),
    (6, 'Miércoles', '09:00', '18:00'),
    (6, 'Jueves',   '09:00', '18:00'),
    (6, 'Viernes',  '09:00', '17:00'),
    (7, 'Lunes',    '08:00', '17:00'),
    (7, 'Martes',   '08:00', '17:00'),
    (7, 'Miércoles', '08:00', '17:00'),
    (7, 'Jueves',   '08:00', '17:00'),
    (7, 'Viernes',  '08:00', '17:00'),
    (7, 'Sábado',   '09:00', '14:00');

-- CLIENTES
INSERT INTO clientes (nombre, apellido, email, telefono, fecha_registro) VALUES
    ('Roberto', 'Díaz',    'roberto.diaz@gmail.com',    '4521-1234', '2024-01-15'),
    ('Elena',   'Torres',  'elena.torres@gmail.com',   '4712-3456', '2024-03-20'),
    ('Miguel',  'Ramos',   'miguel.ramos@gmail.com',   '4321-5678', '2024-06-10'),
    ('Carmen',  'Flores',  'carmen.flores@gmail.com',  '4587-8901', '2024-08-15'),
    ('Andrés',  'Vega',    'andres.vega@gmail.com',    '4432-1098', '2024-10-01'),
    ('Lucía',   'Mendoza', 'lucia.mendoza@gmail.com',  '4654-3210', '2024-11-01'),
    ('Fernando','Castro',  'fernando.castro@gmail.com', '4321-8765', '2024-12-01'),
    ('Patricia','Ruiz',    'patricia.ruiz@gmail.com',  '4567-6543', '2024-12-15');

-- VEHÍCULOS
INSERT INTO vehiculos (marca, modelo, anio, precio, estado, disponible, vin, color, kilometraje) VALUES
    ('Toyota',   'Supra',       2024, 245000.00, 'nuevo', TRUE,  '4T1BF1FK5CU123001', 'Blanco',      0),
    ('Honda',    'Civic Type R', 2023, 269000.00, 'nuevo', TRUE,  '2HGFC2F59MH456789', 'Negro',       0),
    ('Ford',     'Mustang',     2022, 389999.00, 'usado', TRUE,  '1FTFW1E50NKA12345', 'Azul',     45000),
    ('Chevrolet','Camaro',      2021, 415000.00, 'usado', TRUE,  '3GTPUJEK0MG765432', 'Amarillo',  62000),
    ('Nissan',   '370Z',        2024, 218000.00, 'nuevo', TRUE,  '3N1AB7AP8RY234567', 'Rojo',        0),
    ('Mazda',    'MX-5 Miata',  2023, 295000.00, 'usado', TRUE,  'JM3KFBCM2P0432109', 'Plateado',  32000),
    ('Kia',      'Stinger',      2024, 279999.00, 'nuevo', TRUE,  'KNMAT2MTXNP876543', 'Negro',       0),
    ('Volkswagen','Golf GTI',   2022, 235000.00, 'usado', TRUE,  '3VWB11AJ6NM112233', 'Blanco',   51000),
    ('Hyundai',  'Veloster N',  2023, 289000.00, 'nuevo', TRUE,  'KM8J3CAEXNU998877', 'Azul',        0),
    ('Subaru',   'WRX STI',     2021, 318000.00, 'usado', TRUE,  '4S4BTANC4M3444555', 'Verde',    48000),
    ('Toyota',   'GR86',        2020, 241000.00, 'usado', TRUE,  '4T1G11AK0LU667788', 'Plata',    75000),
    ('Honda',    'NSX',         2024, 309000.00, 'nuevo', TRUE,  '1HGCV1F30NA223344', 'Rojo',        0);

-- CLIENTES POTENCIALES
INSERT INTO clientes_potenciales (nombre, apellido, email, telefono, vehiculo_interes_id, fecha_contacto, estado) VALUES
    ('Ricardo', 'Ortega',  'ricardo.ortega@gmail.com',  '4321-2345', 1,  '2024-12-01', 'contactado'),
    ('Valeria', 'Soto',    'valeria.soto@gmail.com',    '4543-3456', 2,  '2024-11-25', 'interesado'),
    ('Javier',  'Quintana','javier.quintana@gmail.com', '4654-4567', 3,  '2024-11-20', 'negociando'),
    ('Daniela', 'Paredes','daniela.paredes@gmail.com', '4765-5678', 5,  '2024-12-05', 'interesado'),
    ('Héctor',  'Salinas', 'hector.salinas@gmail.com',  '4876-6789', 9,  '2024-12-10', 'contactado'),
    ('Mariana', 'Cruz',    'mariana.cruz@gmail.com',    '4987-7890', 12, '2024-12-12', 'interesado'),
    ('Óscar',   'Bravo',   'oscar.bravo@gmail.com',     '4098-8901', 4,  '2024-10-30', 'descartado');

-- PROVEEDORES
INSERT INTO proveedores (nombre, contacto, telefono, email) VALUES
    ('AutoRepuestos Guatemala', 'Juan Herrera',    '2221-0001', 'ventas@autorepuestosgt.com'),
    ('PiezasGenuinas Centroamericana', 'Laura Medina',    '2222-0002', 'contacto@piezasgenuinasca.com'),
    ('Distribuidora MotorParts GT','Pedro Álvarez',    '2223-0003', 'pedidos@motorpartsgt.com'),
    ('Repuestos Express',       'Rosa Jiménez',    '2224-0004', 'info@repuestosexpress.com');

-- PIEZAS
INSERT INTO piezas (nombre, descripcion, precio_unitario, proveedor_id) VALUES
    ('Filtro de aceite',        'Filtro de aceite para motor 4 cilindros',      120.00, 1),
    ('Pastillas de freno',      'Juego de pastillas delanteras',               650.00, 1),
    ('Bujía de encendido',      'Bujía iridio (paquete de 4)',                 250.00, 2),
    ('Correa de distribución',  'Correa de distribución con tensor',         1150.00, 2),
    ('Amortiguador delantero',  'Amortiguador gas delantero (unidad)',        1650.00, 3),
    ('Batería 12V 70Ah',        'Batería libre de mantenimiento',             1050.00, 3),
    ('Filtro de aire',          'Filtro de aire del habitáculo',               225.00, 4),
    ('Líquido refrigerante',    'Anticongelante / refrigerante 5L',            195.00, 4);

-- VENTAS
INSERT INTO ventas (cliente_id, vehiculo_id, empleado_id, fecha_venta, precio_venta, comision) VALUES
    (1, 3, 1, '2024-02-01', 370000.00, 18500.00),
    (2, 7, 1, '2024-03-15', 270000.00, 13500.00),
    (3, 4, 2, '2024-06-20', 400000.00, 20000.00),
    (4, 8, 2, '2024-09-10', 220000.00, 11000.00),
    (5, 1, 1, '2024-11-10', 230000.00, 11500.00),
    (5, 5, 3, '2024-11-25', 200000.00, 10000.00),
    (6, 6, 3, '2024-12-05', 280000.00, 14000.00),
    (7, 10, 2, '2024-12-15', 300000.00, 15000.00),
    (8, 12, 1, '2024-12-20', 300000.00, 15000.00),
    (6, 11, 1, '2024-12-22', 230000.00, 11500.00);

-- SERVICIOS
INSERT INTO servicios (vehiculo_id, empleado_id, tipo_servicio, descripcion, fecha_servicio, costo_total) VALUES
    (1, 5, 'mantenimiento', 'Cambio de aceite y filtros cada 10,000 km',            '2024-09-15', 1400.00),
    (1, 6, 'reparacion',     'Reparación de sistema de escape',                     '2024-11-15', 7500.00),
    (3, 5, 'mantenimiento',  'Servicio mayor: aceite, filtros, bujías y revisión',   '2024-10-01', 3300.00),
    (3, 6, 'diagnostico',    'Diagnóstico electrónico por testigo de motor',        '2024-12-05', 950.00),
    (5, 5, 'mantenimiento',  'Cambio de aceite, filtro de aire y revisión de frenos','2024-11-20', 2050.00),
    (6, 7, 'lavado',         'Lavado detallado interior y exterior',                '2024-12-10', 500.00),
    (6, 5, 'reparacion',     'Cambio de amortiguadores delanteros',                 '2024-12-15', 3800.00),
    (10,6, 'mantenimiento',  'Cambio de correa de distribución y refrigerante',      '2024-11-10', 3050.00),
    (11,7, 'diagnostico',    'Revisión de suspensión y alineación',                 '2024-11-25', 1200.00),
    (12,4, 'mantenimiento',  'Servicio de entrega: verificación general',            '2024-12-20', 1600.00),
    (4, 6, 'reparacion',     'Reparación de alternador',                            '2024-12-12', 6150.00);

-- PIEZAS UTILIZADAS EN CADA SERVICIO
INSERT INTO servicio_piezas (servicio_id, pieza_id, cantidad, precio_unitario) VALUES
    (1, 1, 1, 120.00),
    (1, 7, 1, 225.00),
    (3, 1, 1, 120.00),
    (3, 3, 1, 250.00),
    (3, 7, 1, 225.00),
    (3, 8, 1, 195.00),
    (5, 1, 1, 120.00),
    (5, 2, 1, 650.00),
    (5, 7, 1, 225.00),
    (7, 5, 2, 1650.00),
    (8, 4, 1, 1150.00),
    (8, 8, 2, 195.00),
    (10, 6, 1, 1050.00);

-- Marcar como no disponibles los vehículos vendidos
UPDATE vehiculos SET disponible = FALSE
WHERE id IN (SELECT vehiculo_id FROM ventas);

COMMIT;
