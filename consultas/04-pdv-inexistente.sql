-- Problema 4: 
-- Por un punto inexistente los reportes de ventas estaban desconciliados, serequiere enterder la estrura de la infomracion para asociar los campos de cada reporte. En este ejercicio se propone el orden para detectar la inconsistencia.
-- cuarenta ventas en la tienda codigo 99, la tienda correcta es la que asocia al vendedor con una tienda.

-- La tienda 99 no existe
SELECT * FROM puntos_venta WHERE id_pdv = 99;

-- Cuantas ventas la usan
SELECT COUNT(*) FROM ventas WHERE id_pdv = 99;

-- Tienda que dice la venta frente a la tienda del asesor
SELECT v.id_venta, v.id_asesor,
       v.id_pdv AS pdv_en_venta,
       a.id_pdv AS pdv_del_asesor
FROM ventas v
JOIN asesores a ON v.id_asesor = a.id_asesor
WHERE v.id_pdv = 99
ORDER BY v.id_asesor;