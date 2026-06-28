SELECT *
FROM teleseries;

SELECT table_name  
FROM information_schema.tables  
WHERE table_schema = 'public'
AND table_name LIKE 'reparto_soltera%';

INSERT INTO actores (nombre)
SELECT nombre  
FROM (
    SELECT nombre FROM reparto_soltera_otra_vez  
    UNION  
    SELECT nombre FROM reparto_papi_ricky  
) AS todos  
ON CONFLICT (nombre) DO NOTHING;

INSERT INTO reparto_actores (
    id_actor,
    id_teleserie,
    protagonico,
    sueldo,
    temporadas  
)
SELECT 
    a.id_actor,
    t.id_teleserie,
    s.protagonico,
    s.sueldo,
    s.temporadas  
FROM reparto_soltera_otra_vez s  
INNER JOIN actores a  
ON s.nombre = a.nombre  
INNER JOIN teleseries t  
ON t.nombre = 'Soltera otra vez';

INSERT INTO reparto_actores (
    id_actor,
    id_teleserie,
    protagonico,
    sueldo,
    temporadas  
)
SELECT 
    a.id_actor,
    t.id_teleserie,
    p.protagonico,
    p.sueldo,
    NULL  
FROM reparto_papi_ricky p  
INNER JOIN actores a  
ON p.nombre = a.nombre  
INNER JOIN teleseries t  
ON t.nombre = 'Papi Ricky';

SELECT *
FROM reparto_actores;

DELETE FROM reparto_actores  
WHERE id_reparto NOT IN (
    SELECT MIN(id_reparto)
    FROM reparto_actores  
    GROUP BY 
        id_actor,
        id_teleserie,
        protagonico,
        sueldo,
        temporadas  
);

SELECT 
    t.nombre AS teleserie,
    a.nombre AS actor,
    r.sueldo,
    r.protagonico  
FROM reparto_actores r  
INNER JOIN actores a  
ON r.id_actor = a.id_actor  
INNER JOIN teleseries t  
ON r.id_teleserie = t.id_teleserie  
WHERE r.protagonico = true  
ORDER BY t.nombre, a.nombre;

SELECT 
    t.nombre AS teleserie,
    a.nombre AS actor,
    r.sueldo,
    r.temporadas  
FROM reparto_actores r  
INNER JOIN actores a  
ON r.id_actor = a.id_actor  
INNER JOIN teleseries t  
ON r.id_teleserie = t.id_teleserie  
WHERE r.protagonico = true  
ORDER BY t.nombre, a.nombre;

SELECT 
    t.nombre AS teleserie,
    a.nombre AS actor,
    r.sueldo,
    COALESCE(r.temporadas, 0) AS temporadas  
FROM reparto_actores r  
INNER JOIN actores a  
ON r.id_actor = a.id_actor  
INNER JOIN teleseries t  
ON r.id_teleserie = t.id_teleserie  
WHERE r.protagonico = true  
ORDER BY t.nombre, a.nombre;