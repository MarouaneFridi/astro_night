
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

     ALTER TABLE seances
     ADD COLUMN type_id INT, 
     ADD CONSTRAINT fk_seances_type 
     FOREIGN KEY (type_id)  REFERENCES type_activites(id);

CREATE TABLE tags(
    id INT PRIMARY KEY AUTO_INCREMENT,
     nom VARCHAR(60) NOT NULL,
      description TEXT
      );

CREATE TABLE seances_tags(
  seance_id INT ,
  tag_id INT ,
  PRIMARY KEY(seance_id, tag_id),
   CONSTRAINT fk_seance FOREIGN KEY (seance_id) REFERENCES seances(id)
  ON DELETE CASCADE,
  CONSTRAINT fk_tag FOREIGN KEY (tag_id) REFERENCES tags(id) ON
  DELETE CASCADE );

