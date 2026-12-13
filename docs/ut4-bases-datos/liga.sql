-- =====================================================================
-- Liga del recreo · base de datos de ejemplo de la UT4 (TIC II)
-- Liga de fútbol sala del recreo: equipos, jugadores, partidos y goles.
-- Todos los datos son INVENTADOS.
--
-- Para regenerar liga.db desde cero: abre una base de datos vacía y
-- ejecuta este archivo completo.
-- =====================================================================

PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS goles;
DROP TABLE IF EXISTS partidos;
DROP TABLE IF EXISTS jugadores;
DROP TABLE IF EXISTS equipos;

-- Un equipo por grupo de clase
CREATE TABLE equipos (
  id      INTEGER PRIMARY KEY,
  nombre  TEXT    NOT NULL UNIQUE,
  curso   TEXT    NOT NULL,
  color   TEXT
);

-- Cada jugador pertenece a un equipo (relación 1:N)
CREATE TABLE jugadores (
  id         INTEGER PRIMARY KEY,
  nombre     TEXT    NOT NULL,
  dorsal     INTEGER NOT NULL CHECK (dorsal BETWEEN 1 AND 99),
  posicion   TEXT    NOT NULL CHECK (posicion IN ('portero', 'cierre', 'ala', 'pívot')),
  equipo_id  INTEGER NOT NULL REFERENCES equipos (id),
  UNIQUE (equipo_id, dorsal)
);

-- Cada partido enfrenta a dos equipos distintos
CREATE TABLE partidos (
  id               INTEGER PRIMARY KEY,
  jornada          INTEGER NOT NULL CHECK (jornada >= 1),
  fecha            TEXT    NOT NULL,
  local_id         INTEGER NOT NULL REFERENCES equipos (id),
  visitante_id     INTEGER NOT NULL REFERENCES equipos (id),
  goles_local      INTEGER NOT NULL DEFAULT 0 CHECK (goles_local >= 0),
  goles_visitante  INTEGER NOT NULL DEFAULT 0 CHECK (goles_visitante >= 0),
  CHECK (local_id <> visitante_id)
);

-- Cada gol lo marca un jugador en un partido: relación N:M entre
-- jugadores y partidos, con el minuto como dato propio
CREATE TABLE goles (
  id          INTEGER PRIMARY KEY,
  partido_id  INTEGER NOT NULL REFERENCES partidos (id),
  jugador_id  INTEGER NOT NULL REFERENCES jugadores (id),
  minuto      INTEGER NOT NULL CHECK (minuto BETWEEN 1 AND 30)
);

INSERT INTO equipos (id, nombre, curso, color) VALUES
  (1, 'Los Galácticos de 1ºA', '1º ESO A', 'azul'),
  (2, 'Tercera Planta FC', '2º ESO B', 'verde'),
  (3, 'Aula 12', '3º ESO A', 'naranja'),
  (4, 'Rayo del Recreo', '4º ESO B', 'rojo'),
  (5, 'Deportivo Cafetería', '1º Bachillerato', 'negro'),
  (6, 'Atlético Patio', '2º ESO A', 'blanco');

INSERT INTO jugadores (id, nombre, dorsal, posicion, equipo_id) VALUES
  (1, 'Hugo Martín', 1, 'portero', 1),
  (2, 'Lucía Sanz', 11, 'cierre', 1),
  (3, 'Mateo Rubio', 17, 'ala', 1),
  (4, 'Daniela Gil', 21, 'ala', 1),
  (5, 'Leo Pastor', 8, 'pívot', 1),
  (6, 'Martina Vidal', 1, 'portero', 2),
  (7, 'Álex Herrero', 18, 'cierre', 2),
  (8, 'Sara Calvo', 14, 'ala', 2),
  (9, 'Pablo Cuesta', 19, 'ala', 2),
  (10, 'Vega Prieto', 16, 'pívot', 2),
  (11, 'Iker Lozano', 1, 'portero', 3),
  (12, 'Noa Garrido', 4, 'cierre', 3),
  (13, 'Marcos Ibáñez', 5, 'ala', 3),
  (14, 'Carla Benito', 11, 'ala', 3),
  (15, 'Adrián Mora', 16, 'pívot', 3),
  (16, 'Julia Fuentes', 1, 'portero', 4),
  (17, 'Bruno Arias', 22, 'cierre', 4),
  (18, 'Alba Crespo', 16, 'ala', 4),
  (19, 'Gonzalo Vicente', 11, 'ala', 4),
  (20, 'Irene Lorenzo', 7, 'pívot', 4),
  (21, 'Mario Soler', 1, 'portero', 5),
  (22, 'Paula Esteban', 9, 'cierre', 5),
  (23, 'Nico Cabrera', 12, 'ala', 5),
  (24, 'Elena Marcos', 17, 'ala', 5),
  (25, 'Rubén Peña', 21, 'pívot', 5),
  (26, 'Claudia Román', 1, 'portero', 6),
  (27, 'Diego Pascual', 11, 'cierre', 6),
  (28, 'Aitana Bravo', 18, 'ala', 6),
  (29, 'Óscar Velasco', 10, 'ala', 6),
  (30, 'Inés Durán', 15, 'pívot', 6);

