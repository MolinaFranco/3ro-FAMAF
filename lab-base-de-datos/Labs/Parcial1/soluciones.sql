-- Molina Franco 44192153
-- Parcial 1 Bases de Datos Lab

USE olympics;

-- 1)
ALTER TABLE person ADD `total_medals` int DEFAULT 0;

-- 2)
UPDATE person p 
SET `total_medals` = (
	SELECT count(medal_id)
	FROM competitor_event ce
	INNER JOIN games_competitor gc ON gc.id = ce.competitor_id
	INNER JOIN medal m ON ce.medal_id = m.id
	WHERE p.id = gc.person_id AND m.medal_name NOT LIKE 'NA'
	GROUP BY p.id
);
			
-- testeando...
-- SELECT * FROM person p WHERE p.full_name LIKE 'Michael Fred%'; 
-- SELECT medal_name FROM medal; 
					
-- 3)
SELECT p.full_name nombre, m.medal_name medalla, count(m.id) cantidad
FROM person p
INNER JOIN games_competitor gc ON gc.person_id = p.id
INNER JOIN competitor_event ce ON ce.competitor_id = gc.id
INNER JOIN medal m ON ce.medal_id = m.id
INNER JOIN person_region pr ON pr.person_id = p.id
INNER JOIN noc_region nr ON nr.id = pr.region_id
WHERE m.medal_name NOT LIKE 'NA' 
AND nr.region_name LIKE 'Argentina'
GROUP BY p.full_name, m.medal_name
ORDER BY p.full_name;

-- testeando...
-- SELECT * 
-- FROM person p
-- INNER JOIN person_region pr ON pr.person_id = p.id
-- INNER JOIN noc_region nr ON nr.id = pr.region_id
-- where nr.region_name LIKE 'Argentina'
-- ORDER BY p.full_name;

-- 4)
SELECT s.sport_name deporte, count(m.id) cantidadMedallas
FROM person p
INNER JOIN games_competitor gc ON gc.person_id = p.id
INNER JOIN competitor_event ce ON ce.competitor_id = gc.id
INNER JOIN medal m ON ce.medal_id = m.id
INNER JOIN person_region pr ON pr.person_id = p.id
INNER JOIN noc_region nr ON nr.id = pr.region_id
INNER JOIN event e ON e.id = ce.event_id
INNER JOIN sport s ON e.sport_id = s.id
WHERE m.medal_name NOT LIKE 'NA' 
AND nr.region_name LIKE 'Argentina'
GROUP BY s.sport_name;

-- 5)

DROP VIEW IF EXISTS paicesmedallas;
CREATE VIEW paicesmedallas AS 
				(	SELECT nc.region_name region, m.medal_name medalla
					FROM  noc_region nc
					INNER JOIN person_region pr ON pr.region_id = nc.id
					INNER JOIN person p ON p.id = pr.person_id
					INNER JOIN games_competitor gc ON gc.person_id = p.id
					INNER JOIN competitor_event ce ON ce.competitor_id = gc.id
					INNER JOIN medal m ON ce.medal_id = m.id
					WHERE m.medal_name NOT LIKE 'NA'
					);
WITH 
medallasOro AS (SELECT region, count(medalla)TotalOro
				FROM paicesmedallas
				WHERE medalla LIKE 'Gold'
				GROUP BY region
				),
medallasPlata AS (SELECT region, count(medalla)TotalBronce
				FROM paicesmedallas
				WHERE medalla LIKE 'Silver'
				GROUP BY region
				),
medallasBronce AS (SELECT region, count(medalla)TotalPLata
				FROM paicesmedallas
				WHERE medalla LIKE 'Bronze'
				GROUP BY region
				)
SELECT o.region, TotalOro, TotalBronce, TotalPLata
FROM medallasOro o
INNER JOIN medallasPlata p ON o.region = p.region
INNER JOIN medallasBronce b ON o.region = b.region ;
	
-- cree la vista para tener esa coneccion enorme mas a mano
-- se podria repetir tres veces en los with pero no me parece	

-- 6)
WITH countryMedals AS (
	SELECT nc.region_name pais, count(ce.medal_id) total
	FROM noc_region nc
	INNER JOIN person_region pr ON pr.region_id = nc.id
	INNER JOIN person p ON p.id = pr.person_id
	INNER JOIN games_competitor gc ON gc.person_id = p.id
	INNER JOIN competitor_event ce ON ce.competitor_id = gc.id
	INNER JOIN medal m ON ce.medal_id = m.id
	WHERE m.medal_name NOT LIKE 'NA'
	GROUP BY pais)
(SELECT pais, total FROM countryMedals ORDER BY total DESC LIMIT 1)
union
(SELECT pais, total FROM countryMedals ORDER BY total LIMIT 1);


-- 7)
DROP TRIGGER IF EXISTS increase_number_of_medals;
CREATE TRIGGER increase_number_of_medals 
AFTER INSERT ON competitor_event
FOR EACH ROW 
	UPDATE person p
	SET total_medals = total_medals+1
	WHERE p.id = (SELECT gc.person_id
					FROM games_competitor gc
					WHERE gc.id = NEW.competitor_id);

-- 7.2)
DROP TRIGGER IF EXISTS decrease_number_of_medals;
CREATE TRIGGER decrease_number_of_medals 
AFTER DELETE ON competitor_event
FOR EACH ROW 
	UPDATE person p
	SET total_medals = total_medals-1
	WHERE p.id = (SELECT gc.person_id
					FROM games_competitor gc
					WHERE gc.id = old.competitor_id);

-- 8)
delimiter \\
CREATE FUNCTION IF NOT EXISTS idmedal(name varchar(50)) RETURNS int
DETERMINISTIC BEGIN DECLARE idreturn int;
	SELECT id INTO idreturn
	FROM medal
	WHERE medal_name LIKE name;
	RETURN idreturn;
END;
delimiter ;

delimiter \\
DROP PROCEDURE IF EXISTS add_new_medalists; 
CREATE PROCEDURE add_new_medalists(IN event_id int,
									IN g_id int, 
									IN s_id int, 
									IN b_id int)
	INSERT INTO competitor_event VALUES(event_id,g_id,idmedal('Gold'));
	INSERT INTO competitor_event VALUES(event_id,s_id,idmedal('Silver'));
	INSERT INTO competitor_event VALUES(event_id,b_id,idmedal('Bronze'));
delimiter ;

-- cree una funcion para no repetir codigo 
-- no se por que me da fallas al agregarle el begin y el end y al sacarlos funcion correctamente
-- testeando...
-- CALL add_new_medalists (1,1,1,1);
-- SELECT * FROM person p WHERE p.id = 1; 
-- SELECT * FROM games_competitor g WHERE g.id = 1;

-- 9)
CREATE ROLE organizer;
GRANT DELETE ON games TO organizer;
GRANT UPDATE(games_name) ON games TO organizer;
	







