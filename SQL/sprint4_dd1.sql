-- ============================================================================
-- Sprint 4 (DD1) - Script de migracion SQL para MySQL
-- FutbolWebApp - DataFlex 25.0 Web Mobile
-- ============================================================================
-- Seguro para re-ejecutar: usa INSERT IGNORE, nunca duplica filas.
-- Ejecutar en la base de datos "futbol" desde MySQL Workbench.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1) Tipo de codigo para las nacionalidades
--    Type = 'PAIS' (4 caracteres; cabe en varchar(10))
--    Comment = NULL (no se usa)
-- ----------------------------------------------------------------------------
INSERT IGNORE INTO codetype (Type, Description, Comment)
VALUES ('PAIS', 'Nacionalidades', NULL);

-- ----------------------------------------------------------------------------
-- 2) Codigos de nacionalidad en codemast
--    Code = codigo corto (varchar(10))  |  Description = gentilicio legible
--    El cWebCombo muestra Description y guarda Code en jugador/entrenador.
--    Escocés = SCO e Inglés = ENG para evitar colisiones; MZ = Mozambiqueño.
-- ----------------------------------------------------------------------------
INSERT IGNORE INTO codemast (Type, Code, Description) VALUES
 ('PAIS', 'DE',  'Alemán'),
 ('PAIS', 'AR',  'Argentino'),
 ('PAIS', 'BE',  'Belga'),
 ('PAIS', 'BR',  'Brasileño'),
 ('PAIS', 'CO',  'Colombiano'),
 ('PAIS', 'EG',  'Egipcio'),
 ('PAIS', 'SCO', 'Escocés'),
 ('PAIS', 'SI',  'Esloveno'),
 ('PAIS', 'ES',  'Español'),
 ('PAIS', 'FR',  'Francés'),
 ('PAIS', 'HU',  'Húngaro'),
 ('PAIS', 'ENG', 'Inglés'),
 ('PAIS', 'IT',  'Italiano'),
 ('PAIS', 'MZ',  'Mozambiqueño'),
 ('PAIS', 'NL',  'Neerlandés'),
 ('PAIS', 'NO',  'Noruego'),
 ('PAIS', 'PL',  'Polaco'),
 ('PAIS', 'PT',  'Portugués'),
 ('PAIS', 'UY',  'Uruguayo');

-- ----------------------------------------------------------------------------
-- 3) Migrar los registros existentes de gentilicio a codigo corto
--    Solo afecta a los valores que todavia estan en texto completo.
--    Se desactiva SQL_SAFE_UPDATES durante los UPDATE y se restaura despues.
-- ----------------------------------------------------------------------------
SET SQL_SAFE_UPDATES = 0;

UPDATE jugador
SET Nacionalidad = 'DE'  WHERE Nacionalidad = 'Alemán';
UPDATE jugador
SET Nacionalidad = 'AR'  WHERE Nacionalidad = 'Argentino';
UPDATE jugador
SET Nacionalidad = 'BE'  WHERE Nacionalidad = 'Belga';
UPDATE jugador
SET Nacionalidad = 'BR'  WHERE Nacionalidad = 'Brasileño';
UPDATE jugador
SET Nacionalidad = 'CO'  WHERE Nacionalidad = 'Colombiano';
UPDATE jugador
SET Nacionalidad = 'EG'  WHERE Nacionalidad = 'Egipcio';
UPDATE jugador
SET Nacionalidad = 'SCO' WHERE Nacionalidad = 'Escocés';
UPDATE jugador
SET Nacionalidad = 'SI'  WHERE Nacionalidad = 'Esloveno';
UPDATE jugador
SET Nacionalidad = 'ES'  WHERE Nacionalidad = 'Español';
UPDATE jugador
SET Nacionalidad = 'FR'  WHERE Nacionalidad = 'Francés';
UPDATE jugador
SET Nacionalidad = 'HU'  WHERE Nacionalidad = 'Húngaro';
UPDATE jugador
SET Nacionalidad = 'ENG' WHERE Nacionalidad = 'Inglés';
UPDATE jugador
SET Nacionalidad = 'IT'  WHERE Nacionalidad = 'Italiano';
UPDATE jugador
SET Nacionalidad = 'MZ'  WHERE Nacionalidad = 'Mozambiqueño';
UPDATE jugador
SET Nacionalidad = 'NL'  WHERE Nacionalidad = 'Neerlandés';
UPDATE jugador
SET Nacionalidad = 'NO'  WHERE Nacionalidad = 'Noruego';
UPDATE jugador
SET Nacionalidad = 'PL'  WHERE Nacionalidad = 'Polaco';
UPDATE jugador
SET Nacionalidad = 'PT'  WHERE Nacionalidad = 'Portugués';
UPDATE jugador
SET Nacionalidad = 'UY'  WHERE Nacionalidad = 'Uruguayo';

