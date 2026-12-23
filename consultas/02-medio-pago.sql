-- Problema 2: medio de pago sin normalizar
-- Hay 5 medios reales escritos de 20 formas: mayusculas, minusculas y espacio al final.
-- Causa: el campo es texto libre, no una referencia a una tabla de tipos de pago.

-- Las 20 formas
SELECT medio_pago, COUNT(*) AS ventas
FROM ventas
GROUP BY medio_pago
ORDER BY medio_pago;

-- Los 5 medios reales
SELECT UPPER(TRIM(medio_pago)) AS medio, COUNT(*) AS ventas
FROM ventas
GROUP BY medio
ORDER BY ventas DESC;