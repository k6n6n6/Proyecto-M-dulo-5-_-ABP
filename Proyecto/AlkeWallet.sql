/*
Proyecto Alke Wallet
Proyecto Módulo 5 ABP
Autor: [Fabian Lucero]
Fecha: [26.02.2026]
Descripción: Este proyecto corresponde al diseño e implementación de una base de datos relacional para Alke Wallet.
Una billetera digital que permite gestionar usuarios, monedas y transacciones financieras.
*/
-- =====================================
-- 1. CREACIÓN DE BASE DE DATOS
-- =====================================

DROP DATABASE IF EXISTS AlkeWallet; -- si existe la BD, la elimina antes de empezar a crearla
CREATE DATABASE AlkeWallet; -- crea la base de datos
USE AlkeWallet; -- selecciona la base de datos para trabajar en ella


-- =====================================
-- 2. CREACIÓN DE TABLAS
-- =====================================

CREATE TABLE moneda ( -- tabla para almacenar las monedas disponibles
    currency_id INT AUTO_INCREMENT PRIMARY KEY, -- clave primaria con auto incremento
    currency_name VARCHAR(50) NOT NULL, -- nombre de la moneda, no puede ser nulo
    currency_symbol VARCHAR(10) NOT NULL -- símbolo de la moneda, no puede ser nulo
) ENGINE=InnoDB; -- se especifica el motor de almacenamiento InnoDB para soportar transacciones y claves foráneas

CREATE TABLE usuario ( -- tabla para almacenar los usuarios de la aplicación
    user_id INT AUTO_INCREMENT PRIMARY KEY, -- clave primaria con auto incremento
    nombre VARCHAR(100) NOT NULL, -- nombre del usuario, no puede ser nulo
    correo VARCHAR(100) UNIQUE NOT NULL, -- correo electrónico del usuario, debe ser único y no puede ser nulo
    contrasenna VARCHAR(100) NOT NULL, -- contraseña del usuario, no puede ser nulo
    saldo DECIMAL(12,2) NOT NULL DEFAULT 0, -- saldo del usuario, no puede ser nulo y tiene un valor por defecto de 0
    currency_id INT NOT NULL, -- clave foránea que referencia a la tabla moneda, no puede ser nulo
    FOREIGN KEY (currency_id) REFERENCES moneda(currency_id) -- se establece la relación entre usuario y moneda
) ENGINE=InnoDB; -- se especifica el motor de almacenamiento InnoDB para soportar transacciones y claves foráneas

CREATE TABLE transaccion ( -- tabla para almacenar las transacciones realizadas entre usuarios
    transaction_id INT AUTO_INCREMENT PRIMARY KEY, -- clave primaria con auto incremento
    sender_user_id INT NOT NULL, -- clave foránea que referencia al usuario emisor, no puede ser nulo
    receiver_user_id INT NOT NULL, -- clave foránea que referencia al usuario receptor, no puede ser nulo
    currency_id INT NOT NULL, -- clave foránea que referencia a la moneda utilizada en la transacción, no puede ser nulo
    importe DECIMAL(12,2) NOT NULL, -- importe de la transacción, no puede ser nulo
    transaction_date DATETIME DEFAULT CURRENT_TIMESTAMP, -- fecha y hora de la transacción, se establece un valor por defecto con la fecha y hora actual
    CONSTRAINT chk_importe_positivo CHECK (importe > 0), -- restricción para asegurar que el importe sea positivo
    FOREIGN KEY (sender_user_id) REFERENCES usuario(user_id), -- se establece la relación entre transacción y usuario emisor
    FOREIGN KEY (receiver_user_id) REFERENCES usuario(user_id), -- se establece la relación entre transacción y usuario receptor
    FOREIGN KEY (currency_id) REFERENCES moneda(currency_id) -- se establece la relación entre transacción y moneda
) ENGINE=InnoDB; -- se especifica el motor de almacenamiento InnoDB para soportar transacciones y claves foráneas


