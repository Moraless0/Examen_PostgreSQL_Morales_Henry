CREATE TABLE departamentos(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre departamento NOT NULL UNIQUE,
    ubicacion VARCHAR(150)
);

