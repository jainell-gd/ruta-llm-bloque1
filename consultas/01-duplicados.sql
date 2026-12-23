-- Problema 1: ventas duplicadas
-- Hay 1.251 ventas registradas dos veces. Inflan el total en 28.151.000 pesos (0,28 %).

-- Cuantas filas sobran
SELECT COUNT(*), COUNT(DISTINCT id_venta) FROM ventas;

-- Cuales ventas estan repetidas
SELECT id_venta, COUNT(*) AS veces
FROM ventas
GROUP BY id_venta
HAVING COUNT(*) > 1;

-- Total inflado y total correcto
SELECT SUM(valor_total) FROM ventas;
SELECT SUM(valor_total) FROM (SELECT DISTINCT * FROM ventas);