-- =====================================
-- 3. ÍNDICES
-- =====================================

CREATE INDEX idx_transaccion_sender_fecha -- índice para optimizar consultas por usuario emisor y fecha de transacción
ON transaccion(sender_user_id, transaction_date); -- se crea un índice compuesto que incluye el sender_user_id y la transaction_date para mejorar el rendimiento de las consultas que filtran por estas columnas

CREATE INDEX idx_transaccion_receiver_fecha -- índice para optimizar consultas por usuario receptor y fecha de transacción
ON transaccion(receiver_user_id, transaction_date); -- se crea un índice compuesto que incluye el receiver_user_id y la transaction_date para mejorar el rendimiento de las consultas que filtran por estas columnas


-- =====================================
-- 4. INSERT DE DATOS
-- =====================================

INSERT INTO moneda (currency_name, currency_symbol) VALUES -- se insertan las monedas disponibles en la aplicación
('Peso Chileno', 'CLP'), -- moneda local de Chile, con símbolo CLP
('Dolar','USD'), -- moneda de EEUU dolar, con símbolo USD
('Euro','EUR'); -- moneda de la Unión Europea, con símbolo EUR

INSERT INTO usuario (nombre, correo, contrasenna, saldo, currency_id) VALUES -- se insertan los usuarios de la aplicación con su nombre, correo, contraseña, saldo inicial y la moneda que utilizan
('knn', 'knn@knn.com', '1223334444', 666666, 3), -- usuario administrador con un saldo inicial alto y utilizando euros 
('Susa Nita', 'sunita@knn.com', 'abbcccdddd', 1000, 2), -- usuario con saldo inicial de 1000 y utilizando dólares
('Anacleto Ninja', 'anacleto@knn.com', 'shuriken123', 75000, 1), -- usuario con saldo inicial de 75000 y utilizando pesos chilenos
('Lola Mento', 'lola@knn.com', 'mentebrillante', 3200, 2),
('Benito Camelo', 'benito@knn.com', 'NoEsBroma', 150000, 1),
('Elsa Pato', 'elsa@knn.com', 'cuackcuack', 980.50, 3),
('Armando Bronca', 'armando@knn.com', 'tranqui123', 5400, 2),
('Alan Brito', 'albi@knn.com', 'dePuas444', 1200.75, 3),
('Soyla Destructor', 'soyla@knn.com', 'boom123', 7500, 1),
('Margarita Cosmica', 'margarita@knn.com', 'galaxy', 32000, 2),
('Kevin CryptoBroker', 'criptokev@knn.com', 'miPrimerLamboBroh', 999999, 3),
('Filo Mena', 'flima@knn.com', 'yKheMiray', 150, 2);

INSERT INTO transaccion (sender_user_id, receiver_user_id, currency_id, importe) VALUES -- se insertan transacciones entre los usuarios, indicando el usuario emisor, el usuario receptor, la moneda utilizada y el
(3, 5, 1, 12000), -- Anacleto Ninja envía 12000 pesos chilenos a Benito Camelo
(5, 9, 1, 35000), -- Benito Camelo envía 35000 pesos chilenos a Soyla Destructor
(9, 3, 1, 5000), -- Soyla Destructor envía 5000 pesos chilenos a Anacleto Ninja
(3, 1, 1, 15000),
(5, 2, 1, 8000),
(9, 10, 1, 22000),
(3, 11, 1, 18000),
(5, 4, 1, 27000),
(9, 6, 1, 9500),
(3, 8, 1, 40000),
(2, 4, 2, 200),
(4, 7, 2, 150),
(7, 10, 2, 300),
(10, 12, 2, 120),
(12, 2, 2, 75),
(2, 6, 2, 410),
(4, 11, 2, 95),
(7, 1, 2, 260),
(10, 3, 2, 180),
(12, 5, 2, 60),
(1, 6, 3, 90),
(6, 8, 3, 120),
(8, 11, 3, 60),
(11, 1, 3, 200),
(1, 3, 3, 75),
(6, 5, 3, 110),
(8, 2, 3, 45),
(11, 7, 3, 140),
(1, 10, 3, 300),
(8, 9, 3, 80);


