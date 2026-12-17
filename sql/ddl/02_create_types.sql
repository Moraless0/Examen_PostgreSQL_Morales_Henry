CREATE TYPE departamento AS ENUM (
    'Ventas',
    'Servicio'
);

CREATE TYPE estado_vehiculo AS ENUM (
    'nuevo',
    'ssado'
);

CREATE TYPE tipo_servicio AS ENUM (
    'mantenimiento',
    'reparacion',
    'diagnostico',
    'lavado',
    'otro'
);

CREATE TYPE estado_seguimiento AS ENUM (
    'interesado',
    'contactado',
    'negociando',
    'convertido',
    'descartado'
);

CREATE TYPE dia_semana AS ENUM (
    'Lunes',
    'Martes',
    'Miércoles',
    'Jueves',
    'Viernes',
    'Sábado',
    'Domingo'
);