DROP VIEW IF v_tienda EXISTS;

CREATE VIEW v_tienda AS
SELECT
producto.nombre AS nombre,
categorias.nombre AS categoria
users.nombre AS usuarios,
pedidos.cantidad AS cantidad
FROM producto
JOIN
producto ON pedidos.users_id = pedidos.id
JOIN
categoria ON producto.categoria_id = categoria.id
JOIN
usuarios ON pedidos.producto_id = usuarios.id
JOIN
pedidos ON productos.id = pedidos.cantidad;