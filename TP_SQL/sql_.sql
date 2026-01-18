DROP DATABASE IF EXISTS RestaurantDB;
CREATE DATABASE RestaurantDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE RestaurantDB;
CREATE TABLE Client (
    idClient INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    telephone VARCHAR(20)
);
CREATE TABLE TableRestaurant (
    idTable INT PRIMARY KEY AUTO_INCREMENT,
    numero INT UNIQUE NOT NULL, 
    capacite INT NOT NULL
);
CREATE TABLE Reservation (
    idReservation INT PRIMARY KEY AUTO_INCREMENT,
    idClient INT NOT NULL,
    idTable INT NOT NULL,
    dateReservation DATE NOT NULL,
    heure TIME NOT NULL,
    nombrePersonnes INT NOT NULL,
    FOREIGN KEY (idClient) REFERENCES Client(idClient),
    FOREIGN KEY (idTable) REFERENCES TableRestaurant(idTable)
);
INSERT INTO Client (nom, telephone) VALUES
('Sara', '0612345678'),
('Ahmed', '0798765432'),
('Hamza', '0555554444');
INSERT INTO TableRestaurant (numero, capacite) VALUES
(1, 2),
(2, 4),
(3, 6);
INSERT INTO Reservation (idClient, idTable, dateReservation, heure, nombrePersonnes) VALUES
(1, 2, '2025-12-10', '19:00:00', 3);
INSERT INTO Reservation (idClient, idTable, dateReservation, heure, nombrePersonnes) VALUES
(2, 1, '2025-12-10', '20:30:00', 2);
INSERT INTO Reservation (idClient, idTable, dateReservation, heure, nombrePersonnes) VALUES
(3, 3, '2025-12-11', '18:45:00', 5);
INSERT INTO Reservation (idClient, idTable, dateReservation, heure, nombrePersonnes) VALUES
(1, 1, '2025-12-12', '19:30:00', 2);
INSERT INTO Reservation (idClient, idTable, dateReservation, heure, nombrePersonnes) VALUES
(2, 3, '2025-12-12', '21:00:00', 4);
SELECT * FROM Client;
SELECT * FROM TableRestaurant;
SELECT * FROM Reservation;
SELECT R.*
FROM Reservation R
JOIN Client C ON R.idClient = C.idClient
WHERE C.nom = 'Sara';
SELECT *
FROM TableRestaurant
WHERE capacite >= 4;
SELECT
    C.nom AS 'Nom du Client',
    TR.numero AS 'Numéro de Table',
    R.dateReservation AS 'Date',
    R.heure AS 'Heure'
FROM Reservation R
JOIN Client C ON R.idClient = C.idClient
JOIN TableRestaurant TR ON R.idTable = TR.idTable;
SELECT *
FROM Reservation
ORDER BY dateReservation ASC, heure ASC;
SELECT
    C.nom AS 'Nom du Client',
    COUNT(R.idReservation) AS 'Nombre de Réservations'
FROM Client C
JOIN Reservation R ON C.idClient = R.idClient
GROUP BY C.idClient, C.nom
HAVING COUNT(R.idReservation) > 1;
SELECT
    dateReservation AS 'Jour',
    COUNT(idReservation) AS 'Total Réservations'
FROM Reservation
GROUP BY dateReservation
ORDER BY dateReservation;