UPDATE entrenador
SET Nacionalidad = 'DE'  WHERE Nacionalidad = 'Alemán';
UPDATE entrenador
SET Nacionalidad = 'AR'  WHERE Nacionalidad = 'Argentino';
UPDATE entrenador
SET Nacionalidad = 'BE'  WHERE Nacionalidad = 'Belga';
UPDATE entrenador
SET Nacionalidad = 'BR'  WHERE Nacionalidad = 'Brasileño';
UPDATE entrenador
SET Nacionalidad = 'CO'  WHERE Nacionalidad = 'Colombiano';
UPDATE entrenador
SET Nacionalidad = 'EG'  WHERE Nacionalidad = 'Egipcio';
UPDATE entrenador
SET Nacionalidad = 'SCO' WHERE Nacionalidad = 'Escocés';
UPDATE entrenador
SET Nacionalidad = 'SI'  WHERE Nacionalidad = 'Esloveno';
UPDATE entrenador
SET Nacionalidad = 'ES'  WHERE Nacionalidad = 'Español';
UPDATE entrenador
SET Nacionalidad = 'FR'  WHERE Nacionalidad = 'Francés';
UPDATE entrenador
SET Nacionalidad = 'HU'  WHERE Nacionalidad = 'Húngaro';
UPDATE entrenador
SET Nacionalidad = 'ENG' WHERE Nacionalidad = 'Inglés';
UPDATE entrenador
SET Nacionalidad = 'IT'  WHERE Nacionalidad = 'Italiano';
UPDATE entrenador
SET Nacionalidad = 'MZ'  WHERE Nacionalidad = 'Mozambiqueño';
UPDATE entrenador
SET Nacionalidad = 'NL'  WHERE Nacionalidad = 'Neerlandés';
UPDATE entrenador
SET Nacionalidad = 'NO'  WHERE Nacionalidad = 'Noruego';
UPDATE entrenador
SET Nacionalidad = 'PL'  WHERE Nacionalidad = 'Polaco';
UPDATE entrenador
SET Nacionalidad = 'PT'  WHERE Nacionalidad = 'Portugués';
UPDATE entrenador
SET Nacionalidad = 'UY'  WHERE Nacionalidad = 'Uruguayo';

SET SQL_SAFE_UPDATES = 1;

-- ----------------------------------------------------------------------------
-- 4) Sincronizar el contador liga.Equipos con el numero real de equipos
--    (mantenido en adelante por Update/Backout en cequipoDataDictionary)
-- ----------------------------------------------------------------------------
SET SQL_SAFE_UPDATES = 0;

UPDATE liga l
SET l.Equipos = (SELECT COUNT(*) FROM equipo e WHERE e.LigaID = l.ID);

SET SQL_SAFE_UPDATES = 1;

-- ----------------------------------------------------------------------------
-- 5) Verificacion final
-- ----------------------------------------------------------------------------
-- SELECT Type, Code, Description FROM codemast WHERE Type = 'PAIS' ORDER BY Code;
-- SELECT ID, Nombre, Equipos, EquiposMax FROM liga ORDER BY ID;
-- SELECT DISTINCT Nacionalidad FROM jugador UNION SELECT DISTINCT Nacionalidad FROM entrenador;
