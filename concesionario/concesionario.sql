SHOW DATABASES;
CREATE DATABASE concesionario;
USE concesionario;

CREATE TABLE vehiculo (
    id_vehiculo INT(10) NOT NULL,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    año INT(5) NOT NULL,
    color VARCHAR(50) NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    kilometraje INT(10) NOT NULL,
    tipo_combustible VARCHAR(50) NOT NULL,
    transmision VARCHAR(50) NULL,
    PRIMARY KEY (id_vehiculo)
) ENGINE = InnoDB;

CREATE TABLE cliente (
 id_cliente INT(10) NOT NULL,
 nombre VARCHAR(60) NOT NULL,
 apellido VARCHAR(60) NOT NULL,
 telefono VARCHAR(20) NULL,
 email VARCHAR(60) NULL,
 dirección VARCHAR(60) NOT NULL,
 ciudad VARCHAR(50) NOT NULL,
 pais VARCHAR(50) NOT NULL,
 PRIMARY KEY (id_cliente))
ENGINE = InnoDB;

CREATE TABLE venta (
 id_venta INT(10) NOT NULL,
 id_cliente INT(10) NOT NULL,
 id_vehiculo INT(10) NOT NULL,
 fecha_venta DATE NOT NULL,
 precio_venta DECIMAL(10,2) NOT NULL,
 metodo_pago VARCHAR(60) NOT NULL,
 PRIMARY KEY (id_venta),
 FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente)
 ON DELETE CASCADE
 ON UPDATE CASCADE,
 FOREIGN KEY (id_vehiculo) REFERENCES vehiculo (id_vehiculo)
 ON DELETE CASCADE
 ON UPDATE CASCADE)
ENGINE = InnoDB;

CREATE TABLE repuesto (
 id_repuesto INT(10) NOT NULL,
 nombre VARCHAR(60) NOT NULL,
 descripción TEXT(100) NULL,
 precio DECIMAL(10,2) NOT NULL,
 marca VARCHAR(50) NOT NULL,
 modelo VARCHAR(50) NULL,
 PRIMARY KEY (id_repuesto))
ENGINE = InnoDB;

CREATE TABLE inventarioRepuesto (
 id_inventarioRepuesto INT(10) NOT NULL,
 id_repuesto INT(10) NOT NULL,
 cantidad INT(15) NOT NULL,
 precio_compra DECIMAL(10,2) NOT NULL,
 PRIMARY KEY (id_inventarioRepuesto),
 FOREIGN KEY (id_repuesto) REFERENCES repuesto (id_repuesto)
 ON DELETE NO ACTION
 ON UPDATE NO ACTION)
ENGINE = InnoDB;

CREATE TABLE venta_repuesto (
 id_venta_repuesto INT(10) NOT NULL,
 id_venta INT(10) NOT NULL,
 id_repuesto INT(10) NOT NULL,
 cantidad INT(5) NOT NULL,
 precio_venta DECIMAL(10,2) NOT NULL,
 PRIMARY KEY (id_venta_repuesto),
 FOREIGN KEY (id_venta) REFERENCES venta (id_venta)
 ON DELETE NO ACTION
 ON UPDATE NO ACTION,
 FOREIGN KEY (id_repuesto) REFERENCES repuesto (id_repuesto)
 ON DELETE NO ACTION
 ON UPDATE NO ACTION)
ENGINE = InnoDB;

CREATE TABLE mecanico (
 id_mecanico INT(10) NOT NULL,
 nombre VARCHAR(50) NOT NULL,
 apellido VARCHAR(50) NOT NULL,
 telefono VARCHAR(20) NULL,
 especialidad VARCHAR(60) NULL,
 PRIMARY KEY (id_mecanico))
ENGINE = InnoDB;

CREATE TABLE reparacion (
 id_reparacion INT(10) NOT NULL,
 id_vehiculo INT(10) NOT NULL,
 id_mecanico INT(10) NOT NULL,
 fecha_reparacion DATE NOT NULL,
 descripcion VARCHAR(45) NULL,
 costo DECIMAL(10,2) NOT NULL,
 PRIMARY KEY (id_reparacion),
 FOREIGN KEY (id_vehiculo) REFERENCES vehiculo (id_vehiculo)
 ON DELETE NO ACTION
 ON UPDATE NO ACTION,
 FOREIGN KEY (id_mecanico) REFERENCES mecanico (id_mecanico)
 ON DELETE NO ACTION
 ON UPDATE NO ACTION)
ENGINE = InnoDB;

