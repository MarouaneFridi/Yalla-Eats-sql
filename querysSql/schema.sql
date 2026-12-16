-- #CREATE database

CREATE DATABASE yalla_eats;

-- #CREATE type enum for type_cuisine
CREATE TYPE type_cuisine AS ENUM ('MAROCAINE', 'ITALIENNE', 'STREETFOOD', 'HEALTY', 'DESSERT'); 

-- #create table of restaurants

CREATE TABLE restaurants (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(20) NOT NULL UNIQUE,
    pseudo_gerant VARCHAR(20) NOT NULL,
    type_cuisine type_cuisine,
    ouvert BOOLEAN DEFAULT TRUE,
    date_inscription DATE DEFAULT CURRENT_DATE
);

-- #create type enum for categorie plats 

CREATE TYPE categorie_type AS ENUM (
    'Tajine',
    'Couscous',
    'Pastilla',
    'Pizza',
    'Burger',
    'Salade',
    'Dessert',
    'Boisson'
);

-- # create table of plats

CREATE TABLE plats (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(40) NOT NULL UNIQUE,
    categorie categorie_type NOT NULL,
    prix NUMERIC(4,2) NOT NULL CHECK(prix > 0),
    temps_preparation INT CHECK(temps_preparation > 0) NOT NULL,
    calories INT,
    nombre_commandes INT CHECK(nombre_commandes >= 0) DEFAULT 0,
    date_ajout DATE DEFAULT CURRENT_DATE,
    restaurant_id INT REFERENCES restaurants(id) ON DELETE CASCADE
);  


