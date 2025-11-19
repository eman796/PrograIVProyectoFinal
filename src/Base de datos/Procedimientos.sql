use redtechnologies;
-- Registrar un nuevo usuario
CREATE PROCEDURE sp_registrarUsuario(
    IN p_nombreCompleto TEXT,
    IN p_email VARCHAR(100),
    IN p_telefono INT,
    IN p_contrasenna VARCHAR(500)
)
BEGIN
    INSERT INTO users (nombreCompleto, email, telefono, contrasenna)
    VALUES (p_nombreCompleto, p_email, p_telefono, p_contrasenna);
END;
-- Actualizar perfil del usuario
CREATE PROCEDURE sp_actualizarPerfil(
    IN p_idUser INT,
    IN p_email VARCHAR(100),
    IN p_telefono INT
)
BEGIN
    UPDATE users
    SET email = p_email, telefono = p_telefono
    WHERE idUser = p_idUser;
END;

-- Agregar producto al carrito
CREATE PROCEDURE sp_agregarProductoCarrito(
    IN p_idCarrito INT,
    IN p_idProducto INT,
    IN p_cantidad DOUBLE
)
BEGIN
    INSERT INTO carritodetalles (idCarrito, idProducto, cantidad)
    VALUES (p_idCarrito, p_idProducto, p_cantidad);
END;

-- Actualizar cantidad en el carrito
CREATE PROCEDURE sp_actualizarCantidadCarrito(
    IN p_idDetalle INT,
    IN p_cantidad DOUBLE
)
BEGIN
    UPDATE carritodetalles
    SET cantidad = p_cantidad
    WHERE idDetalle = p_idDetalle;
END;

-- Realizar venta desde el carrito
CREATE PROCEDURE sp_realizarVenta(
    IN p_idUser INT,
    IN p_total DOUBLE,
    IN p_metodo VARCHAR(25)
)
BEGIN
    DECLARE v_idVenta INT;

    INSERT INTO ventas (idUser, total, Metodo)
    VALUES (p_idUser, p_total, p_metodo);

    SET v_idVenta = LAST_INSERT_ID();

    INSERT INTO detalleventas (idVentas, idProducto, cantidad, precio)
    SELECT v_idVenta, cd.idProducto, cd.cantidad, p.precio
    FROM carritodetalles cd
             INNER JOIN carritos c ON cd.idCarrito = c.idCarrito
             INNER JOIN productos p ON cd.idProducto = p.idProducto
    WHERE c.idUsuario = p_idUser;

    DELETE FROM carritodetalles
    WHERE idCarrito IN (SELECT idCarrito FROM carritos WHERE idUsuario = p_idUser);
END;

-- Solicitar cotización
CREATE PROCEDURE sp_solicitarCotizacion(
    IN p_idUser INT,
    IN p_total DOUBLE
)
BEGIN
    INSERT INTO cotizaciones (idUser, total, estado)
    VALUES (p_idUser, p_total, 'pendiente');
END;

-- Solicitar reparación
CREATE PROCEDURE sp_solicitarReparacion(
    IN p_idVenta INT,
    IN p_idUsuario INT,
    IN p_problema TEXT
)
BEGIN
    INSERT INTO reparaciones (idVenta, idUsuario, Problema, estado)
    VALUES (p_idVenta, p_idUsuario, p_problema, 'pendiente');
END;
-- Registrar producto
CREATE PROCEDURE sp_registrarProducto(
    IN p_nombre VARCHAR(50),
    IN p_descripcion TEXT,
    IN p_precio DOUBLE,
    IN p_stock INT,
    IN p_categoriaId INT
)
BEGIN
    INSERT INTO productos (Nombre, descripcion, precio, stock, categoriaid)
    VALUES (p_nombre, p_descripcion, p_precio, p_stock, p_categoriaId);
END;

-- Actualizar producto
CREATE PROCEDURE sp_actualizarProducto(
    IN p_idProducto INT,
    IN p_precio DOUBLE,
    IN p_stock INT
)
BEGIN
    UPDATE productos
    SET precio = p_precio, stock = p_stock
    WHERE idProducto = p_idProducto;
END;

-- Registrar categoría
CREATE PROCEDURE sp_registrarCategoria(
    IN p_nombre VARCHAR(50),
    IN p_descripcion TEXT
)
BEGIN
    INSERT INTO categorias (nombre, descripcion)
    VALUES (p_nombre, p_descripcion);
END;

-- Actualizar estado de cotización
CREATE PROCEDURE sp_actualizarEstadoCotizacion(
    IN p_idCotizacion INT,
    IN p_estado VARCHAR(25)
)
BEGIN
    UPDATE cotizaciones
    SET estado = p_estado
    WHERE idcotizacion = p_idCotizacion;
END;

-- Actualizar estado de reparación
CREATE PROCEDURE sp_actualizarEstadoReparacion(
    IN p_idReparacion INT,
    IN p_estado VARCHAR(10)
)
BEGIN
    UPDATE reparaciones
    SET estado = p_estado
    WHERE idReparacion = p_idReparacion;
END;
-- Crear usuario colaborador o admin
CREATE PROCEDURE sp_crearUsuario(
    IN p_nombreCompleto TEXT,
    IN p_email VARCHAR(100),
    IN p_telefono INT,
    IN p_contrasenna VARCHAR(500)
)
BEGIN
    INSERT INTO users (nombreCompleto, email, telefono, contrasenna)
    VALUES (p_nombreCompleto, p_email, p_telefono, p_contrasenna);
END;

-- Eliminar usuario
CREATE PROCEDURE sp_eliminarUsuario(
    IN p_idUser INT
)
BEGIN
    DELETE FROM users WHERE idUser = p_idUser;
END;

-- Eliminar producto
CREATE PROCEDURE sp_eliminarProducto(
    IN p_idProducto INT
)
BEGIN
    DELETE FROM productos WHERE idProducto = p_idProducto;
END;

-- Eliminar categoría
CREATE PROCEDURE sp_eliminarCategoria(
    IN p_idCategoria INT
)
BEGIN
    DELETE FROM categorias WHERE categoriaId = p_idCategoria;
END;

-- Reporte de ventas
CREATE PROCEDURE sp_reporteVentas(
    IN p_fechaInicio DATETIME,
    IN p_fechaFin DATETIME
)
BEGIN
    SELECT * FROM ventas
    WHERE fechaVenta BETWEEN p_fechaInicio AND p_fechaFin;
END;

-- Reporte de productos más vendidos
CREATE PROCEDURE sp_reporteProductosMasVendidos()
BEGIN
    SELECT p.Nombre, SUM(dv.cantidad) AS total_vendidos
    FROM detalleventas dv
             INNER JOIN productos p ON dv.idProducto = p.idProducto
    GROUP BY p.Nombre
    ORDER BY total_vendidos DESC;
END;

-- Reporte de reparaciones
CREATE PROCEDURE sp_reporteReparaciones()
BEGIN
    SELECT * FROM reparaciones;
END;