create database AnimeVerse;
use AnimeVerse;

create table Studios(
Studio_id int primary key auto_increment,
Studio_name varchar(500) unique not null,
Country varchar(150) default "Japan"
);
desc studios;

create table Anime (
Anime_id int primary key auto_increment,
Title varchar (500) unique not null,
Studio_id int,
`release date` date,
Episodes int not null,
`Status` varchar(100) default "Completed",
foreign key (Studio_id) references Studios (Studio_id)
on update cascade
on delete cascade,
check (episodes>0),
check (`status` in("Completed", "Ongoing", "Upcoming"))
);
desc Anime;

CREATE TABLE Genres (
genre_id INT PRIMARY KEY AUTO_INCREMENT,
genre_name VARCHAR(50) NOT NULL UNIQUE
);
desc Genres;

CREATE TABLE Anime_Genres (
anime_id INT,
genre_id INT,
PRIMARY KEY (anime_id, genre_id),
FOREIGN KEY (anime_id)
REFERENCES Anime(anime_id)
on update cascade
on delete cascade,
FOREIGN KEY (genre_id)
REFERENCES Genres(genre_id)
on update cascade
on delete cascade
);
desc Anime_Genres;

CREATE TABLE Users (
user_id INT PRIMARY KEY AUTO_INCREMENT,
username VARCHAR(50) NOT NULL UNIQUE,
country VARCHAR(50),
join_date DATE NOT NULL
);
desc Users;

CREATE TABLE Ratings (
rating_id INT PRIMARY KEY AUTO_INCREMENT,
user_id INT NOT NULL,
anime_id INT NOT NULL,
score DECIMAL(3,1) NOT NULL,
rating_date DATE NOT NULL,
FOREIGN KEY (user_id) REFERENCES Users(user_id)
on update cascade
on delete cascade,
FOREIGN KEY (anime_id) REFERENCES Anime(anime_id)
on update cascade
on delete cascade,
UNIQUE (user_id, anime_id),
CHECK (score BETWEEN 1 AND 10)
);
desc Ratings;

CREATE TABLE Watch_History (
watch_id INT PRIMARY KEY AUTO_INCREMENT,
user_id INT NOT NULL,
anime_id INT NOT NULL,
episodes_watched INT DEFAULT 0,
watch_status VARCHAR(20) DEFAULT 'Watching',
last_watched DATE,
FOREIGN KEY (user_id) REFERENCES Users(user_id)
on update cascade
on delete cascade,
FOREIGN KEY (anime_id) REFERENCES Anime(anime_id)
on update cascade
on delete cascade,
UNIQUE (user_id, anime_id),
CHECK (episodes_watched >= 0),
CHECK (watch_status IN('Plan to Watch', 'Watching', 'Completed', 'Dropped'))
);
desc Watch_History;

CREATE TABLE Characters (
character_id INT PRIMARY KEY AUTO_INCREMENT,
character_name VARCHAR(100) NOT NULL,
anime_id INT NOT NULL,
role_type VARCHAR(20) DEFAULT 'Supporting',
FOREIGN KEY (anime_id) REFERENCES Anime(anime_id)
on update cascade
on delete cascade,
CHECK (role_type IN ('Main', 'Supporting', 'Antagonist'))
);
desc characters;

INSERT INTO Studios (studio_name, country) VALUES
('Ufotable', 'Japan'),
('Madhouse', 'Japan'),
('MAPPA', 'Japan'),
('Bones', 'Japan'),
('Wit Studio', 'Japan'),
('Toei Animation', 'Japan'),
('Pierrot', 'Japan'),
('TMS Entertainment', 'Japan');
select * from Studios;

INSERT INTO Anime
(title, studio_id, `release date`, episodes, status)
VALUES
('Demon Slayer', 1, '2019-04-06', 26, 'Completed'),
('Death Note', 2, '2006-10-04', 37, 'Completed'),
('Jujutsu Kaisen', 3, '2020-10-03', 47, 'Completed'),
('Fullmetal Alchemist: Brotherhood', 4, '2009-04-05', 64, 'Completed'),
('Attack on Titan', 5, '2013-04-07', 87, 'Completed'),
('One Punch Man', 2, '2015-10-05', 24, 'Completed'),
('Chainsaw Man', 3, '2022-10-12', 12, 'Completed'),
('Mob Psycho 100', 4, '2016-07-12', 37, 'Completed'),
('One Piece', 5, '1999-10-20', 1000, 'Ongoing'),
('Naruto', 4, '2002-10-03', 220, 'Completed'),
('Bleach', 2, '2004-10-05', 366, 'Completed'),
('My Hero Academia', 4, '2016-04-03', 13, 'Completed'),
('Dr. Stone', 5, '2019-07-05', 24, 'Completed');
select * from Anime;

