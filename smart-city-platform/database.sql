-- database.sql
-- SQLite schema + seed data for the Smart City microservices
PRAGMA foreign_keys = ON;

-- CITIZENS
DROP TABLE IF EXISTS citizens;
CREATE TABLE citizens (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  password TEXT NOT NULL,
  isAsthmatic INTEGER NOT NULL DEFAULT 0
);

INSERT INTO citizens (id, name, email, password, isAsthmatic) VALUES
(1,'Mohamed Ali Ben Salem','med.ali@tunis.tn','1234',1),
(2,'Fatma Zahra Trabelsi','fatma.z@tunis.tn','1234',0),
(3,'Youssef Garbi','youssef@tunis.tn','1234',0);

-- TRANSPORTS
DROP TABLE IF EXISTS transports;
CREATE TABLE transports (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  type TEXT,
  line TEXT,
  status TEXT,
  destination TEXT,
  stops TEXT -- JSON text array
);

-- --- INSERTION DES TRANSPORTS POUR LES 20 VILLES ---

-- 1. Tunis Centre
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Metro Leger','Ligne 1','A l''heure','Tunis Centre','["Bab Alioua","Place Barcelone","Place de la Republique"]'),
('Bus','Ligne 38','Trafic Dense','Tunis Centre','["Mourouj 4","Boulevard 9 Avril","Bab Saadoun"]');

-- 2. Bab Souika
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Bus','Ligne 22','Trafic Dense','Bab Souika','["Place Barcelone","La Kasbah","Bab Souika Station"]'),
('Taxi Collectif','Station Bab Souika','Disponible','Bab Souika','["Bab Saadoun","Bab El Khadra","Bab Souika"]');

-- 3. Bab Saadoun
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Metro Leger','Ligne 4','A l''heure','Bab Saadoun','["Bardo","Bouchoucha","Bab Saadoun"]'),
('Bus','Ligne 50','Retard 5 min','Bab Saadoun','["Centre Ville","Melassine","Bab Saadoun"]');

-- 4. Bab El Khadra
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Metro Leger','Ligne 2','A l''heure','Bab El Khadra','["Place de la Republique","Bab El Khadra","Jardin Thameur"]'),
('Bus','Ligne 12','Disponible','Bab El Khadra','["Layette","Avenue de la Liberte","Bab El Khadra"]');

-- 5. El Kabaria
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Metro Leger','Ligne 1','A l''heure','El Kabaria','["Bab Alioua","El Kabaria 1","El Kabaria 2"]'),
('Bus','Ligne 32','Retard 10 min','El Kabaria','["Place Barcelone","Sidi Bechir","El Kabaria Centre"]');

-- 6. El Ouardia
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Metro Leger','Ligne 6','A l''heure','El Ouardia','["Bab Alioua","Cite Ibn Khaldoun","El Ouardia 6"]'),
('Taxi Collectif','Station Alioua','Disponible','El Ouardia','["Gare Barcelone","Montfleury","El Ouardia"]');

-- 7. Cité El Khadra
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Metro Leger','Ligne 2','A l''heure','Cité El Khadra','["Jardin Thameur","Palestin","Cite El Khadra"]'),
('Bus','Ligne 10','Trafic Fluide','Cité El Khadra','["Charguia","Aeroport","Cite El Khadra"]');

-- 8. Cité Ibn Khaldoun
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Metro Leger','Ligne 3','Retard 5 min','Cité Ibn Khaldoun','["Bab Saadoun","Meftah Saadallah","Cite Ibn Khaldoun"]'),
('Bus','Ligne 515','A l''heure','Cité Ibn Khaldoun','["Tunis Marine","Ras Tabia","Cite Ibn Khaldoun"]');

-- 9. El Menzah
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Metro Leger','Ligne 2','A l''heure','El Menzah','["Cite Sportive","Menzah 1","Menzah 6"]'),
('Bus','Ligne 514','A l''heure','El Menzah','["Centre Urbain Nord","Menzah 5","Menzah 9"]');

