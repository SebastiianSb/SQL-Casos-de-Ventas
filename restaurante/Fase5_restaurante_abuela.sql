CREATE DATABASE restaurante_abuelita;

USE restaurante_abuelita;

CREATE DATABASE restaurante_abuelita;
USE restaurante_abuelita;

CREATE TABLE clientes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100),
  telefono VARCHAR(20),
  correo VARCHAR(100),
  direccion VARCHAR(100),
  fecha_registro DATE
);

CREATE TABLE menus (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100),
  precio DECIMAL(10,2),
  disponible BOOLEAN,
  categoria VARCHAR(50)
);

CREATE TABLE pedidos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  cliente_id INT,
  plato_id INT,
  cantidad INT,
  fecha_pedido DATETIME,
  estado VARCHAR(20),
  metodo_pago VARCHAR(20),
  FOREIGN KEY (cliente_id) REFERENCES clientes(id),
  FOREIGN KEY (plato_id) REFERENCES menus(id)
);

CREATE TABLE reservas (
  id INT AUTO_INCREMENT PRIMARY KEY,
  cliente_id INT,
  fecha DATETIME,
  personas INT,
  estado VARCHAR(20),
  FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

INSERT INTO clientes (nombre, telefono, correo, direccion, fecha_registro) VALUES
('JORSHUA ANDRADE GOMEZ', '3123456789', 'jorshua@gmail.com', 'Calle 10 #5-21', '2024-11-27'),
('MATEO ALEJANDRO BERNAL CARDONA', '3012345678', 'mateo@gmail.com', 'Carrera 23 #45-10', '2024-11-27'),
('YURANI CAMILA CORTES SIERRA', '3223456789', 'yurani@gmail.com', 'Transversal 12 #78-50', '2024-11-27'),
('JHON SEBASTIAN OLAYA CALDERON', '3112345678', 'jhon@gmail.com', 'Calle 45 #23-18', '2024-11-27'),
('LINA MARCELA RIVERA LOPEZ', '3156789012', 'lina@gmail.com', 'Avenida 1 #10-90', '2024-11-27'),
('CARLOS ANDRÉS MARTÍNEZ PÉREZ', '3189012345', 'carlos@gmail.com', 'Carrera 7 #34-11', '2024-11-27'),
('ANDREA SOFIA GARCÍA MEJÍA', '3209876543', 'andrea@gmail.com', 'Diagonal 45 #23-09', '2024-11-27'),
('DANIEL FELIPE TORRES VARGAS', '3145678901', 'daniel@gmail.com', 'Calle 100 #20-30', '2024-11-27'),
('CAMILO PEREZ', '3198765432', 'camilo@gmail.com', 'Carrera 12 #5-15', '2024-11-27');

INSERT INTO menus (nombre, precio, disponible, categoria) VALUES
('Bandeja Paisa', 25000, TRUE, 'Plato fuerte'),
('Ajiaco', 22000, TRUE, 'Plato fuerte'),
('Sancocho', 23000, FALSE, 'Plato fuerte'),
('Arepa con Queso', 8500, TRUE, 'Entrada'),
('Jugo Natural de Mango', 5000, TRUE, 'Bebida');

INSERT INTO pedidos (cliente_id, plato_id, cantidad, fecha_pedido, estado, metodo_pago) VALUES
(1, 1, 1, '2024-12-01 13:00:00', 'Entregado', 'Efectivo'),
(2, 2, 2, '2024-12-01 13:30:00', 'Entregado', 'Tarjeta'),
(3, 3, 1, '2024-12-01 14:00:00', 'Cancelado', 'Efectivo'),
(4, 4, 3, '2024-12-01 14:15:00', 'En proceso', 'Nequi'),
(5, 5, 2, '2024-12-01 14:30:00', 'Entregado', 'Daviplata');

INSERT INTO reservas (cliente_id, fecha, personas, estado) VALUES
(6, '2024-12-02 13:00:00', 2, 'Confirmada'),
(7, '2024-12-02 14:00:00', 4, 'Cancelada'),
(8, '2024-12-03 12:30:00', 3, 'Confirmada'),
(9, '2024-12-04 15:00:00', 1, 'Pendiente'),
(1, '2024-12-05 13:30:00', 2, 'Confirmada');

SELECT * FROM menus WHERE disponible = TRUE;

SELECT nombre, precio FROM menus;

SELECT nombre FROM clientes
UNION
SELECT nombre FROM menus;

SELECT nombre FROM clientes
WHERE id IN (SELECT cliente_id FROM reservas);

SELECT metodo_pago, COUNT(*) AS cantidad FROM pedidos GROUP BY metodo_pago;

SELECT AVG(precio) AS promedio_menu FROM menus;

SELECT c.nombre, m.nombre AS plato, p.estado
FROM pedidos p
JOIN clientes c ON p.cliente_id = c.id
JOIN menus m ON p.plato_id = m.id;

SELECT * FROM menus ORDER BY precio DESC;

SELECT * FROM menus WHERE precio BETWEEN 8000 AND 25000;

SELECT * FROM clientes WHERE correo LIKE '%gmail.com';

CREATE VIEW vista_pedidos_completos AS
SELECT c.nombre AS cliente, m.nombre AS plato, p.cantidad, p.estado
FROM pedidos p
JOIN clientes c ON p.cliente_id = c.id
JOIN menus m ON p.plato_id = m.id;

SELECT * FROM vista_pedidos_completos;

CREATE VIEW vista_reservas_confirmadas AS
SELECT c.nombre, r.fecha, r.personas
FROM reservas r
JOIN clientes c ON r.cliente_id = c.id
WHERE r.estado = 'Confirmada';

SELECT * FROM vista_reservas_confirmadas;

DELIMITER //
CREATE TRIGGER validar_cantidad_pedido
BEFORE INSERT ON pedidos
FOR EACH ROW
BEGIN
  IF NEW.cantidad <= 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'La cantidad debe ser mayor a cero';
  END IF;
END;
//
DELIMITER ;

INSERT INTO pedidos (cliente_id, plato_id, cantidad, fecha_pedido, estado, metodo_pago)
VALUES (1, 1, 0, NOW(), 'En proceso', 'Efectivo');

DELIMITER //
CREATE TRIGGER fecha_actual_cliente
BEFORE INSERT ON clientes
FOR EACH ROW
BEGIN
  SET NEW.fecha_registro = CURDATE();
END;
//
DELIMITER ;

INSERT INTO clientes (nombre, telefono, correo, direccion)
VALUES ('PRUEBA CLIENTE', '3000000000', 'prueba@gmail.com', 'Calle 123');

SELECT * FROM clientes WHERE nombre = 'PRUEBA CLIENTE';

DELIMITER //
CREATE PROCEDURE mostrar_menus_disponibles()
BEGIN
  SELECT * FROM menus WHERE disponible = TRUE;
END;
//
DELIMITER ;

CALL mostrar_menus_disponibles();

DELIMITER //
CREATE PROCEDURE contar_pedidos()
BEGIN
  SELECT estado, COUNT(*) AS total FROM pedidos GROUP BY estado;
END;
//
DELIMITER ;

CALL contar_pedidos();

START TRANSACTION;
UPDATE menus SET disponible = FALSE WHERE id = 1;
UPDATE menus SET disponible = TRUE WHERE id = 6; -- no existe
ROLLBACK;

START TRANSACTION;
UPDATE pedidos SET estado = 'Entregado' WHERE id = 4;
COMMIT;


