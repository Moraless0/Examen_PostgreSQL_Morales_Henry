CREATE TABLE departamentos(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre departamento NOT NULL UNIQUE,
    ubicacion VARCHAR(150)
);

CREATE TABLE empleados(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    telefono VARCHAR(30),
    cargo VARCHAR(100) NOT NULL,
    fecha_contratacion DATE NOT NULL DEFAULT CURRENT_DATE,
    salario NUMERIC(12,2) CHECK(salario >= 0),
    departamento_id BIGINT NOT NULL REFERENCES departamentos(id)
);

CREATE TABLE horarios_trabajo(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    empleado_id BIGINT NOT NULL REFERENCES empleados(id) ON DELETE CASCADE,
    dia_semana dia_semana NOT NULL,
    hora_entrada TIME NOT NULL,
    hora_salida TIME NOT NULL,
    UNIQUE(empleado_id, dia_semana)
);

CREATE TABLE clientes(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(150),
    telefono VARCHAR(30),
    fecha_registro DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE vehiculos(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(80) NOT NULL,
    anio SMALLINT CHECK(anio BETWEEN 1950 AND EXTRACT(YEAR FROM CURRENT_DATE)),
    precio NUMERIC(14,2) NOT NULL CHECK(precio >= 0),
    estado estado_vehiculo NOT NULL,
    disponible BOOLEAN NOT NULL DEFAULT TRUE,
    vin VARCHAR(17) UNIQUE,
    color VARCHAR(30),
    kilometraje INT CHECK(kilometraje >= 0)
);

CREATE TABLE clientes_potenciales(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(150),
    telefono VARCHAR(30),
    vehiculo_interes_id BIGINT REFERENCES vehiculos(id),
    fecha_contacto DATE NOT NULL DEFAULT CURRENT_DATE,
    estado estado_seguimiento NOT NULL DEFAULT 'interesado'
);

CREATE TABLE proveedores(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL UNIQUE,
    contacto VARCHAR(150),
    telefono VARCHAR(30),
    email VARCHAR(150)
);

CREATE TABLE piezas(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio_unitario NUMERIC(12,2) CHECK(precio_unitario >= 0),
    proveedor_id BIGINT NOT NULL REFERENCES proveedores(id)
);

CREATE TABLE servicios(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    vehiculo_id BIGINT NOT NULL REFERENCES vehiculos(id),
    empleado_id BIGINT NOT NULL REFERENCES empleados(id),
    tipo_servicio tipo_servicio NOT NULL,
    descripcion TEXT,
    fecha_servicio DATE NOT NULL DEFAULT CURRENT_DATE,
    costo_total NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK(costo_total >= 0)
);

CREATE TABLE servicio_piezas(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    servicio_id BIGINT NOT NULL REFERENCES servicios(id) ON DELETE CASCADE,
    pieza_id BIGINT NOT NULL REFERENCES piezas(id),
    cantidad INT CHECK(cantidad > 0),
    precio_unitario NUMERIC(12,2) CHECK(precio_unitario >= 0),
    UNIQUE(servicio_id, pieza_id)
);

CREATE TABLE ventas(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cliente_id BIGINT NOT NULL REFERENCES clientes(id),
    vehiculo_id BIGINT NOT NULL REFERENCES vehiculos(id),
    empleado_id BIGINT NOT NULL REFERENCES empleados(id),
    fecha_venta DATE NOT NULL DEFAULT CURRENT_DATE,
    precio_venta NUMERIC(14,2) NOT NULL CHECK(precio_venta >= 0),
    comision NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK(comision >= 0)
);
