USE zapateria_proyecto;

INSERT INTO roles (id_rol, nombre_rol, descripcion)
SELECT 4, 'Gerente', 'Acceso a reportes y supervisión'
WHERE NOT EXISTS (
    SELECT 1 FROM roles WHERE nombre_rol = 'Gerente'
);

INSERT INTO empleados (nombre, apellido, puesto, usuario, contrasena_hash, estado, id_rol)
SELECT 'Jonathan Isaac', 'Salazar Rivera', 'Gerente', 'gerente', '$2y$10$mGXHbmO4U03IqHvVoFyhK.pIEMnmbvr3iBdc9bGIi1gnIHKBT51oe', 'activo', 4
WHERE NOT EXISTS (
    SELECT 1 FROM empleados WHERE usuario = 'gerente'
);
