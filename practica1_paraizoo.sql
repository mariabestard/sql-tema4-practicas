-- =====================================================================
-- Tema 4 · Práctica 1 · SQL básico (DDL / DML)
-- Caso: registro de animales del zoológico "ParaiZoo"
-- Dialecto: MySQL
-- =====================================================================

-- Preparación de la base de datos (como superusuario)
CREATE DATABASE IF NOT EXISTS paraizoo;
USE paraizoo;

-- ---------------------------------------------------------------------
-- EJERCICIO 1
-- Tabla ParaiZooHuesped para registrar los animales que llegan al zoo.
-- ---------------------------------------------------------------------
CREATE TABLE ParaiZooHuesped (
    id                  INT AUTO_INCREMENT PRIMARY KEY,
    animal              VARCHAR(50)   NOT NULL,          -- caballo, conejo, hipopótamo...
    nombre              VARCHAR(50)   NOT NULL,
    sexo                VARCHAR(6)    NOT NULL,          -- 'Macho' / 'Hembra'
    fecha_nacimiento    DATE,                            -- NULL si se desconoce
    especie             VARCHAR(10)   NOT NULL,          -- 'Carnívoro' / 'Herbívoro'
    fecha_incorporacion DATE          NOT NULL,
    comida_diaria_kg    DECIMAL(6,3)  NOT NULL,          -- kilos de comida al día
    jaula               INT           NOT NULL,
    peso_llegada_kg     DECIMAL(7,2)  NOT NULL,          -- peso al llegar a ParaiZoo
    CONSTRAINT chk_sexo    CHECK (sexo IN ('Macho', 'Hembra')),
    CONSTRAINT chk_especie CHECK (especie IN ('Carnívoro', 'Herbívoro'))
);

-- ---------------------------------------------------------------------
-- EJERCICIO 2
-- Parches: conejo macho (castrado), donado el 13/09/2019.
-- Cumplía 2 años 7 días después -> nació el 20/09/2017.
-- 250 g de zanahoria al día = 0,25 kg. Pesa 1,5 kg. Jaula 24.
-- ---------------------------------------------------------------------
INSERT INTO ParaiZooHuesped
    (animal, nombre, sexo, fecha_nacimiento, especie,
     fecha_incorporacion, comida_diaria_kg, jaula, peso_llegada_kg)
VALUES
    ('Conejo', 'Parches', 'Macho', '2017-09-20', 'Herbívoro',
     '2019-09-13', 0.25, 24, 1.5);

-- ---------------------------------------------------------------------
-- EJERCICIO 3
-- Spirit (caballo) y Perla (pava), llegan el 02/10/2019.
-- Spirit: nace 07/08/2009, 230 kg, jaula 15, 3 kg de heno al día.
-- Perla:  nace 21/09/2018,  42 kg, jaula 23, 500 g de maíz al día.
-- Ambos se registran como herbívoros por la dieta asignada.
-- ---------------------------------------------------------------------
INSERT INTO ParaiZooHuesped
    (animal, nombre, sexo, fecha_nacimiento, especie,
     fecha_incorporacion, comida_diaria_kg, jaula, peso_llegada_kg)
VALUES
    ('Caballo', 'Spirit', 'Macho',  '2009-08-07', 'Herbívoro', '2019-10-02', 3.0, 15, 230),
    ('Pavo',    'Perla',  'Hembra', '2018-09-21', 'Herbívoro', '2019-10-02', 0.5, 23,  42);

-- ---------------------------------------------------------------------
-- EJERCICIO 4
-- Fresa: tigresa rescatada, llega el 20/11/2019. Edad desconocida
-- (fecha de nacimiento NULL). 42 kg, jaula 31, 4 kg de carne al día.
-- ---------------------------------------------------------------------
INSERT INTO ParaiZooHuesped
    (animal, nombre, sexo, fecha_nacimiento, especie,
     fecha_incorporacion, comida_diaria_kg, jaula, peso_llegada_kg)
VALUES
    ('Tigre', 'Fresa', 'Hembra', NULL, 'Carnívoro', '2019-11-20', 4.0, 31, 42);

-- ---------------------------------------------------------------------
-- EJERCICIO 5
-- Nilo: cocodrilo macho, llega el 12/12/2019. Edad desconocida.
-- 44 kg, jaula 47, 5 kg de carne al día.
-- ---------------------------------------------------------------------
INSERT INTO ParaiZooHuesped
    (animal, nombre, sexo, fecha_nacimiento, especie,
     fecha_incorporacion, comida_diaria_kg, jaula, peso_llegada_kg)
VALUES
    ('Cocodrilo', 'Nilo', 'Macho', NULL, 'Carnívoro', '2019-12-12', 5.0, 47, 44);

-- Comprobación
SELECT * FROM ParaiZooHuesped;