-- =====================================
-- 5. CONSULTAS
-- =====================================

SELECT * FROM usuario; -- muestra todos los registros de la tabla usuario, incluyendo su información personal, saldo y moneda asociada

SELECT * FROM moneda; -- muestra todos los registros de la tabla moneda, incluyendo el nombre y símbolo de cada moneda disponible en la aplicación

SELECT * FROM transaccion; -- muestra todos los registros de la tabla transaccion, incluyendo el usuario emisor, el usuario receptor, la moneda utilizada, el importe y la fecha de cada transacción realizada en la aplicación


SELECT -- muestra el nombre del usuario, el nombre de la moneda y su símbolo para un usuario específico, utilizando una consulta con JOIN para relacionar las tablas usuario y moneda|
    u.nombre,
    m.currency_name,
    m.currency_symbol
FROM usuario u
INNER JOIN moneda m ON u.currency_id = m.currency_id
WHERE u.user_id = 1;


SELECT -- muestra toda la información del usuario, incluyendo su nombre, correo, saldo y la moneda que utiliza, utilizando una consulta con JOIN para relacionar las tablas usuario y moneda
    u.user_id,
    u.nombre,
    u.correo,
    u.saldo,
    m.currency_name,
    m.currency_symbol
FROM usuario u
INNER JOIN moneda m ON u.currency_id = m.currency_id
WHERE u.user_id = 1;


SELECT -- muestra toda la información de las transacciones realizadas, incluyendo el nombre del usuario emisor, el nombre del usuario receptor, el importe, la moneda utilizada
    t.transaction_id,
    u1.nombre AS emisor,
    u2.nombre AS receptor,
    t.importe,
    m.currency_symbol,
    t.transaction_date
FROM transaccion t
INNER JOIN usuario u1 ON t.sender_user_id = u1.user_id
INNER JOIN usuario u2 ON t.receiver_user_id = u2.user_id
INNER JOIN moneda m ON t.currency_id = m.currency_id;


SELECT -- muestra toda la información de las transacciones realizadas por un usuario específico, incluyendo el nombre del usuario emisor, el nombre del usuario receptor, el importe, la moneda utilizada
    t.transaction_id,
    u1.nombre AS emisor,
    u2.nombre AS receptor,
    t.importe,
    m.currency_symbol,
    t.transaction_date
FROM transaccion t
INNER JOIN usuario u1 ON t.sender_user_id = u1.user_id
INNER JOIN usuario u2 ON t.receiver_user_id = u2.user_id
INNER JOIN moneda m ON t.currency_id = m.currency_id
WHERE t.sender_user_id = 1;


-- =====================================
-- 6. UPDATE Y DELETE
-- =====================================

SELECT * FROM usuario -- muestra toda la información del usuario con user_id 12 antes de realizar las actualizaciones
WHERE user_id = 12;

UPDATE usuario -- actualiza el correo electrónico del usuario con user_id 12, estableciendo un nuevo valor para la columna correo
SET correo = 'filoma@knn.com'
WHERE user_id = 12;

SELECT * FROM usuario -- muestra toda la información del usuario con user_id 12 después de actualizar su correo electrónico para verificar que el cambio se ha realizado correctamente
WHERE user_id = 12;

SELECT * FROM transaccion -- muestra toda la información de la transacción con transaction_id 4 antes de realizar las actualizaciones
WHERE transaction_id = 4;

DELETE FROM transaccion -- elimina la transacción con transaction_id 4 de la tabla transaccion, eliminando así el registro de esa transacción específica
WHERE transaction_id = 4;

SELECT * FROM transaccion -- muestra toda la información de la transacción con transaction_id 4 después de eliminarla para verificar que el registro ha sido eliminado correctamente
WHERE transaction_id = 4;


