
USE astronight;

-- CREATE SEANCES TABLE

CREATE TABLE IF NOT EXISTS seances (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(150) NOT NULL,
    description TEXT,
    date_seance DATETIME NOT NULL,
    capacite INT NOT NULL,
    prix DECIMAL(8,2) NOT NULL DEFAULT 0,
    niveau VARCHAR(30) NOT NULL DEFAULT 'debutant',
    age_minimum INT NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--   INSERT DATA TO SEANCES TABLE

INSERT INTO seances (titre, description, date_seance, capacite, prix, niveau, age_minimum) VALUES
('Découverte de la Lune', 'Observation des cratères au télescope.', '2027-01-10 20:00:00', 20, 50.00, 'debutant', 6),
('Initiation à l''astrophotographie', 'Photographier les planètes avec un reflex.', '2027-01-17 21:00:00', 10, 120.00, 'intermediaire', 12),
('Soirée enfants : les constellations', 'Atelier ludique et observation à l''œil nu.', '2027-01-24 19:00:00', 25, 30.00, 'debutant', 5);

--   CREATE type_activites TABLE

 CREATE TABLE type_activites(
    id INT PRIMARY KEY AUTO_INCREMENT, 
    nom VARCHAR(150) NOT NULL,
     description TEXT
     );
--  ADD TYPE_ID COLUMN AND FOREIGN KEY TO SEANCES TABLE
     ALTER TABLE seances
     ADD COLUMN type_id INT, 
     ADD CONSTRAINT fk_seances_type 
     FOREIGN KEY (type_id)  REFERENCES type_activites(id);

-- CREATE TAGS TABLE
CREATE TABLE tags(
    id INT PRIMARY KEY AUTO_INCREMENT,
     nom VARCHAR(60) NOT NULL,
      description TEXT
      );
--  CREATE SEANCES_TAGS TABLE 
CREATE TABLE seances_tags(
  seance_id INT ,
  tag_id INT ,
  PRIMARY KEY(seance_id, tag_id),
   CONSTRAINT fk_seance FOREIGN KEY (seance_id) REFERENCES seances(id)
  ON DELETE CASCADE,
  CONSTRAINT fk_tag FOREIGN KEY (tag_id) REFERENCES tags(id) ON
  DELETE CASCADE );

-- CREATE UTILISATEURS TABLE

CREATE TABLE utilisateurs (id INT PRIMARY KEY AUTO_INCREMENT,
 nom VARCHAR(30) NOT NULL,
  email VARCHAR(70) UNIQUE NOT NULL,
   mot_de_passe VARCHAR(20) UNIQUE NOT NULL,
    role ENUM('user', 'admin') NOT NULL DEFAULT 'user', 
    est_actif BOOLEAN NOT NULL DEFAULT TRUE, 
    date_inscription  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP);

-- CREATE RESERVATIONS TABLE
CREATE TABLE resevations(id INT PRIMARY KEY AUTO_INCREMENT, 
id_utilisateur INT NOT NULL, date_reservation DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, 
status ENUM('en_attente', 'confirmee', 'annulee') NOT NULL DEFAULT 'en_attente', 
total DECIMAL(8,2) NOT NULL DEFAULT 0.00,nb_places INT NOT NULL CHECK(nb_places >0) ,
FOREIGN KEY (id_utilisateur) REFERENCES utilisateurs(id) ON DELETE CASCADE )
;

 CREATE TABLE reservation_seances(
   id_reservation INT PRIMARY KEY AUTO_INCREMENT,
   id_utilisateur INT NOT NULL,
   id_seance INT NOT NULL,
   quantite INT NOT NULL DEFAULT 1 CHECK(quantite > 0), 
   sous_total DECIMAL(8,2) NOT NULL, 
   FOREIGN KEY (id_seance) REFERENCES seances(id)),
   FOREIGN KEY
   ;


