-- Problema 5: 
-- en 1671 ventas el vendedor es null
-- se decarta problemas en tiendas sin vendedor en ese momento o medio de pago sin vendedor asociado , este dato afecta la trazabilidad de la venta y la comision de los vendedores.

-- Cuantas ventas no tienen asesor
SELECT COUNT(*) FROM ventas WHERE id_asesor IS NULL;

-- Se reparten en todos los medios de pago
SELECT UPPER(TRIM(medio_pago)) AS medio, COUNT(*) AS ventas
FROM ventas
WHERE id_asesor IS NULL
GROUP BY medio
ORDER BY ventas DESC;

-- Y en todas las tiendas
SELECT COUNT(DISTINCT id_pdv) AS tiendas
FROM ventas
WHERE id_asesor IS NULL;