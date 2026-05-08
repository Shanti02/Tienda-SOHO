INSERT INTO TipoDocumento (descripcion) VALUES ('CC'), ('NIT'), ('Pasaporte');
INSERT INTO Cargos (descripcion) VALUES ('Cajero'), ('Administrador'), ('Bodeguero');
INSERT INTO CategoriaArticulos (nombre, descripcion) VALUES 
('Electrónica','Dispositivos'),
('Ropa','Prendas'),
('Alimentos','Comestibles');
INSERT INTO TipoVenta (descripcion) VALUES ('Contado'),('Crédito'),('Online');

-- ================= CLIENTES =================
DELIMITER //
CREATE PROCEDURE poblar_clientes()
BEGIN
  DECLARE i INT DEFAULT 1;
  WHILE i <= 1000 DO
    INSERT INTO Clientes (nombre, apellido, email, telefono, direccion, id_tipo_documento)
    VALUES (
        CONCAT('Cliente',i),
        CONCAT('Apellido',i),
        CONCAT('cliente',i,'@mail.com'),
        CONCAT('300',i),
        CONCAT('Direccion ',i),
        1
    );
    SET i = i + 1;
  END WHILE;
END//
DELIMITER ;
CALL poblar_clientes();

-- ================= EMPLEADOS =================
DELIMITER //
CREATE PROCEDURE poblar_empleados()
BEGIN
  DECLARE i INT DEFAULT 1;
  WHILE i <= 1000 DO
    INSERT INTO Empleados (nombre, apellido, salario, id_cargo)
    VALUES (
        CONCAT('Empleado',i),
        CONCAT('Apellido',i),
        FLOOR(RAND()*2000)+1000,
        FLOOR(RAND()*3)+1
    );
    SET i = i + 1;
  END WHILE;
END//
DELIMITER ;
CALL poblar_empleados();

-- ================= ARTICULOS =================
DELIMITER //
CREATE PROCEDURE poblar_articulos()
BEGIN
  DECLARE i INT DEFAULT 1;
  WHILE i <= 1000 DO
    INSERT INTO Articulos (nombre, descripcion, precio, stock, id_categoria)
    VALUES (
        CONCAT('Articulo',i),
        CONCAT('Descripcion ',i),
        FLOOR(RAND()*500)+10,
        FLOOR(RAND()*100),
        FLOOR(RAND()*3)+1
    );
    SET i = i + 1;
  END WHILE;
END//
DELIMITER ;
CALL poblar_articulos();

-- ================= PROVEEDORES =================
DELIMITER //
CREATE PROCEDURE poblar_proveedores()
BEGIN
  DECLARE i INT DEFAULT 1;
  WHILE i <= 100 DO
    INSERT INTO Proveedores (nombre, telefono, direccion)
    VALUES (
        CONCAT('Proveedor',i),
        CONCAT('310',i),
        CONCAT('Direccion Proveedor ',i)
    );
    SET i = i + 1;
  END WHILE;
END//
DELIMITER ;
CALL poblar_proveedores();

-- ================= VENTAS =================
DELIMITER //
CREATE PROCEDURE poblar_ventas()
BEGIN
  DECLARE i INT DEFAULT 1;
  WHILE i <= 1000 DO
    INSERT INTO Ventas (fecha, id_cliente, id_tipo_venta, id_empleado, total)
    VALUES (
        NOW(),
        FLOOR(RAND()*1000)+1,
        FLOOR(RAND()*3)+1,
        FLOOR(RAND()*1000)+1,
        0
    );
    SET i = i + 1;
  END WHILE;
END//
DELIMITER ;
CALL poblar_ventas();

-- ================= DETALLE VENTAS =================
DELIMITER //
CREATE PROCEDURE poblar_detalle_ventas()
BEGIN
  DECLARE i INT DEFAULT 1;
  DECLARE art INT;
  DECLARE cant INT;
  DECLARE precio DECIMAL(10,2);

  WHILE i <= 1000 DO
    SET art = FLOOR(RAND()*1000)+1;
    SET cant = FLOOR(RAND()*5)+1;
    SELECT precio INTO precio FROM Articulos WHERE id_articulo = art;

    INSERT INTO DetalleVentas (id_venta, id_articulo, cantidad, precio_unitario, subtotal)
    VALUES (
        i,
        art,
        cant,
        precio,
        precio * cant
    );

    SET i = i + 1;
  END WHILE;
END//
DELIMITER ;
CALL poblar_detalle_ventas();

-- ================= COMPRAS =================
DELIMITER //
CREATE PROCEDURE poblar_compras()
BEGIN
  DECLARE i INT DEFAULT 1;
  WHILE i <= 1000 DO
    INSERT INTO Compras (id_proveedor, fecha, id_empleado, total)
    VALUES (
        FLOOR(RAND()*100)+1,
        NOW(),
        FLOOR(RAND()*1000)+1,
        0
    );
    SET i = i + 1;
  END WHILE;
END//
DELIMITER ;
CALL poblar_compras();

-- ================= DETALLE COMPRAS =================
DELIMITER //
CREATE PROCEDURE poblar_detalle_compras()
BEGIN
  DECLARE i INT DEFAULT 1;
  DECLARE art INT;
  DECLARE cant INT;
  DECLARE costo DECIMAL(10,2);

  WHILE i <= 1000 DO
    SET art = FLOOR(RAND()*1000)+1;
    SET cant = FLOOR(RAND()*5)+1;
    SELECT precio INTO costo FROM Articulos WHERE id_articulo = art;

    INSERT INTO DetalleCompras (id_compra, id_articulo, cantidad, costo_unitario, subtotal)
    VALUES (
        i,
        art,
        cant,
        costo,
        costo * cant
    );

    SET i = i + 1;
  END WHILE;
END//
DELIMITER ;
CALL poblar_detalle_compras();