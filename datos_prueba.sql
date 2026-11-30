-- ============================================================================
-- DATOS DE PRUEBA — Proyecto Final Bases de Datos (UTP)
-- Sistema de Gestión de Planes de Estudio y Matrícula Académica
-- ============================================================================
-- Ejecutar DESPUÉS de proyecto.sql, sobre una base recién cargada.
--   mysql -u root -p < proyecto.sql
--   mysql -u root -p < datos_prueba.sql
--
-- Completa los datos base del volcado con los escenarios exigidos en el
-- numeral 2.2.4 de la rúbrica. No crea ni renombra objetos: solo INSERT y
-- una UPDATE de cancelación, de modo que se respetan los triggers del amigo.
--
-- Cobertura:
--   · Múltiples estudiantes .......... 4 base + 5 nuevos (3 estados académicos)
--   · Múltiples docentes ............. 2 base + 2 nuevos
--   · Programas y planes de estudio .. 1 base + 1 programa y 2 planes nuevos
--   · Asignaturas con/sin prerrequisito .. EM102 con EM101; EM101 sin requisito
--   · Períodos académicos ............ 2 base + CERRADO y PLANEACIÓN
--   · Grupos de distinta capacidad ... 1, 10, 15, 20, 25 y 30 cupos
--   · Grupos con y sin cupos ......... grupo 1 se agota; grupos 2-7 disponibles
--   · Estados de disponibilidad y matrícula ... MATRICULADA y CANCELADA
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. Catálogo académico
-- ----------------------------------------------------------------------------
USE `academico`;

INSERT INTO `programa` (`codigo_programa`, `nombre`, `facultad`, `creditos_totales`) VALUES
('EM', 'Ingeniería Electromecánica', 'Ingenierías', 160);

INSERT INTO `plan_estudio` (`id_plan`, `codigo_programa`, `nombre_plan`, `anio_vigencia`, `activo`) VALUES
(2, 'EM', 'Plan EM - 2026', 2026, 1),
(3, 'IS', 'Plan IS - 2024 (transición)', 2024, 0);

INSERT INTO `asignatura` (`codigo_asignatura`, `nombre`, `creditos`) VALUES
('EM101', 'Introducción a la Electromecánica', 3),
('EM102', 'Dibujo Técnico', 2);

INSERT INTO `plan_asignatura` (`id_plan`, `codigo_asignatura`, `semestre_sugerido`) VALUES
(2, 'EM101', 1),
(2, 'EM102', 2),
(3, 'IS105', 2),
(3, 'IS142', 1),
(3, 'IS193', 1),
(3, 'IS284', 3);

-- EM101 no tiene prerrequisitos; EM102 sí. Permite probar ambos casos.
-- El plan de transición replica los prerrequisitos vigentes para que la
-- validación por plan funcione también en ese plan.
INSERT INTO `prerrequisito` (`id_plan`, `cod_asignatura`, `cod_prerrequisito`) VALUES
(2, 'EM102', 'EM101'),
(3, 'IS105', 'IS142'),
(3, 'IS105', 'IS193'),
(3, 'IS284', 'IS105');

-- El único período VIGENTE sigue siendo 2026-2 (restricción vigente_unico).
INSERT INTO `periodo` (`codigo_periodo`, `fecha_inicio`, `fecha_fin`, `fecha_limite_cancelacion`, `estado`) VALUES
('2025-2', '2025-08-01', '2025-12-20', '2025-12-10', 'CERRADO'),
('2026-3', '2026-12-01', '2027-04-30', '2027-04-15', 'PLANEACION');

-- ----------------------------------------------------------------------------
-- 2. Actores e histórico
-- ----------------------------------------------------------------------------
USE `personas`;

INSERT INTO `docente` (`codigo_docente`, `documento`, `nombres`, `apellidos`, `correo`, `max_grupos_periodo`) VALUES
('DOC03', '1088003', 'Andrés', 'López', 'alopez@utp.edu.co', 3),
('DOC04', '1088004', 'Marta', 'Ruiz', 'mruiz@utp.edu.co', 2);

-- Camila pertenece al programa EM; Diego a un plan de transición;
-- Elena e INACTIVO y Pablo GRADUADO sirven para probar bloqueos de disponibilidad.
INSERT INTO `estudiante` (`codigo_estudiante`, `id_plan`, `documento`, `nombres`, `apellidos`, `correo`, `estado_academico`) VALUES
('20241005', 2, '1005', 'Camila', 'Torres', 'camila.torres@utp.edu.co', 'ACTIVO'),
('20241006', 3, '1006', 'Diego',  'Vargas', 'diego.vargas@utp.edu.co',  'ACTIVO'),
('20241007', 1, '1007', 'Elena',   'Moreno', 'elena.moreno@utp.edu.co',   'INACTIVO'),
('20241008', 1, '1008', 'Pablo',   'Castro', 'pablo.castro@utp.edu.co',   'GRADUADO'),
('20241009', 1, '1009', 'Natalia', 'Boyero', 'natalia.boyero@utp.edu.co', 'ACTIVO');

-- IS193 reprobada por Diego: con ella se verifica el bloqueo por prerrequisito.
INSERT INTO `historial_academico` (`codigo_estudiante`, `codigo_asignatura`, `codigo_periodo`, `nota_definitiva`) VALUES
('20241005', 'EM101', '2025-2', 4.0),
('20241006', 'IS142', '2025-2', 4.1),
('20241006', 'IS193', '2025-2', 2.8),
('20241009', 'IS284', '2025-2', 3.7);

-- ----------------------------------------------------------------------------
-- 3. Oferta académica
-- ----------------------------------------------------------------------------
USE `oferta`;