-- =====================================
-- 7. TRANSACCIÓN EXITOSA
-- =====================================

SELECT saldo FROM usuario WHERE user_id = 1; -- muestra el saldo del usuario con user_id 1 antes de realizar la transacción para verificar el saldo inicial
START TRANSACTION; -- inicia una nueva transacción, lo que permite agrupar varias operaciones en una sola unidad de trabajo que se puede confirmar o revertir según sea necesario

UPDATE usuario -- actualiza el saldo del usuario con user_id 1, restando 10000 de su saldo actual, pero solo si su saldo es mayor o igual a 10000 para evitar que el saldo quede negativo
SET saldo = saldo - 10000
WHERE user_id = 1
AND saldo >= 10000;

UPDATE usuario -- actualiza el saldo del usuario con user_id 2, sumando 10000 a su saldo actual, para reflejar la recepción de los fondos transferidos por el usuario con user_id 1
SET saldo = saldo + 10000
WHERE user_id = 2;

INSERT INTO transaccion (sender_user_id, receiver_user_id, currency_id, importe) VALUES -- inserta un nuevo registro en la tabla transaccion para registrar la transferencia de fondos entre el usuario con user_id 1 y el usuario con user_id 2, indicando
(1, 2, 3, 10000);

COMMIT; -- confirma la transacción, haciendo permanentes los cambios realizados en las tablas usuario y transaccion
SELECT saldo FROM usuario WHERE user_id = 1; -- muestra el saldo del usuario con user_id 1 después de realizar la transacción para verificar que el saldo se ha actualizado correctamente, reflejando la transferencia de fondos realizada


-- =====================================
-- 8. TRANSACCIÓN FALLIDA (ROLLBACK)
-- =====================================

SELECT saldo FROM usuario WHERE user_id = 1; -- muestra el saldo del usuario con user_id 1 antes de intentar realizar la transacción para verificar el saldo inicial
START TRANSACTION; -- inicia una nueva transacción, lo que permite agrupar varias operaciones en una sola unidad de trabajo que se puede confirmar o revertir según sea necesario

UPDATE usuario -- intenta actualizar el saldo del usuario con user_id 1, restando 5000 de su saldo actual, pero sin verificar si el saldo es suficiente para realizar la transacción, lo que podría resultar en un saldo negativo si el usuario no tiene suficientes fondos
SET saldo = saldo - 5000
WHERE user_id = 1;

INSERT INTO transaccion (sender_user_id, receiver_user_id, currency_id, importe) VALUES -- intenta insertar un nuevo registro en la tabla transaccion para registrar la transferencia de fondos entre el usuario con user_id 1 y el usuario con user_id 999, pero dado que el usuario con user_id 999 no existe en la tabla usuario, esta operación fallará debido a la restricción de clave foránea establecida en la tabla transaccion
(1, 999, 3, 5000);

ROLLBACK; -- revierte la transacción, deshaciendo cualquier cambio realizado en las tablas usuario y transaccion durante esta transacción, lo que garantiza que el saldo del usuario con user_id 1 no se vea afectado por la operación fallida
SELECT saldo FROM usuario WHERE user_id = 1; -- muestra el saldo del usuario con user_id 1 después de intentar realizar la transacción fallida para verificar que el saldo no ha cambiado, confirmando que el rollback ha funcionado correctamente y que el saldo se mantiene sin cambios a pesar


-- =====================================
-- 9. VERIFICACIÓN DE ÍNDICES
-- =====================================

SHOW INDEX FROM transaccion; -- muestra información sobre los índices creados en la tabla transaccion, incluyendo el nombre del índice, las columnas que lo componen y el tipo de índice, lo que permite verificar que los índices idx_transaccion_sender_fecha y idx_transaccion_receiver_fecha han sido creados correctamente para optimizar las consultas por usuario emisor, usuario receptor y fecha de transacción