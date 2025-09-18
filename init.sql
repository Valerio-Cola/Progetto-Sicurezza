CREATE DATABASE IF NOT EXISTS testdb;
USE testdb;

-- Users 
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) NOT NULL
);

 
-- Aeroporti
CREATE TABLE airports (
    airport_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    country VARCHAR(50) NOT NULL,
    iata_code CHAR(3) UNIQUE NOT NULL,
    icao_code CHAR(4) UNIQUE NOT NULL
);

-- Compagnie Aeree
CREATE TABLE airlines (
    airline_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    iata_code CHAR(2) UNIQUE NOT NULL,
    icao_code CHAR(3) UNIQUE NOT NULL,
    country VARCHAR(50) NOT NULL
);

-- Aerei
CREATE TABLE airplanes (
    airplane_id INT PRIMARY KEY AUTO_INCREMENT,
    model VARCHAR(50) NOT NULL,
    manufacturer VARCHAR(50) NOT NULL,
    capacity INT NOT NULL
);

-- Voli
CREATE TABLE flights (
    flight_id INT PRIMARY KEY AUTO_INCREMENT,
    flight_number VARCHAR(10) NOT NULL,
    airline_id INT NOT NULL,
    airplane_id INT NOT NULL,
    departure_airport_id INT NOT NULL,
    arrival_airport_id INT NOT NULL,
    departure_time DATETIME NOT NULL,
    arrival_time DATETIME NOT NULL,
    FOREIGN KEY (airline_id) REFERENCES airlines(airline_id),
    FOREIGN KEY (airplane_id) REFERENCES airplanes(airplane_id),
    FOREIGN KEY (departure_airport_id) REFERENCES airports(airport_id),
    FOREIGN KEY (arrival_airport_id) REFERENCES airports(airport_id)
);

-- Passeggeri
CREATE TABLE passengers (
    passenger_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    passport_number VARCHAR(20) UNIQUE NOT NULL,
    nationality VARCHAR(50)
);

-- Prenotazioni
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    flight_id INT NOT NULL,
    passenger_id INT NOT NULL,
    seat_number VARCHAR(5),
    booking_date DATE NOT NULL,
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id),
    FOREIGN KEY (passenger_id) REFERENCES passengers(passenger_id)
);

INSERT INTO users (username, password, email) VALUES
('admin', 'adminpass', 'admin@example.com'),
('user1', 'user1pass', 'user1@example.com');

INSERT INTO airports (name, city, country, iata_code, icao_code) VALUES
('Leonardo da Vinci–Fiumicino Airport', 'Rome', 'Italy', 'FCO', 'LIRF'),
('John F. Kennedy International Airport', 'New York', 'USA', 'JFK', 'KJFK'),
('Heathrow Airport', 'London', 'UK', 'LHR', 'EGLL');

INSERT INTO airlines (name, iata_code, icao_code, country) VALUES
('Alitalia', 'AZ', 'AZA', 'Italy'),
('Delta Air Lines', 'DL', 'DAL', 'USA'),
('British Airways', 'BA', 'BAW', 'UK');

INSERT INTO airplanes (model, manufacturer, capacity) VALUES
('A320', 'Airbus', 180),
('B737', 'Boeing', 160),
('A380', 'Airbus', 525);

INSERT INTO flights (flight_number, airline_id, airplane_id, departure_airport_id, arrival_airport_id, departure_time, arrival_time) VALUES
('AZ123', 1, 1, 1, 2, '2025-08-10 09:00:00', '2025-08-10 12:00:00'),
('DL456', 2, 2, 2, 3, '2025-08-11 14:00:00', '2025-08-11 18:00:00'),
('BA789', 3, 3, 3, 1, '2025-08-12 08:00:00', '2025-08-12 11:30:00');

INSERT INTO passengers (first_name, last_name, passport_number, nationality) VALUES
('Mario', 'Rossi', 'X12345678', 'Italy'),
('Anna', 'Smith', 'Y98765432', 'USA'),
('Luca', 'Bianchi', 'Z11223344', 'Italy');

INSERT INTO bookings (flight_id, passenger_id, seat_number, booking_date) VALUES
(1, 1, '12A', '2025-07-01'),
(2, 2, '14B', '2025-07-02'),
(3, 3, '1C', '2025-07-03');
