-- ============================================================================
-- PRUEBAS DE LA BASE DE DATOS — Proyecto Final Bases de Datos (UTP)
-- ============================================================================
-- Se ejecuta DESPUÉS de proyecto.sql y datos_prueba.sql.
--   mysql -u root -p < proyecto.sql
--   mysql -u root -p < datos_prueba.sql
--   mysql -u root -p < pruebas.sql
--
-- 16 casos: 8 operaciones que deben pasar y 8 que el sistema debe impedir.
-- Los casos de escritura positivos se envuelven en START TRANSACTION ...
-- ROLLBACK para no modificar la siembra y poder repetir el script.
-- La salida real queda en resultados_pruebas.txt y en pantallazos/*.png.
--
-- NOTA SOBRE LOS CUPOS (P01 y P08):
--   cupo_maximo      = capacidad definida en oferta.grupo.
--   cupos_ocupados   = contador de los triggers: +1 al matricular, -1 al cancelar.
--   cupos_disponibles = cupo_maximo - cupos_ocupados; se calcula, no se guarda.
--   Grupo 1: 1 - 1 = 0 (agotado). No es una celda vacía: aparece 0.
--   P01 filtra estado_periodo = 'VIGENTE'; el grupo 7 (2026-3, PLANEACION)
--   queda fuera de esa consulta. Para verlo, se quita ese filtro.
-- ============================================================================

-- @@CASO|P01|Consultar la oferta académica del período vigente|OK
SELECT codigo_asignatura, id_grupo, numero_grupo, cupo_maximo, cupos_ocupados,
       (cupo_maximo - cupos_ocupados) AS cupos_disponibles
FROM oferta.vw_oferta_academica
WHERE codigo_periodo = '2026-2' AND estado_periodo = 'VIGENTE'
ORDER BY id_grupo;

-- @@CASO|P02|Consultar el estado de matrícula de los estudiantes|OK
SELECT codigo_estudiante, estudiante, asignatura, estado_matricula
FROM matricula.vw_estado_matricula_estudiante
WHERE codigo_periodo = '2026-2'
ORDER BY codigo_estudiante;

-- @@CASO|P03|Créditos aprobados calculados por la función|OK
SELECT '20241001' AS estudiante, personas.fn_creditos_aprobados('20241001') AS creditos_aprobados;

-- @@CASO|P04|Prerrequisitos pendientes calculados por la función|OK
SELECT '20241003' AS estudiante, 'IS284' AS asignatura,
       matricula.fn_prerrequisitos_pendientes('20241003', 'IS284') AS pendientes
UNION ALL
SELECT '20241001', 'IS644',
       matricula.fn_prerrequisitos_pendientes('20241001', 'IS644');

-- @@CASO|P05|Disponibilizar asignatura sin prerrequisitos pendientes|OK
START TRANSACTION;
INSERT INTO matricula.disponibilidad (codigo_estudiante, codigo_asignatura, codigo_periodo)
VALUES ('20241006', 'IS193', '2026-2');
SELECT 'INSERT aceptado' AS resultado, COUNT(*) AS filas
FROM matricula.disponibilidad
WHERE codigo_estudiante = '20241006'
  AND codigo_asignatura = 'IS193'
  AND codigo_periodo = '2026-2';
ROLLBACK;

-- @@CASO|P06|Matricular en un grupo con cupo disponible|OK
START TRANSACTION;
INSERT INTO matricula.inscripcion (codigo_estudiante, id_grupo, estado)
VALUES ('20241009', 5, 'MATRICULADA');
SELECT id_inscripcion, codigo_estudiante, id_grupo, estado
FROM matricula.inscripcion
WHERE codigo_estudiante = '20241009' AND estado = 'MATRICULADA';
SELECT cupo_maximo, cupos_ocupados FROM oferta.grupo WHERE id_grupo = 5;
ROLLBACK;

-- @@CASO|P07|Cancelar dentro del plazo y liberar el cupo|OK
START TRANSACTION;
UPDATE matricula.inscripcion
SET estado = 'CANCELADA'
WHERE codigo_estudiante = '20241005' AND id_grupo = 6 AND estado = 'MATRICULADA';
SELECT estado, fecha_cancelacion
FROM matricula.inscripcion
WHERE codigo_estudiante = '20241005' AND id_grupo = 6;
SELECT cupos_ocupados FROM oferta.grupo WHERE id_grupo = 6;
ROLLBACK;

-- @@CASO|P08|Verificar un grupo agotado (sin cupos)|OK
SELECT id_grupo, codigo_asignatura, cupo_maximo, cupos_ocupados,
       (cupo_maximo - cupos_ocupados) AS cupos_disponibles
FROM oferta.grupo
WHERE id_grupo = 1;

-- @@CASO|N01|Asignatura que no pertenece al plan del estudiante|BLOQUEADA
INSERT INTO matricula.disponibilidad (codigo_estudiante, codigo_asignatura, codigo_periodo)
VALUES ('20241009', 'EM102', '2026-2');

-- @@CASO|N02|Prerrequisito no aprobado|BLOQUEADA
INSERT INTO matricula.disponibilidad (codigo_estudiante, codigo_asignatura, codigo_periodo)
VALUES ('20241003', 'IS284', '2026-2');

-- @@CASO|N03|Estudiante inactivo|BLOQUEADA
INSERT INTO matricula.disponibilidad (codigo_estudiante, codigo_asignatura, codigo_periodo)
VALUES ('20241007', 'IS105', '2026-2');

-- @@CASO|N04|Disponibilizar en un período que no está vigente|BLOQUEADA
INSERT INTO matricula.disponibilidad (codigo_estudiante, codigo_asignatura, codigo_periodo)
VALUES ('20241001', 'IS644', '2026-1');

-- @@CASO|N05|Matricular sin disponibilidad previa|BLOQUEADA
INSERT INTO matricula.inscripcion (codigo_estudiante, id_grupo, estado)
VALUES ('20241003', 2, 'MATRICULADA');

-- @@CASO|N06|Matricular en un grupo sin cupos|BLOQUEADA
INSERT INTO matricula.inscripcion (codigo_estudiante, id_grupo, estado)
VALUES ('20241004', 1, 'MATRICULADA');

-- @@CASO|N07|Cancelar dos veces la misma matrícula|BLOQUEADA
UPDATE matricula.inscripcion
SET estado = 'CANCELADA'
WHERE codigo_estudiante = '20241009' AND id_grupo = 5;

-- @@CASO|N08|Docente que supera su carga máxima de grupos|BLOQUEADA
INSERT INTO oferta.grupo (id_grupo, codigo_asignatura, codigo_periodo, codigo_docente,
                          numero_grupo, cupo_maximo, cupos_ocupados, horario)
VALUES (9, 'IS284', '2026-2', 'DOC02', '02', 10, 0, 'Sábado 08:00-10:00');