INSERT INTO Genres (genre_name) VALUES
('Action'), ('Adventure'), ('Fantasy'),
('Thriller'), ('Supernatural'), ('Comedy');
select * from Genres;

INSERT INTO Anime_Genres (anime_id, genre_id) VALUES
(1,1), (1,2), (1,3),
(2,4), (2,5),
(3,1), (3,5),
(4,1), (4,2), (4,3),
(5,1), (5,2), (5,4),
(6,1), (6,6),
(7,1), (7,5),
(8,1), (8,5), (8,6),
(9,1), (9,2), (9,6),
(10,1), (10,2),
(11,1), (11,5),
(12,1), (12,2),
(13,2), (13,6);
select * from Anime_Genres;

INSERT INTO Users
(user_id, username, country, join_date)
VALUES
(1, 'senku_fan', 'India', '2025-01-10'),
(2, 'animeaddict', 'Japan', '2025-02-14'),
(3, 'moonbreather', 'India', '2025-03-01'),
(4, 'otaku_07', 'USA', '2025-04-20'),
(5, 'pixel_samurai', 'UK', '2025-05-12'),
(6, 'manga_maniac', 'India', '2025-06-18');
select * from users;

INSERT INTO Ratings
(rating_id, user_id, anime_id, score, rating_date)
VALUES
(1, 1, 1, 9.0, '2025-02-01'),
(2, 2, 1, 8.0, '2025-03-10'),
(3, 1, 2, 8.5, '2025-02-05'),
(4, 3, 2, 9.5, '2025-04-01'),
(5, 1, 3, 9.5, '2025-02-10'),
(6, 3, 3, 8.0, '2025-04-05'),
(7, 2, 4, 10.0, '2025-03-15'),
(8, 4, 4, 9.0, '2025-05-01'),
(9, 2, 5, 9.5, '2025-03-20'),
(10, 4, 5, 8.5, '2025-05-03'),
(11, 4, 6, 8.0, '2025-05-09'),
(12, 5, 6, 7.5, '2025-06-07'),
(13, 3, 7, 9.0, '2025-04-12'),
(14, 6, 7, 8.5, '2025-07-05'),
(15, 5, 8, 9.0, '2025-06-10'),
(16, 6, 8, 9.5, '2025-07-08'),
(17, 1, 9, 10.0, '2025-08-01'),
(18, 2, 9, 9.0, '2025-08-05'),
(19, 3, 10, 9.0, '2025-08-10'),
(20, 4, 10, 8.5, '2025-08-15'),
(21, 5, 11, 9.5, '2025-09-01'),
(22, 6, 11, 8.5, '2025-09-05'),
(23, 1, 12, 8.5, '2025-09-10'),
(24, 4, 12, 9.0, '2025-09-15'),
(25, 2, 13, 9.5, '2025-10-01'),
(26, 3, 13, 9.0, '2025-10-05');
select * from Ratings;

INSERT INTO Watch_History
(watch_id, user_id, anime_id, episodes_watched,
 watch_status, last_watched) 
 VALUES
(1, 1, 1, 26, 'Completed', '2025-02-01'),
(2, 1, 3, 20, 'Watching', '2025-02-10'),
(3, 2, 4, 64, 'Completed', '2025-03-15'),
(4, 2, 5, 87, 'Completed', '2025-03-20'),
(5, 3, 2, 37, 'Completed', '2025-04-01'),
(6, 3, 7, 6, 'Watching', '2025-04-12'),
(7, 4, 5, 87, 'Completed', '2025-05-03'),
(8, 4, 6, 12, 'Watching', '2025-05-09'),
(9, 5, 1, 26, 'Completed', '2025-06-01'),
(10, 5, 8, 20, 'Watching', '2025-06-10'),
(11, 6, 3, 47, 'Completed', '2025-07-01'),
(12, 6, 7, 12, 'Completed', '2025-07-05'),
(13, 1, 9, 150, 'Watching', '2025-08-01'),
(14, 2, 10, 100, 'Watching', '2025-08-05'),
(15, 3, 11, 50, 'Watching', '2025-08-10'),
(16, 4, 12, 13, 'Completed', '2025-08-15'),
(17, 5, 13, 24, 'Completed', '2025-09-01'),
(18, 6, 9, 80, 'Watching', '2025-09-05'),
(19, 2, 12, 8, 'Watching', '2025-09-10'),
(20, 1, 13, 12, 'Watching', '2025-09-15');
select * from Watch_History;

