-- Ejecutar en una base vacía.
CREATE TABLE talleres (id INTEGER PRIMARY KEY, nombre TEXT NOT NULL, plazas INTEGER NOT NULL);
INSERT INTO talleres VALUES (1,'Redes',2),(2,'Sistemas',0);
BEGIN;
UPDATE talleres SET plazas=plazas-1 WHERE id=1 AND plazas>0;
SELECT plazas FROM talleres WHERE id=1;
ROLLBACK;
-- Tras cancelar deben quedar dos plazas.
SELECT plazas FROM talleres WHERE id=1;
BEGIN;
UPDATE talleres SET plazas=plazas-1 WHERE id=1 AND plazas>0;
UPDATE talleres SET plazas=plazas-1 WHERE id=2 AND plazas>0;
COMMIT;
SELECT nombre,plazas FROM talleres ORDER BY id;
SELECT SUM(plazas) AS disponibles FROM talleres;