INSERT INTO partidos (id, jornada, fecha, local_id, visitante_id, goles_local, goles_visitante) VALUES
  (1, 1, '2026-10-06', 1, 6, 1, 2),
  (2, 1, '2026-10-07', 2, 5, 4, 4),
  (3, 1, '2026-10-08', 3, 4, 0, 1),
  (4, 2, '2026-10-20', 5, 1, 0, 5),
  (5, 2, '2026-10-21', 4, 6, 3, 3),
  (6, 2, '2026-10-22', 3, 2, 3, 1),
  (7, 3, '2026-11-03', 1, 4, 4, 3),
  (8, 3, '2026-11-04', 5, 3, 0, 3),
  (9, 3, '2026-11-05', 6, 2, 3, 3),
  (10, 4, '2026-11-17', 3, 1, 3, 4),
  (11, 4, '2026-11-18', 2, 4, 2, 3),
  (12, 4, '2026-11-19', 6, 5, 1, 1),
  (13, 5, '2026-12-01', 1, 2, 3, 3),
  (14, 5, '2026-12-02', 3, 6, 0, 0),
  (15, 5, '2026-12-03', 4, 5, 3, 2);

INSERT INTO goles (id, partido_id, jugador_id, minuto) VALUES
  (1, 1, 29, 13),
  (2, 1, 29, 15),
  (3, 1, 2, 23),
  (4, 2, 9, 4),
  (5, 2, 25, 9),
  (6, 2, 10, 13),
  (7, 2, 25, 16),
  (8, 2, 25, 19),
  (9, 2, 10, 20),
  (10, 2, 9, 26),
  (11, 2, 24, 26),
  (12, 3, 20, 27),
  (13, 4, 5, 4),
  (14, 4, 4, 5),
  (15, 4, 4, 8),
  (16, 4, 3, 20),
  (17, 4, 4, 22),
  (18, 5, 20, 10),
  (19, 5, 18, 13),
  (20, 5, 30, 13),
  (21, 5, 29, 16),
  (22, 5, 20, 18),
  (23, 5, 29, 21),
  (24, 6, 12, 5),
  (25, 6, 13, 9),
  (26, 6, 15, 20),
  (27, 6, 10, 26),
  (28, 7, 4, 7),
  (29, 7, 18, 15),
  (30, 7, 3, 16),
  (31, 7, 19, 22),
  (32, 7, 4, 25),
  (33, 7, 5, 26),
  (34, 7, 20, 27),
  (35, 8, 14, 6),
  (36, 8, 15, 9),
  (37, 8, 15, 26),
  (38, 9, 7, 1),
  (39, 9, 29, 7),
  (40, 9, 10, 14),
  (41, 9, 28, 16),
  (42, 9, 30, 21),
  (43, 9, 8, 30),
  (44, 10, 4, 1),
  (45, 10, 13, 4),
  (46, 10, 4, 9),
  (47, 10, 5, 21),
  (48, 10, 5, 25),
  (49, 10, 12, 26),
  (50, 10, 14, 27),
  (51, 11, 10, 5),
  (52, 11, 18, 14),
  (53, 11, 9, 16),
  (54, 11, 20, 17),
  (55, 11, 20, 20),
  (56, 12, 25, 17),
  (57, 12, 30, 30),
  (58, 13, 9, 3),
  (59, 13, 2, 4),
  (60, 13, 7, 12),
  (61, 13, 5, 13),
  (62, 13, 5, 17),
  (63, 13, 10, 30),
  (64, 15, 18, 4),
  (65, 15, 20, 15),
  (66, 15, 19, 15),
  (67, 15, 23, 19),
  (68, 15, 24, 26);