SHOW TABLES;

INSERT INTO cliente (id_cliente, nombre, apellido, telefono, email, dirección, ciudad, pais) VALUES 
(1, 'Jorshua', 'Andrade Gomez', '3001234567', 'jorshua.andrade@email.com', 'Calle 123 #45-67', 'Bogotá', 'Colombia'),
(2, 'Mateo Alejandro', 'Bernal Cardona', '3012345678', 'mateo.bernal@email.com', 'Carrera 89 #12-34', 'Medellín', 'Colombia'),
(3, 'Yurani Camila', 'Cortes Sierra', '3023456789', 'yurani.cortes@email.com', 'Avenida 50 #23-56', 'Cali', 'Colombia'),
(4, 'Jhon Sebastian', 'Olaya Calderon', '3034567890', 'jhon.olaya@email.com', 'Diagonal 78 #90-12', 'Barranquilla', 'Colombia'),
(5, 'Camilo', 'Pérez', '3045678901', 'camilo.perez@email.com', 'Calle 67 #89-01', 'Cartagena', 'Colombia');

select * from cliente;
INSERT INTO vehiculo (id_vehiculo, marca, modelo, año, color, precio, kilometraje, tipo_combustible, transmision) VALUES 
(1, 'Toyota', 'Corolla', 2022, 'Rojo', 250000, 15000, 'Gasolina', 'Automática'),
(2, 'Honda', 'Civic', 2023, 'Azul', 180000, 12000, 'Gasolina', 'Manual'),
(3, 'Ford', 'Focus', 2021, 'Negro', 320000, 20000, 'Gasolina', 'Automática'),
(4, 'Chevrolet', 'Spark', 2022, 'Blanco', 150000, 10000, 'Gasolina', 'Manual'),
(5, 'Nissan', 'Sentra', 2023, 'Gris', 400000, 5000, 'Gasolina', 'Automática');

select * from vehiculo;

INSERT INTO venta (id_venta, id_cliente, id_vehiculo, fecha_venta, precio_venta, metodo_pago) VALUES 
(1, 1, 1, '2024-03-31', 250000, 'Tarjeta de crédito'),
(2, 2, 2, '2024-03-30', 180000, 'Efectivo'),
(3, 3, 3, '2024-03-29', 320000, 'Transferencia bancaria'),
(4, 4, 4, '2024-03-28', 150000, 'Tarjeta débito'),
(5, 5, 5, '2024-03-27', 400000, 'Efectivo');

select * from venta;

INSERT INTO repuesto (id_repuesto, nombre, descripción, precio, marca, modelo) VALUES 
(1, 'Filtro de aire', 'Filtro de aire para vehículos de motor de combustión interna', 15000.00, 'Bosch', 'F100'),
(2, 'Bujías', 'Bujías de encendido para vehículos de gasolina', 20000.00, 'NGK', 'ZFR5F-11'),
(3, 'Aceite de motor', 'Aceite sintético para motores de vehículos', 50000.00, 'Castrol', 'Edge 5W-30'),
(4, 'Pastillas de freno', 'Pastillas de freno para vehículos de pasajeros', 30000.00, 'Brembo', 'P41050'),
(5, 'Amortiguador', 'Amortiguador para suspensiones de vehículos', 120000.00, 'KYB', 'SR4152');

select*from repuesto;

INSERT INTO inventarioRepuesto (id_inventarioRepuesto, id_repuesto, cantidad, precio_compra) VALUES 
(1, 1, 50, 12000.00),
(2, 2, 30, 18000.00),
(3, 3, 20, 45000.00),
(4, 4, 40, 27000.00),
(5, 5, 25, 110000.00);
select * from inventarioRepuesto;

INSERT INTO venta_repuesto (id_venta_repuesto, id_venta, id_repuesto, cantidad, precio_venta) VALUES 
(1, 1, 1, 2, 24000.00),
(2, 2, 3, 1, 45000.00),
(3, 3, 2, 3, 54000.00),
(4, 4, 4, 1, 27000.00),
(5, 5, 5, 2, 220000.00);

select * from venta_repuesto;

INSERT INTO mecanico (id_mecanico, nombre, apellido, telefono, especialidad) VALUES 
(1, 'Carlos', 'Ramírez', '3001234567', 'Motores'),
(2, 'Luis', 'Fernández', '3107654321', 'Frenos y suspensión'),
(3, 'Andrea', 'López', '3209876543', 'Sistemas eléctricos'),
(4, 'Juan', 'Gómez', '3015678901', 'Transmisión'),
(5, 'Sofía', 'Martínez', '3112345678', 'Diagnóstico y mantenimiento');

