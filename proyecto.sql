-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 27, 2026 at 02:52 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `academico`
--
CREATE DATABASE IF NOT EXISTS `academico` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `academico`;

-- --------------------------------------------------------

--
-- Table structure for table `asignatura`
--

CREATE TABLE `asignatura` (
  `codigo_asignatura` varchar(10) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `creditos` int(11) NOT NULL CHECK (`creditos` between 1 and 10)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `asignatura`
--

INSERT INTO `asignatura` (`codigo_asignatura`, `nombre`, `creditos`) VALUES
('BA170', 'Humanidades I (Base)', 2),
('BA372', 'Humanidades II', 2),
('BU101', 'Deportes I', 1),
('CB1B3', 'Matemáticas Fundamentales', 3),
('CB223', 'Álgebra Lineal', 3),
('CB234', 'Física I', 4),
('CB242', 'Laboratorio de Física I', 2),
('CB2A3', 'Cálculo Diferencial', 3),
('CB334', 'Física II', 4),
('CB342', 'Laboratorio de Física II', 2),
('CB3A4', 'Cálculo Integral', 4),
('CB434', 'Física III', 4),
('CB442', 'Laboratorio de Física III', 2),
('CB4A3', 'Ecuaciones Diferenciales Ordinarias', 3),
('CB4A4', 'Cálculo Multivariado', 4),
('IS023', 'Auditoría de Sistemas', 3),
('IS023B', 'Emprendimiento', 3),
('IS031', 'Constitución Política', 1),
('IS053', 'Gerencia de Proyectos', 3),
('IS066', 'Proyecto de Grado II', 6),
('IS105', 'Programación I', 5),
('IS142', 'Desarrollo del Pensamiento Lógico', 2),
('IS184', 'Técnicas de la Comunicación', 2),
('IS193', 'Introducción a la Informática', 3),
('IS284', 'Programación II', 4),
('IS304', 'Estructura de Datos', 4),
('IS323', 'Lógica', 3),
('IS405', 'Gramáticas y Lenguajes Formales', 4),
('IS453', 'Programación III', 3),
('IS474', 'Fundamentos de Electrónica', 3),
('IS482', 'Teoría de Sistemas', 2),
('IS503', 'Administración de Empresas', 3),
('IS512', 'Estadística', 2),
('IS543', 'Laboratorio de Electrónica', 2),
('IS553', 'Programación IV', 3),
('IS614', 'Arquitectura de Computadores', 4),
('IS623', 'Computación Gráfica', 3),
('IS634', 'Electrónica Digital', 3),
('IS644', 'Base de Datos I', 4),
('IS653', 'Investigación de Operaciones', 3),
('IS692', 'Estadística Especial', 2),
('IS714', 'Ingeniería de Software I', 4),
('IS723', 'Comunicaciones I', 3),
('IS734', 'Sistemas Operativos I', 4),
('IS753', 'Compiladores', 3),
('IS773', 'Laboratorio de Electrónica Digital', 2),
('IS784', 'Inteligencia Artificial', 3),
('IS823', 'Comunicaciones II', 3),
('IS842', 'Legislación, Ética y Contratación', 2),
('IS845', 'Computación Blanda', 4),
('IS873', 'Laboratorio del Software', 3),
('IS884', 'Ingeniería de Software II', 4),
('IS893', 'Sistemas Distribuidos', 3),
('IS924', 'Arquitectura Cliente-Servidor', 4),
('IS953', 'Administración de Proyectos de Software', 3),
('IS962', 'Proyecto de Grado I', 2),
('IS9A0', 'Electiva A1 (Base)', 6),
('ISOAO', 'Electiva A2 (Base)', 6);

-- --------------------------------------------------------

--
-- Table structure for table `periodo`
--

CREATE TABLE `periodo` (
  `codigo_periodo` varchar(10) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `fecha_limite_cancelacion` date NOT NULL,
  `estado` enum('PLANEACION','VIGENTE','CERRADO') NOT NULL,
  `vigente_unico` tinyint(4) GENERATED ALWAYS AS (if(`estado` = 'VIGENTE',1,NULL)) STORED,
  CONSTRAINT `chk_fechas_periodo` CHECK (`fecha_inicio` < `fecha_limite_cancelacion` AND `fecha_limite_cancelacion` <= `fecha_fin`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `periodo`
--

INSERT INTO `periodo` (`codigo_periodo`, `fecha_inicio`, `fecha_fin`, `fecha_limite_cancelacion`, `estado`) VALUES
('2026-1', '2026-02-01', '2026-06-15', '2026-05-01', 'CERRADO'),
('2026-2', '2026-08-01', '2026-12-20', '2026-12-15', 'VIGENTE');

-- --------------------------------------------------------

--
-- Table structure for table `plan_asignatura`
--

CREATE TABLE `plan_asignatura` (
  `id_plan` int(11) NOT NULL,
  `codigo_asignatura` varchar(10) NOT NULL,
  `semestre_sugerido` int(11) NOT NULL CHECK (`semestre_sugerido` between 1 and 12)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plan_asignatura`
--

INSERT INTO `plan_asignatura` (`id_plan`, `codigo_asignatura`, `semestre_sugerido`) VALUES
(1, 'BA170', 1),
(1, 'BA372', 2),
(1, 'BU101', 1),
(1, 'CB1B3', 1),
(1, 'CB223', 3),
(1, 'CB234', 2),
(1, 'CB242', 2),
(1, 'CB2A3', 2),
(1, 'CB334', 3),
(1, 'CB342', 3),
(1, 'CB3A4', 3),
(1, 'CB434', 6),
(1, 'CB442', 6),
(1, 'CB4A3', 5),
(1, 'CB4A4', 4),
(1, 'IS023', 11),
(1, 'IS023B', 12),
(1, 'IS031', 12),
(1, 'IS053', 9),
(1, 'IS066', 12),
(1, 'IS105', 2),
(1, 'IS142', 1),
(1, 'IS184', 7),
(1, 'IS193', 1),
(1, 'IS284', 3),
(1, 'IS304', 4),
(1, 'IS323', 5),
(1, 'IS405', 6),
(1, 'IS453', 5),
(1, 'IS474', 4),
(1, 'IS482', 4),
(1, 'IS503', 5),
(1, 'IS512', 6),
(1, 'IS543', 4),
(1, 'IS553', 6),
(1, 'IS614', 7),
(1, 'IS623', 7),
(1, 'IS634', 6),
(1, 'IS644', 7),
(1, 'IS653', 8),
(1, 'IS692', 7),
(1, 'IS714', 8),
(1, 'IS723', 8),
(1, 'IS734', 8),
(1, 'IS753', 9),
(1, 'IS773', 6),
(1, 'IS784', 9),
(1, 'IS823', 10),
(1, 'IS842', 9),
(1, 'IS845', 10),
(1, 'IS873', 10),
(1, 'IS884', 9),
(1, 'IS893', 10),
(1, 'IS924', 11),
(1, 'IS953', 10),
(1, 'IS962', 11),
(1, 'IS9A0', 11),
(1, 'ISOAO', 12);

-- --------------------------------------------------------

--
-- Table structure for table `plan_estudio`
--

CREATE TABLE `plan_estudio` (
  `id_plan` int(11) NOT NULL,
  `codigo_programa` varchar(10) NOT NULL,
  `nombre_plan` varchar(50) NOT NULL,
  `anio_vigencia` int(11) NOT NULL CHECK (`anio_vigencia` >= 2000),
  `activo` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plan_estudio`
--

INSERT INTO `plan_estudio` (`id_plan`, `codigo_programa`, `nombre_plan`, `anio_vigencia`, `activo`) VALUES
(1, 'IS', 'Plan IS - Jornada Especial (12 Semestres)', 2026, 1);

-- --------------------------------------------------------

--
-- Table structure for table `prerrequisito`
--

CREATE TABLE `prerrequisito` (
  `id_plan` int(11) NOT NULL,
  `cod_asignatura` varchar(10) NOT NULL,
  `cod_prerrequisito` varchar(10) NOT NULL,
  CONSTRAINT `chk_no_autoprerrequisito` CHECK (`cod_asignatura` <> `cod_prerrequisito`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prerrequisito`
--

INSERT INTO `prerrequisito` (`id_plan`, `cod_asignatura`, `cod_prerrequisito`) VALUES
(1, 'BA372', 'BA170'),
(1, 'CB223', 'CB1B3'),
(1, 'CB234', 'CB2A3'),
(1, 'CB2A3', 'CB1B3'),
(1, 'CB334', 'CB234'),
(1, 'CB342', 'CB242'),
(1, 'CB3A4', 'CB2A3'),
(1, 'CB434', 'CB334'),
(1, 'CB442', 'CB342'),
(1, 'CB4A3', 'CB3A4'),
(1, 'CB4A4', 'CB3A4'),
(1, 'IS023', 'IS884'),
(1, 'IS023B', 'IS503'),
(1, 'IS066', 'IS962'),
(1, 'IS105', 'IS142'),
(1, 'IS105', 'IS193'),
(1, 'IS284', 'IS105'),
(1, 'IS304', 'IS284'),
(1, 'IS323', 'CB1B3'),
(1, 'IS405', 'IS304'),
(1, 'IS405', 'IS323'),
(1, 'IS453', 'IS304'),
(1, 'IS474', 'CB334'),
(1, 'IS512', 'CB3A4'),
(1, 'IS543', 'CB342'),
(1, 'IS553', 'IS453'),
(1, 'IS614', 'IS634'),
(1, 'IS623', 'CB223'),
(1, 'IS623', 'IS304'),
(1, 'IS634', 'IS474'),
(1, 'IS644', 'IS304'),
(1, 'IS653', 'CB223'),
(1, 'IS692', 'IS512'),
(1, 'IS714', 'IS553'),
(1, 'IS714', 'IS644'),
(1, 'IS723', 'IS614'),
(1, 'IS734', 'IS614'),
(1, 'IS753', 'IS405'),
(1, 'IS773', 'IS543'),
(1, 'IS784', 'IS304'),
(1, 'IS823', 'IS723'),
(1, 'IS845', 'IS784'),
(1, 'IS873', 'IS884'),
(1, 'IS884', 'IS714'),
(1, 'IS893', 'IS723'),
(1, 'IS893', 'IS734'),
(1, 'IS924', 'IS893'),
(1, 'IS953', 'IS053'),
(1, 'IS953', 'IS884'),
(1, 'IS962', 'IS884');

-- --------------------------------------------------------

--
-- Table structure for table `programa`
--

CREATE TABLE `programa` (
  `codigo_programa` varchar(10) NOT NULL,
  `nombre` varchar(120) NOT NULL,
  `facultad` varchar(100) NOT NULL DEFAULT 'Ingenierías',
  `creditos_totales` int(11) NOT NULL CHECK (`creditos_totales` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `programa`
--

INSERT INTO `programa` (`codigo_programa`, `nombre`, `facultad`, `creditos_totales`) VALUES
('IS', 'Ingeniería de Sistemas y Computación', 'Ingenierías', 169);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `asignatura`
--
ALTER TABLE `asignatura`
  ADD PRIMARY KEY (`codigo_asignatura`);

--
-- Indexes for table `periodo`
--
ALTER TABLE `periodo`
  ADD PRIMARY KEY (`codigo_periodo`),
  ADD UNIQUE KEY `uk_unico_periodo_vigente` (`vigente_unico`);

--
-- Indexes for table `plan_asignatura`
--
ALTER TABLE `plan_asignatura`
  ADD PRIMARY KEY (`id_plan`,`codigo_asignatura`),
  ADD KEY `fk_pa_asig` (`codigo_asignatura`);

--
-- Indexes for table `plan_estudio`
--
ALTER TABLE `plan_estudio`
  ADD PRIMARY KEY (`id_plan`),
  ADD KEY `fk_plan_programa` (`codigo_programa`);

--
-- Indexes for table `prerrequisito`
--
ALTER TABLE `prerrequisito`
  ADD PRIMARY KEY (`id_plan`,`cod_asignatura`,`cod_prerrequisito`),
  ADD KEY `fk_pre_req` (`id_plan`,`cod_prerrequisito`);

--
-- Indexes for table `programa`
--
ALTER TABLE `programa`
  ADD PRIMARY KEY (`codigo_programa`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `plan_estudio`
--
ALTER TABLE `plan_estudio`
  MODIFY `id_plan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `plan_asignatura`
--
ALTER TABLE `plan_asignatura`
  ADD CONSTRAINT `fk_pa_asig` FOREIGN KEY (`codigo_asignatura`) REFERENCES `asignatura` (`codigo_asignatura`),
  ADD CONSTRAINT `fk_pa_plan` FOREIGN KEY (`id_plan`) REFERENCES `plan_estudio` (`id_plan`);

--
-- Constraints for table `plan_estudio`
--
ALTER TABLE `plan_estudio`
  ADD CONSTRAINT `fk_plan_programa` FOREIGN KEY (`codigo_programa`) REFERENCES `programa` (`codigo_programa`);

--
-- Constraints for table `prerrequisito`
--
ALTER TABLE `prerrequisito`
  ADD CONSTRAINT `fk_pre_asig` FOREIGN KEY (`id_plan`,`cod_asignatura`) REFERENCES `plan_asignatura` (`id_plan`, `codigo_asignatura`),
  ADD CONSTRAINT `fk_pre_req` FOREIGN KEY (`id_plan`,`cod_prerrequisito`) REFERENCES `plan_asignatura` (`id_plan`, `codigo_asignatura`);
--
-- Database: `personas`
--
CREATE DATABASE IF NOT EXISTS `personas` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `personas`;

-- --------------------------------------------------------

--
-- Table structure for table `docente`
--

CREATE TABLE `docente` (
  `codigo_docente` varchar(15) NOT NULL,
  `documento` varchar(20) NOT NULL,
  `nombres` varchar(80) NOT NULL,
  `apellidos` varchar(80) NOT NULL,
  `correo` varchar(120) NOT NULL,
  `max_grupos_periodo` int(11) NOT NULL DEFAULT 4 CHECK (`max_grupos_periodo` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `docente`
--

INSERT INTO `docente` (`codigo_docente`, `documento`, `nombres`, `apellidos`, `correo`, `max_grupos_periodo`) VALUES
('DOC01', '1088001', 'Carlos', 'Mejía', 'cmejia@utp.edu.co', 3),
('DOC02', '1088002', 'Laura', 'Gómez', 'lgomez@utp.edu.co', 1);

-- --------------------------------------------------------

--
-- Table structure for table `estudiante`
--

CREATE TABLE `estudiante` (
  `codigo_estudiante` varchar(15) NOT NULL,
  `id_plan` int(11) NOT NULL,
  `documento` varchar(20) NOT NULL,
  `nombres` varchar(80) NOT NULL,
  `apellidos` varchar(80) NOT NULL,
  `correo` varchar(120) NOT NULL,
  `estado_academico` enum('ACTIVO','INACTIVO','GRADUADO') NOT NULL DEFAULT 'ACTIVO'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `estudiante`
--

INSERT INTO `estudiante` (`codigo_estudiante`, `id_plan`, `documento`, `nombres`, `apellidos`, `correo`, `estado_academico`) VALUES
('20241001', 1, '1001', 'Ana', 'Pérez', 'ana.perez@utp.edu.co', 'ACTIVO'),
('20241002', 1, '1002', 'Juan', 'Díaz', 'juan.diaz@utp.edu.co', 'ACTIVO'),
('20241003', 1, '1003', 'Sofía', 'Ríos', 'sofia.rios@utp.edu.co', 'ACTIVO'),
('20241004', 1, '1004', 'Mateo', 'Gil', 'mateo.gil@utp.edu.co', 'ACTIVO');

-- --------------------------------------------------------

--
-- Table structure for table `historial_academico`
--

CREATE TABLE `historial_academico` (
  `codigo_estudiante` varchar(15) NOT NULL,
  `codigo_asignatura` varchar(10) NOT NULL,
  `codigo_periodo` varchar(10) NOT NULL,
  `nota_definitiva` decimal(2,1) NOT NULL CHECK (`nota_definitiva` between 0.0 and 5.0),
  `aprobada` tinyint(1) GENERATED ALWAYS AS (`nota_definitiva` >= 3.0) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `historial_academico`
--

INSERT INTO `historial_academico` (`codigo_estudiante`, `codigo_asignatura`, `codigo_periodo`, `nota_definitiva`) VALUES
('20241001', 'IS105', '2026-1', 4.2),
('20241001', 'IS142', '2026-1', 4.5),
('20241001', 'IS193', '2026-1', 4.3),
('20241001', 'IS284', '2026-1', 4.0),
('20241001', 'IS304', '2026-1', 3.9),
('20241002', 'IS105', '2026-1', 3.5),
('20241002', 'IS142', '2026-1', 3.6),
('20241002', 'IS193', '2026-1', 3.8),
('20241004', 'IS105', '2026-1', 4.0),
('20241004', 'IS142', '2026-1', 4.1),
('20241004', 'IS193', '2026-1', 4.0),
('20241004', 'IS284', '2026-1', 3.8),
('20241004', 'IS304', '2026-1', 3.9);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `docente`
--
ALTER TABLE `docente`
  ADD PRIMARY KEY (`codigo_docente`),
  ADD UNIQUE KEY `documento` (`documento`),
  ADD UNIQUE KEY `correo` (`correo`);

--
-- Indexes for table `estudiante`
--
ALTER TABLE `estudiante`
  ADD PRIMARY KEY (`codigo_estudiante`),
  ADD UNIQUE KEY `documento` (`documento`),
  ADD UNIQUE KEY `correo` (`correo`),
  ADD KEY `fk_est_plan` (`id_plan`);

--
-- Indexes for table `historial_academico`
--
ALTER TABLE `historial_academico`
  ADD PRIMARY KEY (`codigo_estudiante`,`codigo_asignatura`,`codigo_periodo`),
  ADD KEY `fk_hist_asig` (`codigo_asignatura`),
  ADD KEY `fk_hist_per` (`codigo_periodo`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `estudiante`
--
ALTER TABLE `estudiante`
  ADD CONSTRAINT `fk_est_plan` FOREIGN KEY (`id_plan`) REFERENCES `academico`.`plan_estudio` (`id_plan`);

--
-- Constraints for table `historial_academico`
--
ALTER TABLE `historial_academico`
  ADD CONSTRAINT `fk_hist_asig` FOREIGN KEY (`codigo_asignatura`) REFERENCES `academico`.`asignatura` (`codigo_asignatura`),
  ADD CONSTRAINT `fk_hist_est` FOREIGN KEY (`codigo_estudiante`) REFERENCES `estudiante` (`codigo_estudiante`),
  ADD CONSTRAINT `fk_hist_per` FOREIGN KEY (`codigo_periodo`) REFERENCES `academico`.`periodo` (`codigo_periodo`);
--

-- Database: `oferta`
--
CREATE DATABASE IF NOT EXISTS `oferta` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `oferta`;

-- --------------------------------------------------------

--
-- Table structure for table `grupo`
--

CREATE TABLE `grupo` (
  `id_grupo` int(11) NOT NULL,
  `codigo_asignatura` varchar(10) NOT NULL,
  `codigo_periodo` varchar(10) NOT NULL,
  `codigo_docente` varchar(15) NOT NULL,
  `numero_grupo` varchar(5) NOT NULL,
  `cupo_maximo` int(11) NOT NULL CHECK (`cupo_maximo` > 0),
  `cupos_ocupados` int(11) NOT NULL DEFAULT 0 CHECK (`cupos_ocupados` >= 0 and `cupos_ocupados` <= `cupo_maximo`),
  `horario` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `grupo`
--

INSERT INTO `grupo` (`id_grupo`, `codigo_asignatura`, `codigo_periodo`, `codigo_docente`, `numero_grupo`, `cupo_maximo`, `cupos_ocupados`, `horario`) VALUES
(1, 'IS644', '2026-2', 'DOC01', '01', 1, 0, 'Lunes y Miércoles 08:00-10:00'),
(2, 'IS284', '2026-2', 'DOC02', '01', 30, 0, 'Martes y Jueves 10:00-12:00'),
(3, 'IS105', '2026-2', 'DOC01', '01', 25, 0, 'Lunes y Miércoles 14:00-17:00'),
(4, 'CB2A3', '2026-2', 'DOC01', '01', 30, 0, 'Martes y Jueves 08:00-10:00');

--
-- Triggers `grupo`
--
DELIMITER $$
CREATE TRIGGER `trg_validar_carga_docente_ins` BEFORE INSERT ON `grupo` FOR EACH ROW BEGIN
    DECLARE v_grupos_actuales INT;
    DECLARE v_max_grupos INT;

    SELECT COUNT(*) INTO v_grupos_actuales
    FROM oferta.grupo
    WHERE codigo_docente = NEW.codigo_docente
      AND codigo_periodo = NEW.codigo_periodo;

    SELECT max_grupos_periodo INTO v_max_grupos
    FROM personas.docente
    WHERE codigo_docente = NEW.codigo_docente;

    IF v_grupos_actuales >= v_max_grupos THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El docente ya alcanzó su límite máximo de grupos para este período.';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_oferta_academica`
-- (See below for the actual view)
--
CREATE TABLE `vw_oferta_academica` (
`codigo_periodo` varchar(10)
,`estado_periodo` enum('PLANEACION','VIGENTE','CERRADO')
,`codigo_asignatura` varchar(10)
,`asignatura` varchar(120)
,`creditos` int(11)
,`id_grupo` int(11)
,`numero_grupo` varchar(5)
,`docente` varchar(161)
,`horario` varchar(60)
,`cupo_maximo` int(11)
,`cupos_ocupados` int(11)
,`cupos_disponibles` bigint(12)
);

-- --------------------------------------------------------

--
-- Structure for view `vw_oferta_academica`
--
DROP TABLE IF EXISTS `vw_oferta_academica`;

CREATE OR REPLACE VIEW `vw_oferta_academica`  AS SELECT `g`.`codigo_periodo` AS `codigo_periodo`, `p`.`estado` AS `estado_periodo`, `a`.`codigo_asignatura` AS `codigo_asignatura`, `a`.`nombre` AS `asignatura`, `a`.`creditos` AS `creditos`, `g`.`id_grupo` AS `id_grupo`, `g`.`numero_grupo` AS `numero_grupo`, concat(`d`.`nombres`,' ',`d`.`apellidos`) AS `docente`, `g`.`horario` AS `horario`, `g`.`cupo_maximo` AS `cupo_maximo`, `g`.`cupos_ocupados` AS `cupos_ocupados`, `g`.`cupo_maximo`- `g`.`cupos_ocupados` AS `cupos_disponibles` FROM (((`grupo` `g` join `academico`.`asignatura` `a` on(`g`.`codigo_asignatura` = `a`.`codigo_asignatura`)) join `academico`.`periodo` `p` on(`g`.`codigo_periodo` = `p`.`codigo_periodo`)) join `personas`.`docente` `d` on(`g`.`codigo_docente` = `d`.`codigo_docente`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `grupo`
--
ALTER TABLE `grupo`
  ADD PRIMARY KEY (`id_grupo`),
  ADD UNIQUE KEY `uk_grupo_periodo` (`codigo_asignatura`,`codigo_periodo`,`numero_grupo`),
  ADD KEY `fk_grp_per` (`codigo_periodo`),
  ADD KEY `fk_grp_doc` (`codigo_docente`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `grupo`
--
ALTER TABLE `grupo`
  MODIFY `id_grupo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `grupo`
--
ALTER TABLE `grupo`
  ADD CONSTRAINT `fk_grp_asig` FOREIGN KEY (`codigo_asignatura`) REFERENCES `academico`.`asignatura` (`codigo_asignatura`),
  ADD CONSTRAINT `fk_grp_doc` FOREIGN KEY (`codigo_docente`) REFERENCES `personas`.`docente` (`codigo_docente`),
  ADD CONSTRAINT `fk_grp_per` FOREIGN KEY (`codigo_periodo`) REFERENCES `academico`.`periodo` (`codigo_periodo`);
--
-- Database: `matricula`
--
CREATE DATABASE IF NOT EXISTS `matricula` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `matricula`;
-- --------------------------------------------------------
--
-- Módulo 1 de codigo_fuente.pdf: schemas, roles y permisos.
-- Se ubica aquí porque en este punto ya existen los cuatro esquemas.
--
DROP USER IF EXISTS 'usr_admin'@'localhost';
DROP USER IF EXISTS 'usr_estudiante'@'localhost';
DROP USER IF EXISTS 'usr_docente'@'localhost';
DROP USER IF EXISTS 'usr_auditor'@'localhost';

CREATE USER 'usr_admin'@'localhost' IDENTIFIED BY 'AdminUtp2026*';
CREATE USER 'usr_estudiante'@'localhost' IDENTIFIED BY 'EstUtp2026*';
CREATE USER 'usr_docente'@'localhost' IDENTIFIED BY 'DocUtp2026*';
CREATE USER 'usr_auditor'@'localhost' IDENTIFIED BY 'AudUtp2026*';

GRANT ALL PRIVILEGES ON academico.* TO 'usr_admin'@'localhost';
GRANT ALL PRIVILEGES ON personas.* TO 'usr_admin'@'localhost';
GRANT ALL PRIVILEGES ON oferta.* TO 'usr_admin'@'localhost';
GRANT ALL PRIVILEGES ON matricula.* TO 'usr_admin'@'localhost';

GRANT SELECT ON academico.* TO 'usr_estudiante'@'localhost';
GRANT SELECT ON personas.* TO 'usr_estudiante'@'localhost';
GRANT SELECT ON oferta.* TO 'usr_estudiante'@'localhost';
GRANT SELECT, INSERT, UPDATE ON matricula.* TO 'usr_estudiante'@'localhost';

GRANT SELECT ON academico.* TO 'usr_docente'@'localhost';
GRANT SELECT ON personas.* TO 'usr_docente'@'localhost';
GRANT SELECT ON oferta.* TO 'usr_docente'@'localhost';
GRANT SELECT ON matricula.* TO 'usr_docente'@'localhost';

GRANT SELECT ON academico.* TO 'usr_auditor'@'localhost';
GRANT SELECT ON personas.* TO 'usr_auditor'@'localhost';
GRANT SELECT ON oferta.* TO 'usr_auditor'@'localhost';
GRANT SELECT ON matricula.* TO 'usr_auditor'@'localhost';

FLUSH PRIVILEGES;

-- --------------------------------------------------------
--
-- Funciones del Módulo 3 de codigo_fuente.pdf (faltaban en el volcado)
--
DELIMITER //
CREATE FUNCTION `personas`.`fn_creditos_aprobados` (p_cod_estudiante VARCHAR(15))
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_total_creditos INT DEFAULT 0;
    SELECT COALESCE(SUM(a.creditos), 0)
    INTO v_total_creditos
    FROM personas.historial_academico h
    JOIN academico.asignatura a ON h.codigo_asignatura = a.codigo_asignatura
    WHERE h.codigo_estudiante = p_cod_estudiante
      AND h.aprobada = TRUE;
    RETURN v_total_creditos;
END//
CREATE FUNCTION `matricula`.`fn_prerrequisitos_pendientes` (
    p_cod_estudiante VARCHAR(15),
    p_cod_asignatura VARCHAR(10)
)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_id_plan INT;
    DECLARE v_faltantes INT DEFAULT 0;
    SELECT id_plan INTO v_id_plan
    FROM personas.estudiante
    WHERE codigo_estudiante = p_cod_estudiante;
    SELECT COUNT(*) INTO v_faltantes
    FROM academico.prerrequisito p
    WHERE p.id_plan = v_id_plan
      AND p.cod_asignatura = p_cod_asignatura
      AND NOT EXISTS (
          SELECT 1 FROM personas.historial_academico h
          WHERE h.codigo_estudiante = p_cod_estudiante
            AND h.codigo_asignatura = p.cod_prerrequisito
            AND h.aprobada = TRUE
      );
    RETURN v_faltantes;
END//
DELIMITER ;


-- --------------------------------------------------------

--
-- Table structure for table `disponibilidad`
--

CREATE TABLE `disponibilidad` (
  `codigo_estudiante` varchar(15) NOT NULL,
  `codigo_asignatura` varchar(10) NOT NULL,
  `codigo_periodo` varchar(10) NOT NULL,
  `fecha_habilitacion` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Triggers `disponibilidad`
--
DELIMITER $$
CREATE TRIGGER `trg_validar_disponibilidad` BEFORE INSERT ON `disponibilidad` FOR EACH ROW BEGIN
    DECLARE v_id_plan INT;
    DECLARE v_estado_est VARCHAR(20);
    DECLARE v_estado_per VARCHAR(15);
    DECLARE v_pertenece_plan INT;
    DECLARE v_ya_aprobada INT;
    DECLARE v_prerreq_faltantes INT;

    SELECT id_plan, estado_academico INTO v_id_plan, v_estado_est
    FROM personas.estudiante
    WHERE codigo_estudiante = NEW.codigo_estudiante;

    IF v_estado_est <> 'ACTIVO' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El estudiante no se encuentra en estado ACTIVO.';
    END IF;

    SELECT estado INTO v_estado_per
    FROM academico.periodo
    WHERE codigo_periodo = NEW.codigo_periodo;

    IF v_estado_per <> 'VIGENTE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Solo se pueden disponibilizar asignaturas en el período VIGENTE.';
    END IF;

    SELECT COUNT(*) INTO v_pertenece_plan
    FROM academico.plan_asignatura
    WHERE id_plan = v_id_plan AND codigo_asignatura = NEW.codigo_asignatura;

    IF v_pertenece_plan = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: La asignatura no pertenece al plan de estudios del estudiante.';
    END IF;

    SELECT COUNT(*) INTO v_ya_aprobada
    FROM personas.historial_academico
    WHERE codigo_estudiante = NEW.codigo_estudiante
      AND codigo_asignatura = NEW.codigo_asignatura
      AND aprobada = TRUE;

    IF v_ya_aprobada > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El estudiante ya aprobó previamente esta asignatura.';
    END IF;

    SELECT COUNT(*) INTO v_prerreq_faltantes
    FROM academico.prerrequisito p
    WHERE p.id_plan = v_id_plan
      AND p.cod_asignatura = NEW.codigo_asignatura
      AND NOT EXISTS (
          SELECT 1 FROM personas.historial_academico h
          WHERE h.codigo_estudiante = NEW.codigo_estudiante
            AND h.codigo_asignatura = p.cod_prerrequisito
            AND h.aprobada = TRUE
      );

    IF v_prerreq_faltantes > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El estudiante no cumple con los prerrequisitos exigidos.';
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `inscripcion`
--

CREATE TABLE `inscripcion` (
  `id_inscripcion` int(11) NOT NULL,
  `codigo_estudiante` varchar(15) NOT NULL,
  `id_grupo` int(11) NOT NULL,
  `estado` enum('MATRICULADA','CANCELADA') NOT NULL DEFAULT 'MATRICULADA',
  `fecha_matricula` timestamp NOT NULL DEFAULT current_timestamp(),
  `fecha_cancelacion` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Triggers `inscripcion`
--
DELIMITER $$
CREATE TRIGGER `trg_procesar_cancelacion` BEFORE UPDATE ON `inscripcion` FOR EACH ROW BEGIN
    DECLARE v_fecha_limite DATE;
    DECLARE v_estado_per VARCHAR(15);

    IF OLD.estado = 'CANCELADA' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Esta matrícula ya fue cancelada previamente.';
    END IF;

    IF NEW.estado = 'CANCELADA' AND OLD.estado = 'MATRICULADA' THEN
        SELECT p.fecha_limite_cancelacion, p.estado
        INTO v_fecha_limite, v_estado_per
        FROM oferta.grupo g
        JOIN academico.periodo p ON g.codigo_periodo = p.codigo_periodo
        WHERE g.id_grupo = OLD.id_grupo;

        IF v_estado_per <> 'VIGENTE' OR CURDATE() > v_fecha_limite THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Error: Fuera de plazo para cancelar asignaturas en este período.';
        END IF;

        SET NEW.fecha_cancelacion = CURRENT_TIMESTAMP;

        UPDATE oferta.grupo
        SET cupos_ocupados = cupos_ocupados - 1
        WHERE id_grupo = OLD.id_grupo;
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `trg_procesar_matricula` BEFORE INSERT ON `inscripcion` FOR EACH ROW BEGIN
    DECLARE v_cod_asig VARCHAR(10);
    DECLARE v_cod_per VARCHAR(10);
    DECLARE v_estado_per VARCHAR(15);
    DECLARE v_cupo_max INT;
    DECLARE v_cupo_ocu INT;
    DECLARE v_disponible INT;
    DECLARE v_ya_matriculada INT;

    SELECT codigo_asignatura, codigo_periodo, cupo_maximo, cupos_ocupados
    INTO v_cod_asig, v_cod_per, v_cupo_max, v_cupo_ocu
    FROM oferta.grupo
    WHERE id_grupo = NEW.id_grupo
    FOR UPDATE;

    SELECT estado INTO v_estado_per
    FROM academico.periodo
    WHERE codigo_periodo = v_cod_per;

    IF v_estado_per <> 'VIGENTE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: No se puede matricular en un período que no está VIGENTE.';
    END IF;

    SELECT COUNT(*) INTO v_disponible
    FROM matricula.disponibilidad
    WHERE codigo_estudiante = NEW.codigo_estudiante
      AND codigo_asignatura = v_cod_asig
      AND codigo_periodo = v_cod_per;

    IF v_disponible = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: La asignatura no ha sido disponibilizada previamente por el estudiante.';
    END IF;

    SELECT COUNT(*) INTO v_ya_matriculada
    FROM matricula.inscripcion i
    JOIN oferta.grupo g ON i.id_grupo = g.id_grupo
    WHERE i.codigo_estudiante = NEW.codigo_estudiante
      AND g.codigo_asignatura = v_cod_asig
      AND g.codigo_periodo = v_cod_per
      AND i.estado = 'MATRICULADA';

    IF v_ya_matriculada > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El estudiante ya tiene matriculada esta asignatura en el período actual.';
    END IF;

    IF v_cupo_ocu >= v_cupo_max THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El grupo seleccionado no tiene cupos disponibles.';
    END IF;

    UPDATE oferta.grupo
    SET cupos_ocupados = cupos_ocupados + 1
    WHERE id_grupo = NEW.id_grupo;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_estado_matricula_estudiante`
-- (See below for the actual view)
--
CREATE TABLE `vw_estado_matricula_estudiante` (
`codigo_periodo` varchar(10)
,`codigo_estudiante` varchar(15)
,`estudiante` varchar(161)
,`programa` varchar(120)
,`plan_estudio` varchar(50)
,`codigo_asignatura` varchar(10)
,`asignatura` varchar(120)
,`creditos` int(11)
,`numero_grupo` varchar(5)
,`estado_matricula` enum('MATRICULADA','CANCELADA')
,`fecha_matricula` timestamp
,`fecha_cancelacion` timestamp
);

-- --------------------------------------------------------

--
-- Structure for view `vw_estado_matricula_estudiante`
--
DROP TABLE IF EXISTS `vw_estado_matricula_estudiante`;

CREATE OR REPLACE VIEW `vw_estado_matricula_estudiante`  AS SELECT `g`.`codigo_periodo` AS `codigo_periodo`, `e`.`codigo_estudiante` AS `codigo_estudiante`, concat(`e`.`nombres`,' ',`e`.`apellidos`) AS `estudiante`, `pr`.`nombre` AS `programa`, `pl`.`nombre_plan` AS `plan_estudio`, `a`.`codigo_asignatura` AS `codigo_asignatura`, `a`.`nombre` AS `asignatura`, `a`.`creditos` AS `creditos`, `g`.`numero_grupo` AS `numero_grupo`, `i`.`estado` AS `estado_matricula`, `i`.`fecha_matricula` AS `fecha_matricula`, `i`.`fecha_cancelacion` AS `fecha_cancelacion` FROM (((((`inscripcion` `i` join `personas`.`estudiante` `e` on(`i`.`codigo_estudiante` = `e`.`codigo_estudiante`)) join `academico`.`plan_estudio` `pl` on(`e`.`id_plan` = `pl`.`id_plan`)) join `academico`.`programa` `pr` on(`pl`.`codigo_programa` = `pr`.`codigo_programa`)) join `oferta`.`grupo` `g` on(`i`.`id_grupo` = `g`.`id_grupo`)) join `academico`.`asignatura` `a` on(`g`.`codigo_asignatura` = `a`.`codigo_asignatura`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `disponibilidad`
--
ALTER TABLE `disponibilidad`
  ADD PRIMARY KEY (`codigo_estudiante`,`codigo_asignatura`,`codigo_periodo`),
  ADD KEY `fk_disp_asig` (`codigo_asignatura`),
  ADD KEY `fk_disp_per` (`codigo_periodo`);

--
-- Indexes for table `inscripcion`
--
ALTER TABLE `inscripcion`
  ADD PRIMARY KEY (`id_inscripcion`),
  ADD KEY `fk_insc_est` (`codigo_estudiante`),
  ADD KEY `fk_insc_grp` (`id_grupo`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `inscripcion`
--
ALTER TABLE `inscripcion`
  MODIFY `id_inscripcion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `disponibilidad`
--
ALTER TABLE `disponibilidad`
  ADD CONSTRAINT `fk_disp_asig` FOREIGN KEY (`codigo_asignatura`) REFERENCES `academico`.`asignatura` (`codigo_asignatura`),
  ADD CONSTRAINT `fk_disp_est` FOREIGN KEY (`codigo_estudiante`) REFERENCES `personas`.`estudiante` (`codigo_estudiante`),
  ADD CONSTRAINT `fk_disp_per` FOREIGN KEY (`codigo_periodo`) REFERENCES `academico`.`periodo` (`codigo_periodo`);

--
-- Constraints for table `inscripcion`
--
ALTER TABLE `inscripcion`
  ADD CONSTRAINT `fk_insc_est` FOREIGN KEY (`codigo_estudiante`) REFERENCES `personas`.`estudiante` (`codigo_estudiante`),
  ADD CONSTRAINT `fk_insc_grp` FOREIGN KEY (`id_grupo`) REFERENCES `oferta`.`grupo` (`id_grupo`);
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
