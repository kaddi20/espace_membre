CREATE DATABASE espace_member;
USE espace_member;

CREATE TABLE formation(
    id INT AUTO_INCREMENT PRIMARY KEY ,
    name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE member(
    id INT AUTO_INCREMENT PRIMARY KEY ,
    nom VARCHAR(50) NOT NULL ,
    prenom VARCHAR(50) NOT NULL ,
    email VARCHAR(50) UNIQUE NOT NULL ,
    password VARCHAR(255) NOT NULL ,
    formation_id INT NOT NULL ,
    FOREIGN KEY (formation_id) REFERENCES formation(id)
);

CREATE TABLE connexion(
    id INT AUTO_INCREMENT PRIMARY KEY,
    date_connexion DATETIME,
    member_id INT NOT NULL,
    FOREIGN KEY (member_id) REFERENCES member(id)
);