-- 10. Mutuelleville
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Bus','Ligne 20','A l''heure','Mutuelleville','["Parc Belvedere","Notre Dame","Mutuelleville"]'),
('Taxi','Station Belvedere','Disponible','Mutuelleville','["Place Pasteur","Hotel Sheraton","Mutuelleville"]');

-- 11. Le Bardo
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Metro Leger','Ligne 4','A l''heure','Le Bardo','["Bab Saadoun","Bardo Centre","Denden"]'),
('Bus','Ligne 28','Trafic Fluide','Le Bardo','["Gare Tunis","Melassine","Musee du Bardo"]');

-- 12. El Omrane
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Bus','Ligne 15','Retard 15 min','El Omrane','["Bab Saadoun","France Ville","El Omrane Superieur"]'),
('Taxi Collectif','Romana','Disponible','El Omrane','["Campus Universitaire","Ras Tabia","El Omrane"]');

-- 13. El Hrairia
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Train Banlieue','Ligne A','A l''heure','El Hrairia','["Tunis Ville","Melassine","El Hrairia"]'),
('Bus','Ligne 44','Surcharge','El Hrairia','["Bab Alioua","Zahrouni","El Hrairia"]');

-- 14. Sidi Hassine
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Bus','Ligne 33','Trafic Dense','Sidi Hassine','["Place Barcelone","Sebkha","Sidi Hassine Centre"]'),
('Taxi Collectif','Place Barcelone','Disponible','Sidi Hassine','["Ben Arous","Bir Kassaa","Sidi Hassine"]');

-- 15. Djebel Jelloud
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Metro Leger','Ligne 6','A l''heure','Djebel Jelloud','["Mohamed V","Bab Alioua","Djebel Jelloud"]'),
('Train Banlieue','Ligne Sud','A l''heure','Djebel Jelloud','["Tunis Gare","Djebel Jelloud","Rades"]');

-- 16. La Goulette
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Train TGM','Ligne Nord','A l''heure','La Goulette','["Tunis Marine","La Goulette Vieille","Goulette Casino"]'),
('Bus TCV','Ligne Express','A l''heure','La Goulette','["Centre Ville","Berges du Lac","La Goulette"]');

-- 17. Le Kram
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Train TGM','Ligne Nord','A l''heure','Le Kram','["Goulette Casino","Le Kram","Carthage Salammbo"]'),
('Bus','Ligne 45','Trafic Fluide','Le Kram','["Tunis Marine","Kheireddine","Le Kram"]');

-- 18. Carthage
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Train TGM','Ligne Nord','A l''heure','Carthage','["Le Kram","Carthage Byrsa","Carthage Hannibal"]'),
('Taxi','Station Touristique','Disponible','Carthage','["Sidi Bou Said","Amilcar","Carthage"]');

-- 19. La Marsa
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Train TGM','Ligne Nord','A l''heure','La Marsa','["Carthage Amilcar","Sidi Bou Said","La Marsa Plage"]'),
('Bus TCV','Ligne Marsa','A l''heure','La Marsa','["Gammarth","La Marsa Ville","Route de la Marsa"]');

-- 20. Sidi Bou Said
INSERT INTO transports (type, line, status, destination, stops) VALUES
('Train TGM','Ligne Nord','A l''heure','Sidi Bou Said','["Carthage Presidence","Sidi Bou Said","La Marsa"]'),
('Taxi','Station Phare','Disponible','Sidi Bou Said','["Carthage","La Marsa","Sidi Bou Said Village"]');


-- EMERGENCY ALERTS
DROP TABLE IF EXISTS alerts;
CREATE TABLE alerts (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  type TEXT,
  location TEXT,
  severity TEXT,
  description TEXT,
  reporter TEXT,
  phone TEXT,
  injuries TEXT,
  time TEXT
);