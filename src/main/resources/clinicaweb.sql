-- =====================================================
-- SISTEMA DE CITAS MÉDICAS
-- Base de datos: clinicaweb
-- Tablas: Pacientes, Médicos, Citas
-- =====================================================

-- Borra la BD si existe
DROP DATABASE IF EXISTS clinicaweb;

-- Crea la base de datos
CREATE DATABASE clinicaweb;

-- Activa la base de datos
USE clinicaweb;

-- =====================================================
-- TABLA: tb_pacientes
-- Descripción: Pacientes registrados en la clínica
-- =====================================================
CREATE TABLE tb_pacientes(
    id_paciente INT AUTO_INCREMENT,
    nombres VARCHAR(100) NOT NULL,
    dni CHAR(8) NOT NULL UNIQUE,
    telefono VARCHAR(15),
    PRIMARY KEY (id_paciente)
);

-- =====================================================
-- TABLA: tb_medicos
-- Descripción: Médicos de la clínica
-- =====================================================
CREATE TABLE tb_medicos(
    id_medico INT AUTO_INCREMENT,
    nombres VARCHAR(100) NOT NULL,
    especialidad VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_medico)
);

-- =====================================================
-- TABLA: tb_citas
-- Descripción: Citas médicas programadas
-- =====================================================
CREATE TABLE tb_citas(
    id_cita INT AUTO_INCREMENT,
    fecha DATE NOT NULL,
    costo DECIMAL(8,2) NOT NULL,
    id_paciente INT NOT NULL,
    id_medico INT NOT NULL,
    PRIMARY KEY (id_cita),
    CONSTRAINT fk_paciente FOREIGN KEY (id_paciente) REFERENCES tb_pacientes(id_paciente),
    CONSTRAINT fk_medico FOREIGN KEY (id_medico) REFERENCES tb_medicos(id_medico)
);

-- =====================================================
-- INSERTS - DATOS DE PRUEBA
-- =====================================================

-- Pacientes
INSERT INTO tb_pacientes VALUES (NULL, 'Juan Carlos Pérez García', '12345678', '987654321');
INSERT INTO tb_pacientes VALUES (NULL, 'María Elena Rodríguez López', '87654321', '912345678');
INSERT INTO tb_pacientes VALUES (NULL, 'Carlos Alberto Fernández', '45678912', '923456789');
INSERT INTO tb_pacientes VALUES (NULL, 'Ana Lucía Torres Silva', '78912345', '934567890');
INSERT INTO tb_pacientes VALUES (NULL, 'Roberto José Sánchez', '65432198', '945678901');
INSERT INTO tb_pacientes VALUES (NULL, 'Patricia Isabel Morales', '32165498', '956789012');
INSERT INTO tb_pacientes VALUES (NULL, 'Luis Fernando Castro', '98765432', '967890123');
INSERT INTO tb_pacientes VALUES (NULL, 'Carmen Rosa Gutiérrez', '11223344', '978901234');
INSERT INTO tb_pacientes VALUES (NULL, 'Pedro Antonio Vargas', '22334455', '989012345');
INSERT INTO tb_pacientes VALUES (NULL, 'Sofía Alejandra Ramos', '33445566', '990123456');

-- Médicos
INSERT INTO tb_medicos VALUES (NULL, 'Dr. Miguel Ángel Soto Ramírez', 'Cardiología');
INSERT INTO tb_medicos VALUES (NULL, 'Dra. Laura Patricia Mendoza', 'Pediatría');
INSERT INTO tb_medicos VALUES (NULL, 'Dr. Fernando José Castillo', 'Traumatología');
INSERT INTO tb_medicos VALUES (NULL, 'Dra. Gabriela María Flores', 'Dermatología');
INSERT INTO tb_medicos VALUES (NULL, 'Dr. Ricardo Alberto Ruiz', 'Neurología');
INSERT INTO tb_medicos VALUES (NULL, 'Dra. Carolina Isabel Vega', 'Ginecología');
INSERT INTO tb_medicos VALUES (NULL, 'Dr. Andrés Manuel Torres', 'Oftalmología');
INSERT INTO tb_medicos VALUES (NULL, 'Dra. Valeria Susana Ortiz', 'Medicina General');

