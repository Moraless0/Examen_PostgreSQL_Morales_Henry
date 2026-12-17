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