INSERT INTO Characters
(character_id, character_name, anime_id, role_type)
VALUES
(1, 'Tanjiro Kamado', 1, 'Main'),
(2, 'Nezuko Kamado', 1, 'Main'),
(3, 'Light Yagami', 2, 'Main'),
(4, 'L', 2, 'Main'),
(5, 'Yuji Itadori', 3, 'Main'),
(6, 'Satoru Gojo', 3, 'Main'),
(7, 'Edward Elric', 4, 'Main'),
(8, 'Roy Mustang', 4, 'Supporting'),
(9, 'Eren Yeager', 5, 'Main'),
(10, 'Levi Ackerman', 5, 'Supporting'),
(11, 'Saitama', 6, 'Main'),
(12, 'Denji', 7, 'Main'),
(13, 'Power', 7, 'Supporting'),
(14, 'Shigeo Kageyama', 8, 'Main'),
(15, 'Monkey D. Luffy', 9, 'Main'),
(16, 'Roronoa Zoro', 9, 'Supporting'),
(17, 'Naruto Uzumaki', 10, 'Main'),
(18, 'Sasuke Uchiha', 10, 'Supporting'),
(19, 'Ichigo Kurosaki', 11, 'Main'),
(20, 'Rukia Kuchiki', 11, 'Supporting'),
(21, 'Izuku Midoriya', 12, 'Main'),
(22, 'Katsuki Bakugo', 12, 'Supporting'),
(23, 'Senku Ishigami', 13, 'Main'),
(24, 'Taiju Oki', 13, 'Supporting');
select * from Characters;

-- Basic Queries
select title,episodes from anime;

select title, `release date` from anime where `release date` < '2015-01-01';

select title,episodes from anime where episodes between 1 and 30;

select title from anime where title like "%Man%";

select title, episodes, `status` from anime
where `status` = "Completed" and episodes >= 20
order by episodes desc
limit 5;

select title, episodes from anime
where episodes < 20 or episodes >100;

select title, `status` from anime
where `status` in ("Completed","Ongoing");

select title, episodes from anime
where episodes > any (select episodes from anime where studio_id=1);

select title, episodes from anime
where episodes > all (select episodes from anime where studio_id=1);

-- Joins
select a.title, s.studio_name
from Anime a
inner join studios s
on a.studio_id=s.studio_id;

select a.title, group_concat(g.genre_name) as Genre
from anime a
join anime_genres ag
on a.anime_id=ag.anime_id
join genres g
on ag.genre_id=g.genre_id
GROUP BY a.anime_id, a.title;

SELECT u.username, a.title, r.score
FROM Ratings r
JOIN Users u
    ON r.user_id = u.user_id
JOIN Anime a
    ON r.anime_id = a.anime_id;

SELECT a.title, c.character_name
FROM Anime a
INNER JOIN Characters c
    ON a.anime_id = c.anime_id;

SELECT u.username, a.title
FROM Watch_History wh
INNER JOIN Users u
    ON wh.user_id = u.user_id
INNER JOIN Anime a
    ON wh.anime_id = a.anime_id;

SELECT COUNT(*) AS total_anime
FROM Anime;

SELECT s.studio_name, COUNT(a.anime_id) AS total_anime
FROM Studios s
LEFT JOIN Anime a
    ON s.studio_id = a.studio_id
GROUP BY s.studio_id, s.studio_name;

SELECT s.studio_name, COUNT(a.anime_id) AS total_anime
FROM Studios s
INNER JOIN Anime a
    ON s.studio_id = a.studio_id
GROUP BY s.studio_id, s.studio_name
HAVING COUNT(a.anime_id) > 1;

SELECT title, episodes,
       RANK() OVER (ORDER BY episodes DESC) AS episode_rank
FROM Anime;

SELECT title, episodes
FROM Anime
WHERE episodes > (
    SELECT AVG(episodes)
    FROM Anime
);


SELECT title, episodes
FROM Anime
WHERE episodes = (
    SELECT MAX(episodes)
    FROM Anime
);

SELECT username
FROM Users
WHERE user_id IN (
    SELECT user_id
    FROM Ratings
);

SELECT DISTINCT u.username
FROM Users u
JOIN Ratings r
    ON u.user_id = r.user_id
WHERE r.score > (
    SELECT AVG(score)
    FROM Ratings
);

SELECT title, `release date`, episodes
FROM Anime
ORDER BY `release date` DESC;


ALTER TABLE Anime ADD COLUMN popularity INT;
desc Anime;

ALTER TABLE Anime MODIFY COLUMN popularity DECIMAL(5,2);

UPDATE Anime
SET `status` = 'Completed'
WHERE title = 'Dr. Stone';
select* from anime;

UPDATE Anime
SET episodes = 24
WHERE title = 'Jujutsu Kaisen';

ALTER TABLE Anime DROP COLUMN popularity_score;