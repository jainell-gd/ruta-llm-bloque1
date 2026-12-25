-- Problema 3: ventas con valor negativo
-- Hay 24 ventas con valor_total negativo que suman -378.100.
-- No son devoluciones: la cantidad es positiva y el valor es precio_lista x cantidad con el signo cambiado.
-- Es un error de signo. Al corregirlo, el total sube 756.200 (el doble).

-- Ver las ventas con su producto y precio
SELECT v.id_venta, p.nombre_producto, p.precio_lista, v.cantidad, v.valor_total
FROM ventas v
JOIN productos p ON v.id_producto = p.id_producto
WHERE v.valor_total < 0
ORDER BY v.id_venta;

-- Medir cuantas son y cuanto suman
SELECT COUNT(*) AS ventas, SUM(valor_total) AS suma
FROM ventas
WHERE valor_total < 0;