-- Projet CEF : Le Tifosi - MySQL 8.0+
-- Exécuter avec un compte administrateur MySQL.
CREATE DATABASE IF NOT EXISTS tifosi CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
CREATE USER IF NOT EXISTS 'tifosi'@'localhost' IDENTIFIED BY 'A_MODIFIER_MotDePasseFort_2026!';
GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, INDEX, DROP, REFERENCES
ON tifosi.* TO 'tifosi'@'localhost';
FLUSH PRIVILEGES;

USE tifosi;
SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS ingredient (
  id_ingredient INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  CONSTRAINT uq_ingredient_nom UNIQUE (nom)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS focaccia (
  id_focaccia INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  prix DECIMAL(6,2) UNSIGNED NOT NULL,
  CONSTRAINT uq_focaccia_nom UNIQUE (nom),
  CONSTRAINT chk_focaccia_prix CHECK (prix > 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS comprend (
  id_ingredient INT UNSIGNED NOT NULL,
  id_focaccia INT UNSIGNED NOT NULL,
  quantite DECIMAL(7,2) UNSIGNED NOT NULL,
  PRIMARY KEY (id_ingredient, id_focaccia),
  CONSTRAINT fk_comprend_ingredient FOREIGN KEY (id_ingredient) REFERENCES ingredient(id_ingredient)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_comprend_focaccia FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT chk_comprend_quantite CHECK (quantite > 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS marque (
  id_marque INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  CONSTRAINT uq_marque_nom UNIQUE (nom)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS boisson (
  id_boisson INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(120) NOT NULL,
  id_marque INT UNSIGNED NOT NULL,
  CONSTRAINT uq_boisson_nom UNIQUE (nom),
  CONSTRAINT fk_boisson_marque FOREIGN KEY (id_marque) REFERENCES marque(id_marque)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS menu (
  id_menu INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(120) NOT NULL,
  prix DECIMAL(6,2) UNSIGNED NOT NULL,
  CONSTRAINT uq_menu_nom UNIQUE (nom),
  CONSTRAINT chk_menu_prix CHECK (prix > 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS est_constitue (
  id_menu INT UNSIGNED NOT NULL,
  id_focaccia INT UNSIGNED NOT NULL,
  PRIMARY KEY (id_menu, id_focaccia),
  CONSTRAINT fk_est_constitue_menu FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_est_constitue_focaccia FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS contient (
  id_menu INT UNSIGNED NOT NULL,
  id_boisson INT UNSIGNED NOT NULL,
  PRIMARY KEY (id_menu, id_boisson),
  CONSTRAINT fk_contient_menu FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_contient_boisson FOREIGN KEY (id_boisson) REFERENCES boisson(id_boisson)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS client (
  id_client INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  email VARCHAR(254) NOT NULL,
  code_postal VARCHAR(10) NOT NULL,
  CONSTRAINT uq_client_email UNIQUE (email)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS achete (
  id_client INT UNSIGNED NOT NULL,
  id_menu INT UNSIGNED NOT NULL,
  date_achat DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id_client, id_menu, date_achat),
  CONSTRAINT fk_achete_client FOREIGN KEY (id_client) REFERENCES client(id_client)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_achete_menu FOREIGN KEY (id_menu) REFERENCES menu(id_menu)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
