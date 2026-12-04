CREATE DATABASE IF NOT EXISTS vuelos_3fn;
USE vuelos_3fn;

CREATE TABLE Avion (
    matricula VARCHAR(20) PRIMARY KEY,
    modelo VARCHAR(80) NOT NULL,
    fabricante VARCHAR(80),
    capacidad_maxima INT NOT NULL,
    autonomia_vuelo INT
);

CREATE TABLE Vuelo (
    id_vuelo INT AUTO_INCREMENT PRIMARY KEY,
    codigo_vuelo VARCHAR(20) NOT NULL,
    fecha_operacion DATE NOT NULL,
    ciudad_origen VARCHAR(80) NOT NULL,
    ciudad_destino VARCHAR(80) NOT NULL,
    Horario_salida TIME,
    Horario_llegada TIME,
    matricula VARCHAR(20) NOT NULL,
    CONSTRAINT fk_vuelo_avion
        FOREIGN KEY (matricula) REFERENCES Avion(matricula)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Empleado (
    numero_empleado INT PRIMARY KEY,
    DNI VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(80) NOT NULL,
    Apellido VARCHAR(80) NOT NULL,
    fecha_ingreso DATE,
    categoria_profesional VARCHAR(60)
);

CREATE TABLE Pasajero (
    Dni_pasajero VARCHAR(20) PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL,
    Apellido VARCHAR(80) NOT NULL,
    correo VARCHAR(120) UNIQUE,
    telefono VARCHAR(30)
);

CREATE TABLE Tripulacion_Vuelo (
    id_vuelo INT NOT NULL,
    numero_empleado INT NOT NULL,
    rol_en_vuelo VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_vuelo, numero_empleado),
    CONSTRAINT fk_tripulacion_vuelo
        FOREIGN KEY (id_vuelo) REFERENCES Vuelo(id_vuelo)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_tripulacion_empleado
        FOREIGN KEY (numero_empleado) REFERENCES Empleado(numero_empleado)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Reserva (
    id_reserva INT AUTO_INCREMENT PRIMARY KEY,
    Dni_pasajero VARCHAR(20) NOT NULL,
    id_vuelo INT NOT NULL,
    numero_asiento VARCHAR(10) NOT NULL,
    fecha_reserva DATE NOT NULL,
    CONSTRAINT fk_reserva_pasajero
        FOREIGN KEY (Dni_pasajero) REFERENCES Pasajero(Dni_pasajero)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_reserva_vuelo
        FOREIGN KEY (id_vuelo) REFERENCES Vuelo(id_vuelo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO Avion (matricula, modelo, fabricante, capacidad_maxima, autonomia_vuelo) VALUES
    ('LB-ABC', 'Boeing 737-800', 'Boeing', 189, 5400),
    ('LV-DEF', 'Airbus A320', 'Airbus', 180, 6100);

INSERT INTO Vuelo (
    id_vuelo, codigo_vuelo, fecha_operacion, ciudad_origen, ciudad_destino,
    Horario_salida, Horario_llegada, matricula
) VALUES
    (1, 'AR101', '2026-12-01', 'Mendoza', 'Buenos Aires', '08:00:00', '09:45:00', 'LB-ABC'),
    (2, 'AR102', '2026-12-01', 'Buenos Aires', 'Córdoba', '11:30:00', '12:50:00', 'LV-DEF'),
    (3, 'AR205', '2026-12-05', 'Mendoza', 'Salta', '14:15:00', '16:20:00', 'LB-ABC');

INSERT INTO Empleado (numero_empleado, DNI, nombre, Apellido, fecha_ingreso, categoria_profesional) VALUES
    (1001, '20111222', 'Martín', 'Sosa', '2019-03-10', 'Comandante'),
    (1002, '28333444', 'Carla', 'Ríos', '2021-07-01', 'Copiloto'),
    (1003, '33555666', 'Lucía', 'Paz', '2023-02-15', 'Auxiliar');

INSERT INTO Pasajero (Dni_pasajero, nombre, Apellido, correo, telefono) VALUES
    ('21343567', 'Carlos', 'Méndez', 'carlos.mendez@mail.com', '261-4001101'),
    ('25415789', 'Sofía', 'Vera', 'sofia.vera@mail.com', '261-4001102'),
    ('11254687', 'Diego', 'Luna', NULL, '351-4001103');

INSERT INTO Tripulacion_Vuelo (id_vuelo, numero_empleado, rol_en_vuelo) VALUES
    (1, 1001, 'Comandante'),
    (1, 1002, 'Copiloto'),
    (1, 1003, 'Auxiliar'),
    (2, 1001, 'Comandante');

INSERT INTO Reserva (id_reserva, Dni_pasajero, id_vuelo, numero_asiento, fecha_reserva) VALUES
    (1, '21343567', 1, '10A', '2026-11-20'),
    (2, '25415789', 1, '10B', '2026-11-21'),
    (3, '11254687', 2, '5A', '2026-11-22');

SELECT * FROM Avion;

SELECT
    codigo_vuelo AS vuelo,
    ciudad_origen AS origen,
    ciudad_destino AS destino,
    fecha_operacion
FROM Vuelo;

SELECT DISTINCT ciudad_destino
FROM Vuelo;

SELECT codigo_vuelo, ciudad_origen, ciudad_destino, Horario_salida
FROM Vuelo
WHERE ciudad_origen = 'Mendoza' AND fecha_operacion >= '2026-12-01';

SELECT Dni_pasajero, nombre, Apellido, correo
FROM Pasajero
WHERE correo LIKE '%@mail.com';

SELECT Dni_pasajero, nombre, Apellido
FROM Pasajero
WHERE correo IS NULL;

SELECT id_reserva, id_vuelo, Dni_pasajero, numero_asiento, fecha_reserva
FROM Reserva
ORDER BY fecha_reserva DESC, numero_asiento ASC;

SELECT matricula, modelo, capacidad_maxima
FROM Avion
ORDER BY capacidad_maxima DESC, matricula ASC;

UPDATE Reserva
SET numero_asiento = '12A'
WHERE id_reserva = 1;

UPDATE Pasajero
SET correo = 'diego.luna@mail.com'
WHERE Dni_pasajero = '11254687';

DELETE FROM Tripulacion_Vuelo
WHERE id_vuelo = 2 AND numero_empleado = 1001;

DELETE FROM Reserva
WHERE id_reserva = 3;


