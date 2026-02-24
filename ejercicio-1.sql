DROP VIEW IF v_paletas EXISTS;

CREATE VIEW v_paletas AS
SELECT
colores.nombre AS color,
colores.hex AS hex,
paletas.nombre AS paleta
FROM paletas
JOIN
paletas ON colores_paletas.color_id = paleta.id;