-- DOC03 y DOC04 no tenían grupos asignados, así que el trigger de carga docente
-- permite abrir estos grupos. Capacidades distintas: 20, 15 y 10.
INSERT INTO `grupo` (`id_grupo`, `codigo_asignatura`, `codigo_periodo`, `codigo_docente`,
                     `numero_grupo`, `cupo_maximo`, `cupos_ocupados`, `horario`) VALUES
(5, 'IS304', '2026-2', 'DOC03', '01', 20, 0, 'Lunes y Miércoles 16:00-18:00'),
(6, 'EM102', '2026-2', 'DOC04', '01', 15, 0, 'Martes y Jueves 14:00-16:00'),
(7, 'IS105', '2026-3', 'DOC03', '01', 10, 0, 'Viernes 08:00-11:00');

-- ----------------------------------------------------------------------------
-- 4. Disponibilidad y matrícula
-- ----------------------------------------------------------------------------
USE `matricula`;

-- Todos pasan el trigger trg_validar_disponibilidad: estudiante ACTIVO,
-- período VIGENTE, asignatura del plan, no aprobada y prerrequisitos aprobados.
INSERT INTO `disponibilidad` (`codigo_estudiante`, `codigo_asignatura`, `codigo_periodo`) VALUES
('20241001', 'IS644', '2026-2'),  -- Ana: IS304 aprobado
('20241002', 'IS284', '2026-2'),  -- Juan: IS105 aprobado
('20241005', 'EM102', '2026-2'),  -- Camila: EM101 aprobado
('20241009', 'IS304', '2026-2'),  -- Natalia: IS284 aprobado
('20241004', 'IS644', '2026-2');  -- Mateo: IS304 aprobado, sin matrícula

-- El trigger trg_procesar_matricula valida disponibilidad, duplicados y cupo,
-- y aumenta cupos_ocupados. El grupo 1 queda sin cupos al matricular a Ana.
INSERT INTO `inscripcion` (`codigo_estudiante`, `id_grupo`, `estado`) VALUES
('20241002', 2, 'MATRICULADA'),  -- Juan en IS284
('20241001', 1, 'MATRICULADA'),  -- Ana en IS644 (agota el cupo del grupo 1)
('20241005', 6, 'MATRICULADA'),  -- Camila en EM102
('20241009', 5, 'MATRICULADA');  -- Natalia en IS304

-- Cancelación dentro del plazo de 2026-2 (fecha_limite = 2026-12-15).
-- El trigger trg_procesar_cancelacion registra la fecha y libera el cupo.
UPDATE `inscripcion`
SET `estado` = 'CANCELADA'
WHERE `codigo_estudiante` = '20241009'
  AND `id_grupo` = 5
  AND `estado` = 'MATRICULADA';

-- ----------------------------------------------------------------------------
-- 5. Verificación rápida
-- ----------------------------------------------------------------------------
SELECT 'Estudiantes por estado' AS revision, `estado_academico` AS detalle, COUNT(*) AS total
FROM `personas`.`estudiante` GROUP BY `estado_academico`;

SELECT 'Disponibilidad por estudiante' AS revision, `codigo_estudiante` AS detalle, COUNT(*) AS total
FROM `matricula`.`disponibilidad` GROUP BY `codigo_estudiante`;

SELECT 'Matrículas por estado' AS revision, `estado` AS detalle, COUNT(*) AS total
FROM `matricula`.`inscripcion` GROUP BY `estado`;

SELECT 'Oferta 2026-2' AS revision, `codigo_asignatura` AS detalle,
       `cupo_maximo`, `cupos_ocupados`, (`cupo_maximo` - `cupos_ocupados`) AS cupos_disponibles
FROM `oferta`.`grupo` WHERE `codigo_periodo` = '2026-2' ORDER BY `id_grupo`;

SELECT `codigo_periodo`, `estudiante`, `asignatura`, `estado_matricula`
FROM `matricula`.`vw_estado_matricula_estudiante` ORDER BY `codigo_periodo`, `estudiante`;

-- ----------------------------------------------------------------------------
-- 6. Sondas negativas (NO ejecutar: están comentadas)
--    Cada una debe ser rechazada por un trigger. Descomentar una a una para
--    demostrar el bloqueo y volver a comentarla antes de continuar.
-- ----------------------------------------------------------------------------
--INSERT INTO matricula.disponibilidad (codigo_estudiante,codigo_asignatura,codigo_periodo)
--VALUES ('20241003','IS284','2026-2');  -- Sofía no tiene IS105 aprobado.
--
--INSERT INTO matricula.disponibilidad (codigo_estudiante,codigo_asignatura,codigo_periodo)
--VALUES ('20241006','IS105','2026-2');  -- Diego reprobó IS193.
--
--INSERT INTO matricula.disponibilidad (codigo_estudiante,codigo_asignatura,codigo_periodo)
--VALUES ('20241007','IS105','2026-2');  -- Elena está INACTIVO.
--
--INSERT INTO matricula.inscripcion (codigo_estudiante,id_grupo,estado)
--VALUES ('20241004',1,'MATRICULADA');   -- Mateo sí tiene IS644 disponible, pero el grupo 1 está lleno.
--
--INSERT INTO matricula.inscripcion (codigo_estudiante,id_grupo,estado)
--VALUES ('20241003',2,'MATRICULADA');   -- Sofía no disponibilizó IS284.
--
--UPDATE matricula.inscripcion SET estado='CANCELADA'
--WHERE codigo_estudiante='20241009' AND id_grupo=5;  -- Ya fue cancelada: no se puede dos veces.
