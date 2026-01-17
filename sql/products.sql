 
DROP TABLE IF EXISTS productos;
CREATE TABLE productos (
  id_fabricante VARCHAR(50) NOT NULL,
  id_producto   VARCHAR(20) NOT NULL,
  descripcion   VARCHAR(100) NOT NULL,
  precio        DECIMAL(10,2) NOT NULL,
  existencias   INT NOT NULL
);

INSERT INTO productos (id_fabricante, id_producto, descripcion, precio, existencias) VALUES
  ('Aci','41001','Aguja',58,227),
  ('Aci','41002','Micropore',80,150),
  ('Aci','41003','Gasa',112,80),
  ('Aci','41004','Equipo macrogoteo',110,50),
  ('Bic','41003','Curas',120,20),
  ('Inc','41089','Canaleta',500,30),
  ('Osa','Xk47','Compresa',150,200),
  ('Bic','Xk47','Compresa',200,200);

SELECT
  id_fabricante,
  id_producto,
  descripcion,
  precio,
  ROUND(precio * 1.10, 2) AS precio_con_iva
FROM productos;

SELECT
  id_producto,
  descripcion,
  SUM(existencias) AS total_existencias
FROM productos
GROUP BY id_producto, descripcion
ORDER BY id_producto;

SELECT
  id_fabricante,
  ROUND(AVG(precio), 2) AS promedio_precio
FROM productos
GROUP BY id_fabricante
ORDER BY id_fabricante;

SELECT id_fabricante, id_producto, descripcion, precio, existencias
FROM productos
ORDER BY precio DESC
LIMIT 1;

UPDATE productos
SET existencias = existencias + 500
WHERE id_fabricante = 'Bic' AND descripcion = 'Curas';

SELECT id_fabricante, id_producto, descripcion, existencias
FROM productos
WHERE id_fabricante = 'Bic' AND descripcion = 'Curas';

DELETE FROM productos
WHERE id_fabricante = 'Osa';

SELECT * FROM productos WHERE id_fabricante = 'Osa';
