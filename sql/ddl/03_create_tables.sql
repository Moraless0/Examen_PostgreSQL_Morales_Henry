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