-- Citas (relacionando pacientes con médicos)
INSERT INTO tb_citas VALUES (NULL, '2025-02-10', 150.00, 1, 1);  -- Juan con Dr. Soto (Cardiología)
INSERT INTO tb_citas VALUES (NULL, '2025-02-11', 120.00, 2, 2);  -- María con Dra. Mendoza (Pediatría)
INSERT INTO tb_citas VALUES (NULL, '2025-02-12', 180.00, 3, 3);  -- Carlos con Dr. Castillo (Traumatología)
INSERT INTO tb_citas VALUES (NULL, '2025-02-13', 100.00, 4, 4);  -- Ana con Dra. Flores (Dermatología)
INSERT INTO tb_citas VALUES (NULL, '2025-02-14', 200.00, 5, 5);  -- Roberto con Dr. Ruiz (Neurología)
INSERT INTO tb_citas VALUES (NULL, '2025-02-15', 150.00, 6, 6);  -- Patricia con Dra. Vega (Ginecología)
INSERT INTO tb_citas VALUES (NULL, '2025-02-16', 130.00, 7, 7);  -- Luis con Dr. Torres (Oftalmología)
INSERT INTO tb_citas VALUES (NULL, '2025-02-17', 80.00, 8, 8);   -- Carmen con Dra. Ortiz (Medicina General)
INSERT INTO tb_citas VALUES (NULL, '2025-02-18', 150.00, 9, 1);  -- Pedro con Dr. Soto (Cardiología)
INSERT INTO tb_citas VALUES (NULL, '2025-02-19', 120.00, 10, 2); -- Sofía con Dra. Mendoza (Pediatría)
INSERT INTO tb_citas VALUES (NULL, '2025-02-20', 100.00, 1, 4);  -- Juan con Dra. Flores (Dermatología)
INSERT INTO tb_citas VALUES (NULL, '2025-02-21', 180.00, 2, 3);  -- María con Dr. Castillo (Traumatología)
INSERT INTO tb_citas VALUES (NULL, '2025-02-22', 80.00, 3, 8);   -- Carlos con Dra. Ortiz (Medicina General)
INSERT INTO tb_citas VALUES (NULL, '2025-02-23', 150.00, 4, 1);  -- Ana con Dr. Soto (Cardiología)
INSERT INTO tb_citas VALUES (NULL, '2025-02-24', 200.00, 5, 5);  -- Roberto con Dr. Ruiz (Neurología)

-- =====================================================
-- CONSULTAS ÚTILES
-- =====================================================

-- Ver todos los pacientes
SELECT * FROM tb_pacientes;

-- Ver todos los médicos
SELECT * FROM tb_medicos;

-- Ver todas las citas con información completa
SELECT 
    c.id_cita,
    c.fecha,
    c.costo,
    p.nombres AS nombre_paciente,
    p.dni,
    p.telefono,
    m.nombres AS nombre_medico,
    m.especialidad
FROM tb_citas c
INNER JOIN tb_pacientes p ON c.id_paciente = p.id_paciente
INNER JOIN tb_medicos m ON c.id_medico = m.id_medico
ORDER BY c.fecha;

-- Ver citas de un paciente específico (ejemplo: id_paciente = 1)
SELECT 
    c.fecha,
    c.costo,
    m.nombres AS medico,
    m.especialidad
FROM tb_citas c
INNER JOIN tb_medicos m ON c.id_medico = m.id_medico
WHERE c.id_paciente = 1
ORDER BY c.fecha;

-- Ver citas de un médico específico (ejemplo: id_medico = 1)
SELECT 
    c.fecha,
    c.costo,
    p.nombres AS paciente,
    p.telefono
FROM tb_citas c
INNER JOIN tb_pacientes p ON c.id_paciente = p.id_paciente
WHERE c.id_medico = 1
ORDER BY c.fecha;

-- Contar citas por especialidad
SELECT 
    m.especialidad,
    COUNT(*) AS total_citas,
    SUM(c.costo) AS ingreso_total
FROM tb_citas c
INNER JOIN tb_medicos m ON c.id_medico = m.id_medico
GROUP BY m.especialidad
ORDER BY total_citas DESC;

-- Ver citas de hoy
SELECT 
    c.id_cita,
    c.fecha,
    p.nombres AS paciente,
    m.nombres AS medico,
    m.especialidad,
    c.costo
FROM tb_citas c
INNER JOIN tb_pacientes p ON c.id_paciente = p.id_paciente
INNER JOIN tb_medicos m ON c.id_medico = m.id_medico
WHERE c.fecha = CURDATE();

-- Ver citas próximas (siguientes 7 días)
SELECT 
    c.id_cita,
    c.fecha,
    p.nombres AS paciente,
    p.telefono,
    m.nombres AS medico,
    m.especialidad,
    c.costo
FROM tb_citas c
INNER JOIN tb_pacientes p ON c.id_paciente = p.id_paciente
INNER JOIN tb_medicos m ON c.id_medico = m.id_medico
WHERE c.fecha BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 7 DAY)
ORDER BY c.fecha;

-- Pacientes con más citas
SELECT 
    p.nombres,
    p.dni,
    COUNT(*) AS total_citas,
    SUM(c.costo) AS total_gastado
FROM tb_citas c
INNER JOIN tb_pacientes p ON c.id_paciente = p.id_paciente
GROUP BY p.id_paciente, p.nombres, p.dni
ORDER BY total_citas DESC;

-- Médicos más solicitados
SELECT 
    m.nombres,
    m.especialidad,
    COUNT(*) AS total_citas,
    SUM(c.costo) AS ingresos_generados
FROM tb_citas c
INNER JOIN tb_medicos m ON c.id_medico = m.id_medico
GROUP BY m.id_medico, m.nombres, m.especialidad
ORDER BY total_citas DESC;