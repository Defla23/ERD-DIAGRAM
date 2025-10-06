CREATE DATABASE MOVIE;


USE MOVIE;

CREATE TABLE actor (
    act_id INT PRIMARY KEY,
    act_fname CHAR(20),
    act_lname CHAR(20),
    act_gender CHAR(1)
);

SELECT * FROM actor;


CREATE TABLE director (
    dir_id INT PRIMARY KEY,
    dir_fname CHAR(20),
    dir_lname CHAR(20)
);


SELECT * FROM movie;

CREATE TABLE movie (
    mov_id INT PRIMARY KEY,
    mov_title CHAR(50),
    mov_year INT,
    mov_time DATETIME, 
    mov_lang CHAR(50),
    mov_date DATE,
    mov_country CHAR(10)
);


CREATE TABLE movie_cast (
    act_id INT,
    mov_id INT,
    role CHAR(30),
    PRIMARY KEY (act_id, mov_id), 
    FOREIGN KEY (act_id) REFERENCES actor(act_id),
    FOREIGN KEY (mov_id) REFERENCES movie(mov_id)
);


CREATE TABLE movie_direction (
    dir_id INT,
    mov_id INT,
    act_id INT,
    PRIMARY KEY (dir_id, mov_id, act_id), 
    FOREIGN KEY (dir_id) REFERENCES director(dir_id),
    FOREIGN KEY (mov_id) REFERENCES movie(mov_id),
    FOREIGN KEY (act_id) REFERENCES actor(act_id)
);

INSERT INTO actor (act_id, act_fname, act_lname, act_gender) VALUES
(101, 'Tom', 'Hanks', 'M'),
(102, 'Julia', 'Roberts', 'F'),
(103, 'Morgan', 'Freeman', 'M');

INSERT INTO director (dir_id, dir_fname, dir_lname) VALUES
(201, 'Steven', 'Spielberg'),
(202, 'Nora', 'Ephron'),
(203, 'Frank', 'Darabont');


SELECT * FROM actor;

INSERT INTO movie (mov_id, mov_title, mov_year, mov_time, mov_lang, mov_date, mov_country) VALUES
(301, 'Sleepless in Seattle', 1993, '01:45:00', 'English', '1993-06-25', 'USA'),
(302, 'The Shawshank Redemption', 1994, '02:22:00', 'English', '1994-09-23', 'USA'),
(303, 'Forrest Gump', 1994, '02:22:00', 'English', '1994-07-06', 'USA');

SELECT * FROM movie;

INSERT INTO movie_cast (act_id, mov_id, role) VALUES
(101, 303, 'Forrest Gump'),
(102, 301, 'Annie Reed'),
(103, 302, 'Ellis "Red" Redding'),
(101, 301, 'Sam Baldwin'); 

INSERT INTO movie_direction (dir_id, mov_id, act_id) VALUES
(202, 301, 101),
(203, 302, 103), 
(201, 303, 101); 

SELECT
    mov_title,
    mov_date
FROM
    movie
WHERE
    mov_year = 1994;

SELECT
    T2.mov_title
FROM
    director AS T1
INNER JOIN
    movie_direction AS T3 ON T1.dir_id = T3.dir_id
INNER JOIN
    movie AS T2 ON T3.mov_id = T2.mov_id
WHERE
    T1.dir_fname = 'Nora' AND T1.dir_lname = 'Ephron';

SELECT * FROM movie;

UPDATE movie
SET
    mov_time = '02:20:00'
WHERE
    mov_title = 'Forrest Gump';

UPDATE movie
SET
    mov_LANG = 'Kiswahili'
WHERE
    mov_title = 'Forrest Gump';

SELECT
    mov_year,
    COUNT(mov_id) AS Number_of_Movies
FROM
    movie
GROUP BY
    mov_year
ORDER BY
    mov_year DESC;

Delete  FROM movie
WHERE mov_id = 301;

SELECT
    *
FROM
    movie
WHERE
    mov_lang = 'English';