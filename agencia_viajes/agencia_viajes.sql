use agencia_de_viajes;

CREATE TABLE cliente (
    id_cliente INT PRIMARY KEY,
    nombre VARCHAR(50),
    apellido VARCHAR(50),
    telefono VARCHAR(15),
    email VARCHAR(60),
    direccion VARCHAR(60),
    ciudad VARCHAR(50),
    pais VARCHAR(50)
);

CREATE TABLE destino (
    id_destino INT PRIMARY KEY,
    nombre VARCHAR(50),
    descripcion TEXT,
    pais VARCHAR(50),
    ciudad VARCHAR(50),
    clima VARCHAR(50),
    atracciones TEXT
);

CREATE TABLE viaje (
    id_viaje INT PRIMARY KEY,
    id_destino INT,
    fecha_salida DATE,
    fecha_regreso DATE,
    precio DECIMAL(10,2),
    descripcion TEXT,
    FOREIGN KEY (id_destino) REFERENCES destino(id_destino)
);

CREATE TABLE hotel (
    id_hotel INT PRIMARY KEY,
    nombre VARCHAR(50),
    estrellas INT,
    direccion VARCHAR(60),
    ciudad VARCHAR(50),
    pais VARCHAR(50),
    descripcion TEXT
);

CREATE TABLE habitacion (
    id_habitacion INT PRIMARY KEY,
    id_hotel INT,
    tipo_habitacion VARCHAR(50),
    capacidad INT,
    precio DECIMAL(10,2),
    descripcion TEXT,
    FOREIGN KEY (id_hotel) REFERENCES hotel(id_hotel)
);

