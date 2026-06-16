USE zapateria_proyecto;
SET NAMES utf8mb4;
UPDATE productos
SET imagen = CASE id_producto
  WHEN 1 THEN 'assets/productos/modelos/air-max-90.png'
  WHEN 2 THEN 'assets/productos/modelos/stan-smith.png'
  WHEN 3 THEN 'assets/productos/modelos/classic-leather.png'
  WHEN 4 THEN 'assets/productos/modelos/old-skool.png'
  WHEN 5 THEN 'assets/productos/modelos/bota-casual-flexi.png'
  WHEN 6 THEN 'assets/productos/modelos/sandalia-andrea.png'
  WHEN 7 THEN 'assets/productos/modelos/zapato-oxford.png'
  WHEN 8 THEN 'assets/productos/modelos/mocasin-flexi.png'
  WHEN 9 THEN 'assets/productos/modelos/huarache-artesanal.png'
  WHEN 10 THEN 'assets/productos/modelos/ultraboost-22.png'
  ELSE imagen
END
WHERE id_producto BETWEEN 1 AND 10;