select * from mecanico;

INSERT INTO reparacion (id_reparacion, id_vehiculo, id_mecanico, fecha_reparacion, descripcion, costo) VALUES 
(1, 1, 1, '2024-03-10', 'Cambio de aceite y filtros', 120000.00),
(2, 2, 2, '2024-03-15', 'Revisión de frenos', 180000.00),
(3, 3, 3, '2024-03-20', 'Reparación del alternador', 250000.00),
(4, 4, 4, '2024-03-25', 'Cambio de embrague', 400000.00),
(5, 5, 5, '2024-03-28', 'Diagnóstico general', 90000.00);

SELECT * FROM vehiculo;
SELECT * FROM cliente;
SELECT * FROM venta;
SELECT * FROM repuesto;
SELECT * FROM inventarioRepuesto;
SELECT * FROM venta_repuesto;
SELECT * FROM mecanico;
SELECT * FROM reparacion;

SELECT * FROM venta WHERE metodo_pago = 'Efectivo';
SELECT * FROM repuesto WHERE precio > 50000;
SELECT * FROM mecanico WHERE especialidad = 'Motores';

SELECT nombre, apellido FROM cliente;
SELECT nombre, precio FROM repuesto;
SELECT fecha_reparacion, costo FROM reparacion;

SELECT v.id_venta, c.nombre, c.apellido, v.fecha_venta, v.precio_venta
FROM venta v
INNER JOIN cliente c ON v.id_cliente = c.id_cliente;

SELECT r.id_reparacion, m.nombre AS Nombre_Mecanico, v.id_vehiculo, r.fecha_reparacion, r.costo
FROM reparacion r
INNER JOIN mecanico m ON r.id_mecanico = m.id_mecanico
INNER JOIN vehiculo v ON r.id_vehiculo = v.id_vehiculo;

describe repuesto;

SELECT vr.id_venta_repuesto, r.nombre AS repuesto, v.fecha_venta, vr.cantidad, vr.precio_venta
FROM venta_repuesto vr
INNER JOIN repuesto r ON vr.id_repuesto = r.id_repuesto
INNER JOIN venta v ON vr.id_venta = v.id_venta;
SELECT * FROM vehiculo;
SELECT * FROM cliente;
SELECT * FROM venta;
SELECT * FROM repuesto;
SELECT * FROM inventarioRepuesto;
SELECT * FROM venta_repuesto;
SELECT * FROM mecanico;
SELECT * FROM reparacion;

SELECT nombre, apellido as Nombres_cliente FROM cliente
UNION
SELECT nombre, apellido FROM mecanico;

SELECT id_vehiculo, 'Vendido' AS estado FROM venta
UNION
SELECT id_vehiculo, 'En Reparación' AS estado FROM reparacion;

select * from inventarioRepuesto;
select * from venta_repuesto;

SELECT id_repuesto, cantidad FROM inventarioRepuesto
UNION
SELECT id_repuesto, cantidad FROM venta_repuesto;
select * from venta;
select * from venta_repuesto;

SELECT v.id_cliente as id_clientes_que_han_comprado_en_el_concesionario FROM venta v
INNER JOIN venta_repuesto vr ON v.id_venta = vr.id_venta;

select * from reparacion;
select * from vehiculo;

SELECT v.id_vehiculo as id_vehiculos_vendidos_o_reparados FROM venta v
INNER JOIN reparacion r ON v.id_vehiculo = r.id_vehiculo;


SELECT r.id_mecanico as mecanicos_que_han_hecho_reparaciones FROM reparacion r
INNER JOIN venta v ON r.id_vehiculo = v.id_vehiculo;

SELECT c.id_cliente, c.nombre FROM cliente c
LEFT JOIN venta_repuesto vr ON c.id_cliente = vr.id_venta
WHERE vr.id_venta = 1;

SELECT v.id_vehiculo FROM venta v
LEFT JOIN reparacion r ON v.id_vehiculo = r.id_vehiculo
WHERE r.id_vehiculo is null;  
/*Vechiculos vendidos que no han sido reaprados, en este caso ninguno*/

SELECT v.id_vehiculo, v.precio_venta, v.metodo_pago
FROM venta v
LEFT JOIN reparacion r ON v.id_vehiculo = r.id_vehiculo
WHERE r.id_vehiculo IS NULL; /*Vehiculos reparados pero no vendidos, es este caso tampoco hay resultados */