CREATE TABLE reserva (
    id_reserva INT PRIMARY KEY,
    id_cliente INT,
    fecha_reserva DATE,
    estado VARCHAR(50),
    total VARCHAR(45),
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

CREATE TABLE detalle_reserva (
    id_detalle_reserva INT PRIMARY KEY,
    id_reserva INT,
    id_habitacion INT,
    cantidad INT,
    precio_venta DECIMAL(10,2),
    FOREIGN KEY (id_reserva) REFERENCES reserva(id_reserva),
    FOREIGN KEY (id_habitacion) REFERENCES habitacion(id_habitacion)
);

CREATE TABLE pago (
    id_pago INT PRIMARY KEY,
    id_reserva INT,
    fecha_pago DATE,
    metodo_pago VARCHAR(50),
    monto DECIMAL(10,2),
    FOREIGN KEY (id_reserva) REFERENCES reserva(id_reserva)
);

CREATE TABLE servicio (
    id_servicio INT PRIMARY KEY,
    nombre VARCHAR(50),
    descripcion TEXT
);

CREATE TABLE reserva_servicio (
    id_reserva_servicio INT PRIMARY KEY,
    id_reserva INT,
    id_servicio INT,
    cantidad INT,
    precio_venta DECIMAL(10,2),
    FOREIGN KEY (id_reserva) REFERENCES reserva(id_reserva),
    FOREIGN KEY (id_servicio) REFERENCES servicio(id_servicio)
);
SELECT * FROM cliente;
SELECT * FROM destino;
SELECT * FROM viaje;
SELECT * FROM reserva;
SELECT * FROM detalle_reserva;
SELECT * FROM habitacion;
SELECT * FROM hotel;
SELECT * FROM servicio;
SELECT * FROM reserva_servicio;
SELECT * FROM pago;

INSERT INTO cliente (id_cliente, nombre, apellido, telefono, email, direccion, ciudad, pais) VALUES 
(1, 'Jorshua', 'Andrade Gomez', '3000000001', 'jorshua.andrade@email.com', 'Calle 1 #1-1', 'Bogotá', 'Colombia'),
(2, 'Mateo Alejandro', 'Bernal Cardona', '3000000002', 'mateo.bernal@email.com', 'Calle 2 #2-2', 'Medellín', 'Colombia'),
(3, 'Yurani Camila', 'Cortes Sierra', '3000000003', 'yurani.cortes@email.com', 'Calle 3 #3-3', 'Cali', 'Colombia'),
(4, 'Jhon Sebastian', 'Olaya Calderon', '3000000004', 'jhon.olaya@email.com', 'Calle 4 #4-4', 'Barranquilla', 'Colombia'),
(5, 'Camilo', 'Pérez', '3000000005', 'camilo.perez@email.com', 'Calle 5 #5-5', 'Cartagena', 'Colombia');

INSERT INTO destino VALUES
(1, 'Cartagena', 'Ciudad amurallada con playas', 'Colombia', 'Cartagena', 'Cálido', 'Castillo San Felipe, playas'),
(2, 'Cusco', 'Centro histórico del imperio Inca', 'Perú', 'Cusco', 'Templado', 'Machu Picchu, Plaza de Armas'),
(3, 'Buenos Aires', 'Capital vibrante de Argentina', 'Argentina', 'Buenos Aires', 'Templado', 'Obelisco, La Boca'),
(4, 'Cancún', 'Destino de playa en México', 'México', 'Cancún', 'Tropical', 'Playas, Ruinas mayas'),
(5, 'Madrid', 'Capital de España con historia y cultura', 'España', 'Madrid', 'Templado', 'Museo del Prado, Palacio Real');
INSERT INTO destino (id_destino, nombre, descripcion, pais, ciudad, clima, atracciones)
VALUES (6, 'Galápagos', 'Archipiélago con una biodiversidad única.', 'Ecuador', 'Puerto Ayora', 'Cálido', 'Fauna marina, volcanes, excursiones ecológicas');


INSERT INTO viaje VALUES
(1, 1, '2025-06-01', '2025-06-10', 1500.00, 'Paquete completo a Cartagena'),
(2, 2, '2025-07-05', '2025-07-15', 2000.00, 'Exploración de Cusco y Machu Picchu'),
(3, 3, '2025-08-10', '2025-08-20', 1800.00, 'Tour cultural por Buenos Aires'),
(4, 4, '2025-12-01', '2025-12-10', 2200.00, 'Vacaciones en Cancún todo incluido'),
(5, 5, '2025-09-10', '2025-09-20', 2500.00, 'Tour por Madrid histórico');

INSERT INTO hotel VALUES
(1, 'Hotel Caribe', 5, 'Cra 1 #2-87', 'Cartagena', 'Colombia', 'Frente al mar con piscina'),
(2, 'Cusco Plaza', 4, 'Av. Sol 123', 'Cusco', 'Perú', 'Hotel tradicional cerca del centro'),
(3, 'Obelisco Inn', 3, 'Av. 9 de Julio 456', 'Buenos Aires', 'Argentina', 'Cómodo y céntrico'),
(4, 'Resort Maya', 5, 'Blvd. Kukulcan km 8', 'Cancún', 'México', 'Todo incluido frente a la playa'),
(5, 'Madrid Suites', 4, 'Calle Mayor 50', 'Madrid', 'España', 'Hotel moderno cerca del centro');

INSERT INTO habitacion VALUES
(1, 1, 'Suite', 2, 300.00, 'Vista al mar y jacuzzi'),
(2, 1, 'Doble', 2, 200.00, 'Cama doble y aire acondicionado'),
(3, 2, 'Individual', 1, 100.00, 'Cama sencilla y escritorio'),
(4, 3, 'Doble', 2, 150.00, 'Vista a la ciudad'),
(5, 4, 'Familiar', 4, 400.00, 'Ideal para familias grandes');

INSERT INTO reserva VALUES
(1, 1, '2025-04-10', 'Confirmada', '1500.00'),
(2, 2, '2025-04-12', 'Pendiente', '2000.00'),
(3, 3, '2025-04-15', 'Cancelada', '0.00'),
(4, 4, '2025-04-18', 'Confirmada', '1800.00'),
(5, 5, '2025-04-20', 'Confirmada', '2200.00');

INSERT INTO detalle_reserva VALUES
(1, 1, 1, 1, 300.00),
(2, 2, 2, 1, 200.00),
(3, 4, 3, 1, 100.00),
(4, 5, 5, 1, 400.00),
(5, 1, 2, 1, 200.00);

INSERT INTO pago VALUES
(1, 1, '2025-04-11', 'Tarjeta de crédito', 1500.00),
(2, 2, '2025-04-13', 'Transferencia', 2000.00),
(3, 4, '2025-04-19', 'Efectivo', 1800.00),
(4, 5, '2025-04-21', 'Tarjeta de crédito', 2200.00),
(5, 1, '2025-04-11', 'PSE', 300.00);

INSERT INTO servicio VALUES
(1, 'Desayuno buffet', 'Incluye desayuno estilo buffet diario'),
(2, 'Traslados aeropuerto', 'Servicio de traslado ida y vuelta'),
(3, 'Guía turístico', 'Acompañamiento por guía profesional'),
(4, 'Spa', 'Acceso a spa y masajes'),
(5, 'Internet', 'Wi-Fi en todas las áreas del hotel');

INSERT INTO reserva_servicio VALUES
(1, 1, 1, 2, 40.00),
(2, 2, 2, 1, 50.00),
(3, 4, 3, 1, 100.00),
(4, 5, 4, 2, 150.00),
(5, 1, 5, 1, 10.00);

select c.nombre, c.apellido, r.fecha_reserva, r.total, c.ciudad
from cliente c 
join reserva r on c.id_cliente = r.id_cliente
where c.ciudad = "Bogota";

SELECT * from destino;
select * from viaje;

SELECT d.nombre, d.ciudad, d.pais, v.fecha_salida, v.fecha_regreso, d.clima
FROM destino d
JOIN viaje v ON d.id_destino = v.id_destino
WHERE clima = "Templado";

SELECT * from hotel;
select * from habitacion;

SELECT h.nombre, h.direccion, h.pais, hab.capacidad, h.estrellas 
FROM hotel h
JOIN habitacion hab ON h.id_hotel = hab.id_hotel
WHERE estrellas >= 4;

SELECT * FROM cliente;
SELECT * FROM destino;

SELECT DISTINCT c.nombre, c.apellido, d.nombre AS destino, p.metodo_pago
FROM cliente c
JOIN reserva r ON c.id_cliente = r.id_cliente
JOIN pago p ON r.id_reserva = p.id_reserva
JOIN detalle_reserva dr ON r.id_reserva = dr.id_reserva
JOIN habitacion hab ON dr.id_habitacion = hab.id_habitacion
JOIN hotel h ON hab.id_hotel = h.id_hotel
JOIN destino d ON h.ciudad = d.ciudad AND h.pais = d.pais
WHERE p.metodo_pago = 'Tarjeta de crédito';

SELECT * FROM cliente;
SELECT * FROM destino;
SELECT * FROM RESERVA;

SELECT COUNT(DISTINCT r.id_cliente) AS total_clientes
FROM reserva r
JOIN detalle_reserva dr ON r.id_reserva = dr.id_reserva
JOIN habitacion hab ON dr.id_habitacion = hab.id_habitacion
JOIN hotel h ON hab.id_hotel = h.id_hotel
JOIN destino d ON h.ciudad = d.ciudad AND h.pais = d.pais
WHERE d.nombre = 'Cartagena';


SELECT * from destino;

SELECT d.ciudad, d.pais
FROM destino d
JOIN viaje v ON  v.id_destino = d.id_destino
WHERE d.pais = "Mexico"
ORDER BY v.precio ASC
LIMIT 1;

CREATE VIEW view_destinos_colombia AS
SELECT d.pais, d.ciudad, d.clima, d.descripcion
FROM destino d
WHERE d.pais ="Colombia";

select * from hotel;
SELECT * FROM view_destinos_colombia;

CREATE VIEW view_hoteles_argentina AS
SELECT h.nombre, h.ciudad, h.estrellas, h.pais
FROM hotel h 
WHERE h.pais = "Argentina";

select * from view_hoteles_argentina;

SELECT * FROM cliente;
SELECT * FROM destino;
SELECT * FROM viaje;
SELECT * FROM reserva;
SELECT * FROM detalle_reserva;
SELECT * FROM habitacion;
SELECT * FROM hotel;
SELECT * FROM servicio;
SELECT * FROM reserva_servicio;
SELECT * FROM pago;

CREATE VIEW view_viajes_cartagena AS
SELECT c.id_cliente, c.nombre, c.apellido, d.nombre AS ciudad
FROM cliente c
JOIN reserva r ON c.id_cliente = r.id_cliente
JOIN detalle_reserva dr ON r.id_reserva = dr.id_reserva
JOIN habitacion hab ON dr.id_habitacion = hab.id_habitacion
JOIN hotel h ON hab.id_hotel = h.id_hotel
JOIN destino d ON h.ciudad = d.ciudad AND h.pais = d.pais
WHERE d.ciudad = "Cartagena";

select * from view_viajes_cartagena;

CREATE VIEW view_list_hoteles_buenos_aires AS
SELECT h.nombre, h.estrellas, hab.tipo_habitacion, hab.capacidad, hab.precio
FROM hotel h
JOIN habitacion hab ON h.id_hotel = hab.id_hotel
WHERE h.ciudad = "Buenos Aires";

SELECT * FROM view_list_hoteles_buenos_aires;

CREATE VIEW view_list_clientes_hoteles_peru AS
SELECT distinct c.id_cliente, c.nombre, c.apellido, h.nombre AS nombre_hotel, h.estrellas, h.ciudad
FROM cliente c
JOIN reserva r ON c.id_cliente = r.id_cliente
JOIN detalle_reserva dr ON r.id_reserva = dr.id_reserva
JOIN habitacion hab ON dr.id_habitacion = hab.id_habitacion
JOIN hotel h ON hab.id_hotel = h.id_hotel
JOIN destino d ON h.ciudad = d.ciudad AND h.pais = d.pais
WHERE d.ciudad = "Cusco";


DELIMITER //
CREATE TRIGGER TRG_INSERT_CLIENTES
AFTER INSERT ON cliente
FOR EACH ROW
BEGIN
	INSERT INTO log_eventos (evento, descripcion, fecha_evento) 
    VALUES ('INSERT',concat('Se inserto el cliente: ', NEW.nombre, '', NEW.apellido), NOW());
END; //
DELIMITER ;

INSERT INTO cliente (id_cliente, nombre, apellido, telefono, email, direccion, ciudad, pais)
VALUES (100, 'Mario', 'Ramírez', '3001234567', 'mario@email.com', 'Calle 123', 'Bogotá', 'Colombia');

SELECT * FROM log_eventos ORDER BY fecha_evento DESC;

DELIMITER //
CREATE TRIGGER TGR_MODIFICAR_VIAJES
AFTER UPDATE ON viaje 
FOR EACH ROW
BEGIN
	INSERT INTO log_eventos (evento, descripcion, fecha_evento)
    VALUES ('UPDATE', CONCAT('Se actualizo el viaje: ','',NEW.id_viaje), now());
END; //
DELIMITER ;

UPDATE viaje SET precio = '30000.00' WHERE (id_viaje = '1');
SELECT * FROM log_eventos ORDER BY fecha_evento DESC;

DELIMITER //
CREATE TRIGGER TGR_DELETE_DETALLE_RESERVA
AFTER DELETE ON detalle_reserva
FOR EACH ROW
BEGIN
	INSERT INTO log_eventos (evento, descripcion, fecha_evento)
    VALUES('DELETE', CONCAT('Se elimino el detalle_reserva ID: ','',OLD.id_detalle_reserva), NOW());
END; //
DELIMITER ;

DELETE FROM detalle_reserva dr WHERE dr.id_detalle_reserva = 5;
SELECT * FROM log_eventos ORDER BY fecha_evento ASC;

DELIMITER //
CREATE TRIGGER TRG_INSERT_RESERVAS
AFTER INSERT ON reserva
FOR EACH ROW
BEGIN
	INSERT INTO log_eventos (evento, descripcion, fecha_evento) 
    VALUES ('INSERT',concat('Se inserto una nueva reserva con ID: ','',NEW.id_reserva), NOW());
END; //
DELIMITER ;
INSERT INTO reserva (id_reserva, id_cliente, fecha_reserva, estado, total) VALUES ('6', '6', '2025-04-05', 'Pendiente', '1500');
SELECT * FROM log_eventos ORDER BY fecha_evento ASC;


DELIMITER //
CREATE TRIGGER TGR_DELETE_HABITACIONES
BEFORE DELETE ON habitacion
FOR EACH ROW
BEGIN
	INSERT INTO log_eventos (evento, descripcion, fecha_evento)
    VALUES('DELETE', CONCAT('Se elimino la habitacion con ID: ','',OLD.id_habitacion), NOW());
END; //
DELIMITER ;

DELETE FROM habitacion WHERE id_habitacion = 5;
SELECT * FROM log_eventos ORDER BY fecha_evento ASC;

DELIMITER //
CREATE TRIGGER TRG_INSERT_SERVICIOS
AFTER INSERT ON servicio
FOR EACH ROW
BEGIN
	INSERT INTO log_eventos (evento, descripcion, fecha_evento) 
    VALUES ('INSERT',concat('Se inserto el servicio ID: ', NEW.id_servicio, ''), NOW());
END; //
DELIMITER ;

INSERT INTO servicio (id_servicio, nombre, descripcion)
VALUES (6, 'Seguridad', 'Servicio de seguridad constante en el hotel');
SELECT * FROM log_eventos ORDER BY fecha_evento ASC;

DELIMITER //
CREATE TRIGGER TGR_UPDATE_DESTINO
AFTER UPDATE ON destino
FOR EACH ROW
BEGIN
	INSERT INTO log_eventos (evento, descripcion, fecha_evento)
    VALUES ('UPDATE', CONCAT('Se actualizo el destino con ID: ','',NEW.id_destino), now());
END; //
DELIMITER ;

UPDATE destino SET clima = 'Caliente' WHERE (id_destino = '1');
SELECT * FROM log_eventos ORDER BY fecha_evento ASC;

DELIMITER //
CREATE TRIGGER TGR_DELETE_HOTEL
BEFORE DELETE ON hotel
FOR EACH ROW
BEGIN
	INSERT INTO log_eventos (evento, descripcion, fecha_evento)
    VALUES('DELETE', CONCAT('Se elimino el hotel con ID: ','',OLD.id_hotel), NOW());
END; //
DELIMITER ;

DELETE FROM hotel WHERE id_hotel = 5;
SELECT * FROM log_eventos ORDER BY fecha_evento ASC;

DELIMITER //
CREATE PROCEDURE list_clientes_pais(IN pais_cliente VARCHAR(50))
BEGIN
	SELECT id_cliente, nombre, apellido
    FROM cliente
    WHERE pais = pais_cliente;
END; //
DELIMITER ;

call list_clientes_pais('Colombia');

DELIMITER //
CREATE PROCEDURE insert_hoteles(
	IN hotel_id int,
    IN nombre_hotel varchar(50),
    IN estrellas_hotel INT,
    IN direccion_hotel varchar(60),
    IN ciudad_hotel VARCHAR(50),
    IN pais_hotel VARCHAR(50),
    IN desc_hotel text)
BEGIN
	INSERT INTO hotel (id_hotel,nombre,estrellas,direccion,ciudad,pais,descripcion)
    VALUES(hotel_id,nombre_hotel,estrellas_hotel,direccion_hotel,ciudad_hotel,pais_hotel,desc_hotel);
END; //
DELIMITER ;
call insert_hoteles(5,'Hotel Marriot',4,'Cra 1. 7 de agosto','Bogota','Colombia','Hotel de lujo');
select * from hotel;
describe viaje;

DELIMITER //
CREATE PROCEDURE update_date_viaje(IN viaje_id int, IN salida_fecha date, IN regreso_fecha date)
BEGIN
	UPDATE viaje SET fecha_salida = salida_fecha, fecha_regreso = regreso_fecha
    WHERE id_viaje = viaje_id;
END; //
DELIMITER ;

call update_date_viaje(1,'2025-07-10', '2025-07-20');
SELECT * FROM VIAJE;

DELIMITER //
CREATE PROCEDURE delete_habitaciones_hotel(IN hab_id int )
BEGIN
	DELETE FROM habitacion WHERE id_habitacion = hab_id;
END; //
DELIMITER ;

call delete_habitaciones_hotel(1);
SELECT * FROM habitacion;

DELIMITER //
CREATE PROCEDURE promedio_precio_viaje_pais(IN pais_destino VARCHAR(50))
BEGIN
    SELECT AVG(precio) AS promedio_precio
    FROM viaje v
    JOIN destino d ON v.id_destino = d.id_destino
    WHERE d.pais = pais_destino;
END //
DELIMITER ;
CALL promedio_precio_viaje_pais('Perú');

DELIMITER //
CREATE PROCEDURE buscar_hoteles_por_capacidad(IN capacidad_input INT)
BEGIN
    IF EXISTS (
        SELECT 1 FROM habitacion WHERE capacidad = capacidad_input
    ) THEN
        SELECT h.nombre, h.direccion, h.ciudad, h.pais
        FROM hotel h
        JOIN habitacion ha ON h.id_hotel = ha.id_hotel
        WHERE ha.capacidad = capacidad_input;
    ELSE
        SELECT 'No existen hoteles con esa capacidad' AS mensaje;
    END IF;
END //
DELIMITER ;

select * from cliente;

CALL buscar_hoteles_por_capacidad(5);

START TRANSACTION;
INSERT INTO destino (id_destino, nombre, descripcion, pais, ciudad, clima, atracciones)
VALUES (7, 'Monteverde', 'Bosque nuboso costarricense', 'Costa Rica', 'Monteverde', 'Húmedo', 'Senderismo, aves, puentes colgantes');
ROLLBACK;

START TRANSACTION;
INSERT INTO cliente (id_cliente, nombre, apellido, telefono, email, direccion, ciudad, pais)
VALUES (7, 'Luis', 'Martínez', '3123456789', 'luis@email.com', 'Calle 90', 'Medellín', 'Colombia');
COMMIT;

SELECT * FROM cliente;
select * from destino;


START TRANSACTION;
UPDATE viaje
SET precio = 1450.00
WHERE id_viaje = 1;
COMMIT;

START TRANSACTION;
UPDATE hotel
SET nombre = 'Hotel Ficticio'
WHERE id_hotel = 1;
ROLLBACK;

select * from hotel;

START TRANSACTION;
SAVEPOINT antes_de_borrar;
DELETE FROM pago WHERE id_pago = 1;
ROLLBACK TO antes_de_borrar;
