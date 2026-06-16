# Auditoría de cobertura y validaciones

## Cobertura de tablas

Todas las tablas base se usan desde PHP:

- `roles`, `empleados`: autenticación, perfil y gestión de empleados.
- `clientes`: clientes, ventas y reportes.
- `proveedores`: proveedores, productos, compras y reportes.
- `marcas`, `categorias`, `tallas`: catálogos, productos, inventario y reportes.
- `productos`, `inventario`: catálogo, inventario, ventas, compras y reportes.
- `ventas`, `detalle_venta`, `devoluciones`: ventas, tickets, devoluciones, dashboard y reportes.
- `compras`, `detalle_compra`: compras, dashboard y reportes.
- `auditoria_empleados`, `auditoria_productos`, `auditoria_inventario`: pantallas de auditoría.

Todas las vistas se usan desde PHP:

- `v_stock_actual`: reporte de stock actual.
- `v_stock_bajo`: dashboard y alertas.
- `v_ventas_detalle`: reporte general de ventas.
- `v_ventas_por_producto`: productos más vendidos del dashboard.

## Validaciones aplicadas

- CSRF en todas las operaciones POST.
- Permisos por rol antes de cargar cada módulo.
- Campos obligatorios, longitudes máximas, correo y teléfono.
- IDs existentes antes de guardar relaciones.
- Cantidades, precios, costos, stock y mínimos dentro de rangos válidos.
- Stock disponible antes de vender.
- Precio de venta tomado desde la base de datos, no desde el navegador.
- Productos/tallas duplicados rechazados en una misma venta o compra.
- Devoluciones limitadas a la cantidad vendida y aún no devuelta.
- Restricciones `CHECK`, llaves foráneas, índices únicos y triggers en MySQL.
