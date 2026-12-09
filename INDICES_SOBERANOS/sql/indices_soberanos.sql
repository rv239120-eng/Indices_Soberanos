-- ===========================================================
--  TRABAJO DE INVESTIGACIÓN FINANCIERA Y ECONÓMICA
--  ANÁLISIS DE BONOS DE ÍNDICES SOBERANOS DE 2012 a 2026
--  Fecha:2026/02/22                            Ica,Perú
-- ===========================================================

-- Descripción: Los datos fueron obtenidos mediante la página web
-- del Ministerio de Economía y Finanzas(MEF)

-- Totalidad de registros
SELECT COUNT(*) FROM indices_soberanos;

-- Ver los primeros 10 registros
SELECT * FROM indices_soberanos LIMIT 10;

-- Ver el rango de fechas
SELECT MIN(FECHA) AS fecha_inicio, MAX(FECHA) AS fecha_fin
FROM indices_soberanos;

-- Estadisticas generales del indice nominal
SELECT 
    ROUND(AVG(INDICE_NOMINAL), 2) AS promedio,
    ROUND(MAX(INDICE_NOMINAL), 2) AS maximo,
    ROUND(MIN(INDICE_NOMINAL), 2) AS minimo,
    ROUND(MAX(INDICE_NOMINAL) - MIN(INDICE_NOMINAL), 2) AS rango
FROM indices_soberanos;

-- Promedio del indice nominal por año
SELECT 
    SUBSTR(FECHA, 1, 4) AS anio,
    ROUND(AVG(INDICE_NOMINAL), 2) AS promedio_anual,
    ROUND(MAX(INDICE_NOMINAL), 2) AS maximo_anual,
    ROUND(MIN(INDICE_NOMINAL), 2) AS minimo_anual
FROM indices_soberanos
GROUP BY anio
ORDER BY anio;

-- Rentabilidad anual promedio por año
SELECT 
    SUBSTR(FECHA, 1, 4) AS anio,
    ROUND(AVG(RENT_ANUAL_IN), 4) AS rent_promedio
FROM indices_soberanos
GROUP BY anio
ORDER BY rent_promedio ASC;

-- Año con mayor rentabilidad
SELECT 
    SUBSTR(FECHA, 1, 4) AS anio,
    ROUND(AVG(RENT_ANUAL_IN), 4) AS rent_promedio
FROM indices_soberanos
GROUP BY anio
ORDER BY rent_promedio DESC
LIMIT 1;

-- Registros por año
SELECT 
    SUBSTR(FECHA, 1, 4) AS anio,
    COUNT(*) AS total_registros
FROM indices_soberanos
GROUP BY anio
ORDER BY anio;

-- Promedio del indice Nominal vs Real
SELECT 
    ROUND(AVG(INDICE_NOMINAL), 2) AS promedio_nominal,
    ROUND(AVG(INDICE_REAL), 2) AS promedio_real
FROM indices_soberanos;

-- Año en que la diferencia entre nominal vs real fue mayor
SELECT 
    SUBSTR(FECHA, 1, 4) AS anio,
	INDICE_NOMINAL AS nominal, INDICE_REAL AS real,
    ROUND(AVG(INDICE_NOMINAL) - AVG(INDICE_REAL), 2) AS diferencia
FROM indices_soberanos
GROUP BY anio
ORDER BY diferencia DESC
LIMIT 1;

-- Totalidad de registros con rentabilidad anual negativa
SELECT COUNT(*) AS registros_negativos
FROM indices_soberanos
WHERE RENT_ANUAL_IN < 0;

-- Mes con mayor promedio en indice nominal
SELECT 
    SUBSTR(FECHA, 6, 2) AS mes,
    ROUND(AVG(INDICE_NOMINAL), 2) AS promedio_mensual
FROM indices_soberanos
GROUP BY mes
ORDER BY promedio_mensual DESC
LIMIT 1;
















