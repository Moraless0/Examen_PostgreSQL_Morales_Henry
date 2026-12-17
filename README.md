# Exotic Cars DB

Sistema para la gestión de un concesionario de vehículos deportivos: inventario, clientes, ventas, servicios de mantenimiento, proveedores de piezas, empleados, departamentos, horarios de trabajo y clientes potenciales.

## Base de datos

Para este sistema se generaron 11 tablas que representan cada objeto: departamentos, empleados, horarios_trabajo, clientes, clientes_potenciales, vehiculos, proveedores, piezas, servicios, servicio_piezas y ventas.

![diagrama_ER](./docs/diagrama_ER.png)

El sistema hace registro de los datos usando como gestor de base de datos `PostgreSQL` donde se pueden almacenar y manejar distintos datos que ayudan a tener un mejor flujo de los datos a persistir.

**Explicación de las tablas**

| Tabla | Atributos principales | ¿Por qué? |
|---|---|---|
| **departamentos** | id, nombre, ubicacion | Para agrupar empleados por área (Ventas/Servicio). |
| **empleados** | id, nombre, apellido, email, telefono, cargo, fecha_contratacion, salario, departamento_id | Información del personal, con FK al departamento. |
| **horarios_trabajo** | id, empleado_id, dia_semana, hora_entrada, hora_salida | Un horario por día de la semana para cada empleado. |
| **clientes** | id, nombre, apellido, email, telefono, fecha_registro | Personas que ya han realizado compras. |
| **clientes_potenciales** | id, nombre, apellido, email, telefono, vehiculo_interes_id, fecha_contacto, estado | Seguimiento de interesados, sin compra aún. |
| **vehiculos** | id, marca, modelo, anio, precio, estado, disponible, vin, color, kilometraje | Inventario completo del concesionario. |
| **proveedores** | id, nombre, contacto, telefono, email | Proveedores de piezas de repuesto. |
| **piezas** | id, nombre, descripcion, precio_unitario, proveedor_id | Catálogo de repuestos con FK al proveedor. |
| **servicios** | id, vehiculo_id, empleado_id, tipo_servicio, descripcion, fecha_servicio, costo_total | Historial de mantenimiento y reparación. |
| **servicio_piezas** | id, servicio_id, pieza_id, cantidad, precio_unitario | Tabla N:M para piezas usadas en cada servicio. |
| **ventas** | id, cliente_id, vehiculo_id, empleado_id, fecha_venta, precio_venta, comision | Registro de ventas con comisiones del vendedor. |

**Uso de ENUMs**

Para este sistema se decidió usar enums para estandarizar los siguientes valores:

- `departamento`: Ventas, Servicio
- `estado_vehiculo`: nuevo, usado
- `tipo_servicio`: mantenimiento, reparacion, diagnostico, lavado, otro
- `estado_seguimiento`: interesado, contactado, negociando, convertido, descartado
- `dia_semana`: Lunes a Domingo

**Constraints**

Se aplicaron CHECK constraints para validar:
- Año del vehículo entre 1950 y el año actual
- Valores monetarios no negativos (salario, precio, comisiones, etc.)
- Cantidad de piezas mayor a cero

Las llaves foráneas están definidas en línea en las tablas.

## Autor
Henry Morales