SELECT c.nombre AS Cliente, r.nombre AS Repuesto
FROM cliente c
CROSS JOIN repuesto r;

SELECT m.nombre as Mecanico, v.id_vehiculo AS Vehiculo
FROM mecanico m
CROSS JOIN vehiculo v;

SELECT v.metodo_pago, r.nombre AS Repuesto
FROM venta v
CROSS JOIN repuesto r;

SELECT v.id_venta, ve.id_vehiculo, v.fecha_venta, v.precio_venta
FROM venta v
INNER JOIN cliente c ON v.id_cliente = c.id_cliente
INNER JOIN vehiculo ve ON v.id_vehiculo = ve.id_vehiculo;

SELECT vr.id_venta_repuesto, v.id_venta, r.nombre, vr.cantidad, vr.precio_venta
FROM venta_repuesto vr
INNER JOIN venta v ON vr.id_venta = v.id_venta
INNER JOIN repuesto r ON vr.id_repuesto = r.id_repuesto;

SELECT r.id_reparacion, v.id_vehiculo, m.nombre, m.apellido, r.fecha_reparacion, r.costo
FROM reparacion r
INNER JOIN vehiculo v ON r.id_vehiculo = v.id_vehiculo
INNER JOIN mecanico m ON r.id_mecanico = m.id_mecanico;


SELECT c.id_cliente, c.nombre, v.id_venta, v.precio_venta
FROM cliente c
LEFT JOIN venta v ON c.id_cliente = v.id_cliente;

SELECT r.id_repuesto, r.nombre as Nombre_Repuesto, vr.id_venta_repuesto
FROM repuesto r
LEFT JOIN venta_repuesto vr ON r.id_repuesto = vr.id_repuesto;

SELECT c.id_cliente, c.nombre, c.apellido, vr.id_venta_repuesto, vr.cantidad, vr.precio_venta
FROM cliente c
RIGHT JOIN venta v ON c.id_cliente = v.id_cliente
RIGHT JOIN venta_repuesto vr ON v.id_venta = vr.id_venta;

SELECT v.id_vehiculo, v.modelo, r.id_reparacion, r.fecha_reparacion
FROM reparacion r
RIGHT JOIN vehiculo v ON r.id_vehiculo = v.id_vehiculo;


SELECT v.id_venta, c.nombre, c.apellido, v.precio_venta
FROM venta v
RIGHT JOIN cliente c ON v.id_cliente = c.id_cliente;

SELECT ve.id_vehiculo, ve.modelo, v.id_venta, v.precio_venta, r.id_reparacion, r.fecha_reparacion
FROM vehiculo ve
LEFT JOIN venta v ON ve.id_vehiculo = v.id_vehiculo
RIGHT JOIN reparacion r ON ve.id_vehiculo = r.id_vehiculo;

SELECT COUNT(*) AS total_clientes FROM cliente;

SELECT COUNT(*) AS total_ventas FROM venta;

SELECT COUNT(id_repuesto) AS total_repuestos_vendidos FROM venta_repuesto;


SELECT AVG(precio_venta) AS precio_promedio_venta FROM venta;

SELECT AVG(precio_venta) AS precio_promedio_repuesto FROM venta_repuesto;

SELECT AVG(costo) AS costo_promedio_reparacion FROM reparacion;

SELECT SUM(precio_venta) AS total_ingresos_ventas FROM venta;

SELECT SUM(precio_venta) AS total_ingresos_repuestos FROM venta_repuesto;

SELECT SUM(costo) AS total_costo_reparaciones FROM reparacion;

SELECT MIN(precio_venta) AS venta_menor_valor FROM venta;

select precio_venta from venta;

SELECT MIN(precio_venta) AS repuesto_mas_barato FROM venta_repuesto;

SELECT MIN(costo) AS reparacion_menor_costo FROM reparacion;

SELECT MAX(precio_venta) AS venta_mayor_valor FROM venta;

select * from venta_repuesto;
SELECT MAX(precio_venta) AS repuesto_mas_caro FROM venta_repuesto;


SELECT MAX(costo) AS reparacion_mayor_costo FROM reparacion;


SELECT id_cliente, count(*) as total_compras_por_cleinte
FROM venta
GROUP BY id_cliente;

SELECT metodo_pago, sum(precio_venta) as total_ingresos
FROM venta
GROUP BY metodo_pago;

SELECT id_mecanico, sum(costo) as total_precio_reparaciones
FROM reparacion
GROUP BY id_mecanico;

