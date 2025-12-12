-- database.sql
-- SQLite schema + seed data for the Smart City microservices
PRAGMA foreign_keys = ON;

-- CITIZENS
DROP TABLE IF EXISTS citizens;
CREATE TABLE citizens (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  password TEXT NOT NULL,    -- pour la démo : mot de passe en clair (REMPLACE en prod)
  isAsthmatic INTEGER NOT NULL DEFAULT 0  -- 0=false, 1=true
);

INSERT INTO citizens (id, name, email, password, isAsthmatic) VALUES
(1,'Mohamed Ali Ben Salem','med.ali@tunis.tn','1234',1),
(2,'Fatma Zahra Trabelsi','fatma.z@tunis.tn','1234',0),
(3,'Youssef Garbi','youssef@tunis.tn','1234',0),
(4,'Mariem Bouazizi','mariem@tunis.tn','1234',1),
(5,'Ahmed Snoussi','ahmed@tunis.tn','1234',0),
(6,'Khadija Dridi','khadija@tunis.tn','1234',0),
(7,'Amine Jlassi','amine@tunis.tn','1234',1),
(8,'Sonia Ben Amar','sonia@tunis.tn','1234',0),
(9,'Bilel Mejri','bilel@tunis.tn','1234',0),
(10,'Imen Cherif','imen@tunis.tn','1234',0),
(11,'Walid Tounsi','walid@tunis.tn','1234',1),
(12,'Noura Ayari','noura@tunis.tn','1234',0),
(13,'Karim Hammami','karim@tunis.tn','1234',0),
(14,'Leila Saidi','leila@tunis.tn','1234',1),
(15,'Sofiene Jaziri','sofiene@tunis.tn','1234',0),
(16,'Rania Mansouri','rania@tunis.tn','1234',0),
(17,'Hassen Bejaoui','hassen@tunis.tn','1234',1),
(18,'Samia Louati','samia@tunis.tn','1234',0),
(19,'Zied Khelifi','zied@tunis.tn','1234',0),
(20,'Ines Ghorbel','ines@tunis.tn','1234',0);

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

INSERT INTO transports (type, line, status, destination, stops) VALUES
('Métro Léger','Ligne 1 (Place Barcelone)','A l'heure','Tunis Centre','["Bab Alioua","Cité El Khadra","Place de la République"]'),
('Bus','Ligne 38 (Champigny)','Trafic Dense','Tunis Centre','["Mourouj 4","Boulevard 9 Avril","Bab Saadoun"]'),
('Bus','Ligne 20 (Jean Jaurès)','Retard 5 min','Tunis Centre','["Lac 1","Les Jardins du Lac","Avenue Habib Bourguiba"]'),
('Métro Léger','Ligne 1 (Ben Arous)','A l'heure','El Kabaria','["Bab Saadoun","Menzah 6","Khaznadar"]'),
('Bus','Ligne 32','Retard 5 min','El Kabaria','["El Kabaria 1","El Kabaria 2","Station 32"]'),
('Métro Léger','Ligne 6','A l'heure','El Ouardia','["Bab Alioua","Cité Ibn Khaldoun","El Kabaria"]'),
('Taxi Collectif','Station Bab Alioua','Disponible','El Ouardia','["Bab Alioua","El Ouardia"]'),
('Métro Léger','Ligne 4','A l'heure','Le Bardo','["Bab Saadoun","Lycée El Bardo","Kasbah"]'),
('Bus','Ligne 28','Trafic Fluide','Le Bardo','["Cité El Khadra","La Manouba","Bardo Museum"]'),
('Train TGM','Tunis - Goulette - Marsa','A l'heure','La Marsa','["Goulette","Carthage Hannibal","Sidi Bou Said"]'),
('Bus TCV','Ligne 20 (Luxe)','A l'heure','La Marsa','["Lac 2","Gammarth","Sidi Bou Said"]'),
('Train TGM','Arrêt Carthage Hannibal','A l'heure','Carthage','["Tunis Marine","Goulette","Carthage Byrsa"]'),
('Taxi','Station Touristique','Disponible','Carthage','["Les Berges du Lac","Carthage Salammbô"]'),
('Métro Léger','Ligne 2 (Ariana)','Retard 10 min','El Menzah','["Bab Saadoun","Cité El Khadra","El Menzah 5"]'),
('Bus','Ligne 514','A l'heure','El Menzah','["Centre Urbain Nord","Menzah 9","Menzah 6"]'),
('Métro Léger','Ligne 2 Terminus','A l'heure','Ariana','["Bab Saadoun","Cité El Khadra","Jardins d''El Menzah"]'),
('Bus','Ligne 47','Surchargé','Ariana','["Centre Urbain Nord","Aéroport Tunis-Carthage","Ariana Souk"]'),
('Train Banlieue','Gare de Ben Arous','Retard 15 min','Ben Arous','["Fondouk Choucha","Mourouj 1","Ben Arous Centre"]'),
('Métro Léger','Ligne 1','A l'heure','Ben Arous','["Bab Alioua","El Mourouj 3","Ben Arous Centre"]'),
('Bus','Ligne 22','Trafic Dense','Bab Souika','["Place Barcelone","Kasbah","Bab El Khadra"]'),
('Taxi Collectif','Place Bab Souika','Disponible','Bab Souika','["Bab Saadoun","Bab El Khadra"]');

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
  time TEXT   -- stocker l'horodatage en texte pour la démo
);

INSERT INTO alerts (type, location, severity, description, reporter, phone, injuries, time) VALUES
('Incendie','La Marsa','HIGH','Feu dans un commerce local','Habib','+21650000000','2 blessés','2025-12-09 09:30'),
('Accident','Bab Saadoun','MEDIUM','Collision entre 2 voitures','Sarra','+21651111111','aucun','2025-12-09 10:10'),
('Inondation','El Menzah','LOW','Remontée d''eaux suite à pluie','Anonyme','','aucun','2025-12-08 18:00');
