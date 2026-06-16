# Sistema de Administración de Zapatería

Aplicación web desarrollada con PHP, MySQL, HTML, CSS y JavaScript para administrar inventario, ventas, compras, clientes, proveedores, empleados, reportes y devoluciones de una zapatería.

## Requisitos

- XAMPP, Laragon, WAMP o PHP 8 con extensión PDO MySQL.
- MySQL 8.0 o compatible.
- Navegador web actualizado.

## Instalación con XAMPP

1. Copia la carpeta `zapateria_app` dentro de `C:\xampp\htdocs\`.
2. Inicia Apache y MySQL desde el panel de XAMPP.
3. Abre phpMyAdmin e importa `database/zapateria_con_datos_mayo_junio.sql`.
4. Revisa las credenciales de conexión en `config/config.php`.
5. Abre `http://localhost/zapateria_app/public/login.php`.

Si necesitas instalar la base por partes, puedes importar `database/zapateria_final.sql` y después aplicar los archivos complementarios de `database`.

## Usuarios de prueba

Todos los usuarios de prueba usan la contraseña `123456`.

- `admin` - Kevin Manuel Gomez Nava (Administrador)
- `vendedor` - Jonathan Isaac Salazar Rivera (Vendedor)
- `vendedor_kevin` - Kevin Manuel Gomez Nava (Vendedor)
- `almacenista` - Kevin Manuel Gomez Nava (Almacenista)
- `gerente` - Jonathan Isaac Salazar Rivera (Gerente)

## Pantallas incluidas

- Login por rol.
- Dashboard por rol.
- Ventas: nueva venta, historial, detalle, ticket y devoluciones.
- Compras: registro, historial y detalle.
- Clientes: alta, consulta, edición y baja lógica.
- Proveedores: alta, consulta, edición y baja lógica.
- Productos: catálogo y gestión para administrador y almacenista.
- Inventario: consulta, filtros, ajuste de stock y auditoría.
- Empleados: alta, edición, roles y baja lógica.
- Catálogos: marcas, categorías y tallas.
- Reportes de ventas, compras, inventario y devoluciones.
- Auditoría de inventario, productos y empleados.

## Base de datos

La base de datos principal se llama `zapateria_proyecto`. Incluye tablas relacionales, vistas, triggers, procedimientos almacenados, restricciones y datos de prueba para el periodo del 1 de mayo de 2026 al 20 de junio de 2026.

Los triggers actualizan inventario y totales al registrar ventas, compras y devoluciones. Las restricciones `CHECK` validan cantidades, precios, stock y campos obligatorios.

## Archivos importantes

- `config/config.php`: configuración de conexión.
- `public/index.php`: entrada principal del sistema.
- `public/login.php`: inicio de sesión.
- `app/`: lógica de autenticación, consultas, validaciones y helpers.
- `public/assets/`: estilos, scripts e imágenes del sistema.
- `database/`: scripts de instalación y datos de la base.

## Notas

- Las imágenes de productos se encuentran en `public/assets/productos/modelos/`.
- Si cambias el nombre de la base de datos, actualiza `config/config.php`.
- Si una base local antigua muestra signos raros en textos acentuados, importa `database/corregir_codificacion_local.sql`.
