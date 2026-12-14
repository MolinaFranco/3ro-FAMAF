USE videogames;

-- 1 
DROP TABLE IF EXISTS reviews;
CREATE TABLE reviews (	id int UNIQUE PRIMARY KEY,
						`user` int,
						FOREIGN KEY (`user`) REFERENCES `user`(id),
						`game` int,
						FOREIGN KEY (game) REFERENCES game(id),
						`rating` decimal(2,1) NOT NULL,
						CHECK (rating >= 0 AND rating <=5),
						`comment` varchar(250),
						UNIQUE(`user`, game)
						);

-- 2
DELETE FROM reviews WHERE comment is NULL;
-- SELECT * FROM reviews WHERE comment IS NULL;
ALTER TABLE reviews MODIFY COLUMN comment varchar(250) NOT NULL;
-- INSERT INTO `reviews` (`id`, `user`, `game`, `rating`, `comment`) VALUES (10, 5, 550, '2.8', NULL);

-- 3

WITH 
ratingGames AS (SELECT gr.name, avg(r.rating)AVGRating
				FROM genre gr
				INNER JOIN game_genres gg ON gr.id = gg.genre 
				INNER JOIN game gm ON gg.game = gm.id 
				INNER JOIN reviews r ON r.game = gm.id 
				GROUP BY gr.id)
(SELECT name, AVGRating FROM ratingGames ORDER BY AVGRating DESC LIMIT 1)
UNION
(SELECT name, AVGRating FROM ratingGames ORDER BY AVGRating LIMIT 1);					

-- 4
ALTER TABLE `user` ADD COLUMN number_of_reviews int default(0) NOT NULL;

-- 5
DROP PROCEDURE IF EXISTS set_user_number_of_reviews; 
CREATE PROCEDURE set_user_number_of_reviews (IN usr int)
	UPDATE `user`
	SET number_of_reviews = (SELECT count(r.rating) 
							FROM `user` u 
							INNER JOIN review r 
							ON r.`user` = u.id 
							WHERE u.id = usr)
	WHERE u.id = usr

-- 6
DROP TRIGGER IF EXISTS increase_number_of_reviews;
CREATE TRIGGER increase_number_of_reviews 
AFTER INSERT ON reviews
FOR EACH ROW 
	UPDATE `user` u
	SET number_of_reviews = number_of_reviews+1
	WHERE u.id = NEW.`user`
;

-- 6.2
DROP TRIGGER IF EXISTS decrease_number_of_reviews;
CREATE TRIGGER decrease_number_of_reviews 
AFTER DELETE ON reviews
FOR EACH ROW 
	UPDATE `user` u
	SET number_of_reviews = number_of_reviews-1
	WHERE u.id = OLD.`user`
;

-- 7
SELECT c.name, avg(rating) AVGR
FROM (
		SELECT c.*
		FROM company c
		INNER JOIN developers d ON d.developer = c.id 
		INNER JOIN game g ON g.id = d.game
		GROUP BY c.name
		HAVING count(g.id)> 50
	) c
INNER JOIN developers d ON d.developer = c.id 
INNER JOIN game g ON g.id = d.game 
INNER JOIN reviews r ON r.game = g.id
GROUP BY c.name 
ORDER BY AVGR DESC 
LIMIT 5;

-- 8
CREATE ROLE moderator;
GRANT DELETE ON reviews TO moderator;	
GRANT UPDATE(comment) ON reviews TO moderator;
