-- Create Database
CREATE DATABASE netflixDB;

-- Use Database
USE netflixDB;

-- Create Table
CREATE TABLE series (
    NID INT PRIMARY KEY,
    Series_n VARCHAR(150),
    DOR VARCHAR(30),
    NOE INT,
    season INT,
    Director_n VARCHAR(150),
    Actor VARCHAR(150),
    Actress VARCHAR(150),
    category VARCHAR(50),
    Rating INT
);

-- Insert Records One by One

INSERT INTO series VALUES
(1, 'Lockeandkey', '01-01-2019', 28, 3, 'Ram kapoor', 'Tushar Malhotra', 'Deepika Padukone', 'horror', 90);

INSERT INTO series VALUES
(2, 'Squid Games', '11-05-2020', 8, 1, 'Maneet kaur', 'Harpreet Singh', 'Charanpreet kaur', 'Drama', 60);

INSERT INTO series VALUES
(3, 'Delhi crimes', '25-11-2022', 5, 1, 'Radha Kumari', 'Varun Dhawan', 'Kirti Sanon', 'action', 50);

INSERT INTO series VALUES
(4, 'Inception', '25-10-2020', 2, 2, 'Christopher Nolan', 'Leonardo DiCaprio', 'Ellen Page', 'action', 70);

INSERT INTO series VALUES
(5, 'Titanic', '19-07-2018', 4, 3, 'James Cameron', 'Leonardo DiCaprio', 'Kate Winslet', 'Suspense', 85);

INSERT INTO series VALUES
(6, 'The Godfather', '30-06-2012', 2, 2, 'Francis Ford Coppola', 'Marlon Brando', 'Diane Keaton', 'action', 55);

INSERT INTO series VALUES
(7, 'The Dark Knight', '10-06-2013', 3, 3, 'Christopher Nolan', 'Christian Bale', 'Maggie Gyllenhaal', 'Drama', 95);

INSERT INTO series VALUES
(8, 'Forrest Gump', '12-05-2017', 4, 4, 'Robert Zemeckis', 'Tom Hanks', 'Robin Wright', 'Suspense', 78);

INSERT INTO series VALUES
(9, 'Pulp Fiction', '20-08-2008', 5, 5, 'Quentin Tarantino', 'John Travolta', 'Uma Thurman', 'action', 85);

INSERT INTO series VALUES
(10, 'Schindlers List', '09-09-2009', 6, 6, 'Steven Spielberg', 'Liam Neeson', 'Embeth Davidtz', 'Suspense', 88);

INSERT INTO series VALUES
(11, 'The Shawshank Redemption', '25-02-2002', 7, 7, 'Frank Darabont', 'Tim Robbins', 'None', 'Drama', 65);

INSERT INTO series VALUES
(12, 'The Matrix', '15-11-2022', 8, 8, 'The Wachowskis', 'Keanu Reeves', 'Carrie-Anne Moss', 'action', 78);

INSERT INTO series VALUES
(13, 'Fight Club', '10-08-2008', 9, 9, 'David Fincher', 'Brad Pitt', 'Helena Bonham Carter', 'Suspense', 98);

INSERT INTO series VALUES
(14, 'Gladiator', '05-09-2012', 1, 1, 'Ridley Scott', 'Russell Crowe', 'Connie Nielsen', 'Drama', 83);

INSERT INTO series VALUES
(15, 'The Silence of the Lambs', '23-11-2023', 2, 2, 'Jonathan Demme', 'Anthony Hopkins', 'Jodie Foster', 'action', 81);

INSERT INTO series VALUES
(16, 'Jurassic Park', '12-07-2011', 3, 3, 'Steven Spielberg', 'Sam Neill', 'Laura Dern', 'Suspense', 92);

INSERT INTO series VALUES
(17, 'Avatar', '22-11-2023', 4, 4, 'James Cameron', 'Sam Worthington', 'Zoe Saldana', 'Drama', 76);

INSERT INTO series VALUES
(18, 'The Avengers', '20-11-2014', 5, 5, 'Joss Whedon', 'Robert Downey Jr.', 'Scarlett Johansson', 'action', 74);

INSERT INTO series VALUES
(19, 'Interstellar', '29-01-2014', 6, 6, 'Christopher Nolan', 'Matthew McConaughey', 'Anne Hathaway', 'Suspense', 75);

INSERT INTO series VALUES
(20, 'The Lord of the Rings', '30-03-2019', 7, 7, 'Peter Jackson', 'Elijah Wood', 'Liv Tyler', 'action', 90);