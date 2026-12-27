-- ============================================================================
-- Schéma SQL MySQL 8+ pour le module « Gestion d'école » ESTEM
-- Aligné sur les modèles Dart de `lib/pages/gestion_ecole/`
--
-- IMPORTANT :
--   * Totalement séparé de la table `STUDENTS` (create_eclipse_bd.sql),
--     conservée intacte pour les TPs SOAP et REST du cours.
--   * Démarre avec des tables vides, sans aucune donnée fictive.
--   * Toutes les dates et horodatages sont stockés en texte ISO 8601
--     (ex. '2026-01-19T14:30:00.000Z').
--   * Les notes manquantes sont stockées à NULL (jamais 0).
--   * Les suppressions d'éléments utilisés sont bloquées (ON DELETE RESTRICT).
-- ============================================================================

CREATE DATABASE IF NOT EXISTS `eclipse_bd`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `eclipse_bd`;

-- ----------------------------------------------------------------------------
-- 1. Comptes administrateurs
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `ECOLE_ADMINS` (
  `id` VARCHAR(64) NOT NULL,
  `code_acces` VARCHAR(12) NOT NULL,
  `prenom` VARCHAR(100) NOT NULL,
  `nom` VARCHAR(100) NOT NULL,
  `email` VARCHAR(150) NOT NULL DEFAULT '',
  `actif` TINYINT(1) NOT NULL DEFAULT 1,
  `cree_le_iso` VARCHAR(40) NOT NULL,
  `modifie_le_iso` VARCHAR(40) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ecole_admins_code` (`code_acces`),
  CONSTRAINT `chk_ecole_admins_code` CHECK (`code_acces` REGEXP '^ESTEM-[0-9]{4,5}$')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 2. Comptes enseignants
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `ECOLE_ENSEIGNANTS` (
  `id` VARCHAR(64) NOT NULL,
  `code_acces` VARCHAR(12) NOT NULL,
  `prenom` VARCHAR(100) NOT NULL,
  `nom` VARCHAR(100) NOT NULL,
  `email` VARCHAR(150) NOT NULL DEFAULT '',
  `telephone` VARCHAR(40) NOT NULL DEFAULT '',
  `specialite` VARCHAR(120) NOT NULL DEFAULT '',
  `actif` TINYINT(1) NOT NULL DEFAULT 1,
  `cree_le_iso` VARCHAR(40) NOT NULL,
  `modifie_le_iso` VARCHAR(40) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ecole_enseignants_code` (`code_acces`),
  INDEX `idx_ecole_enseignants_nom` (`nom`, `prenom`),
  INDEX `idx_ecole_enseignants_actif` (`actif`),
  CONSTRAINT `chk_ecole_enseignants_code` CHECK (`code_acces` REGEXP '^ESTEM-[0-9]{4,5}$')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 3. Années scolaires
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `ECOLE_ANNEES_SCOLAIRES` (
  `id` VARCHAR(64) NOT NULL,
  `libelle` VARCHAR(40) NOT NULL,
  `date_debut_iso` VARCHAR(40) NOT NULL,
  `date_fin_iso` VARCHAR(40) NOT NULL,
  `est_active` TINYINT(1) NOT NULL DEFAULT 0,
  `cree_le_iso` VARCHAR(40) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ecole_annees_libelle` (`libelle`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 4. Semestres (S1 et S2) rattachés à une année scolaire
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `ECOLE_SEMESTRES` (
  `id` VARCHAR(64) NOT NULL,
  `annee_id` VARCHAR(64) NOT NULL,
  `code` ENUM('S1', 'S2') NOT NULL,
  `date_debut_iso` VARCHAR(40) NOT NULL,
  `date_fin_iso` VARCHAR(40) NOT NULL,
  `publie` TINYINT(1) NOT NULL DEFAULT 0,
  `publie_le_iso` VARCHAR(40) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ecole_semestres_annee_code` (`annee_id`, `code`),
  CONSTRAINT `fk_ecole_semestres_annee`
    FOREIGN KEY (`annee_id`) REFERENCES `ECOLE_ANNEES_SCOLAIRES`(`id`)
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 5. Classes (filière, niveau, groupe)
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `ECOLE_CLASSES` (
  `id` VARCHAR(64) NOT NULL,
  `annee_id` VARCHAR(64) NOT NULL,
  `filiere` VARCHAR(100) NOT NULL,
  `niveau` VARCHAR(60) NOT NULL,
  `groupe` VARCHAR(40) NOT NULL,
  `cree_le_iso` VARCHAR(40) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ecole_classes_unique` (`annee_id`, `filiere`, `niveau`, `groupe`),
  INDEX `idx_ecole_classes_filiere` (`filiere`, `niveau`),
  CONSTRAINT `fk_ecole_classes_annee`
    FOREIGN KEY (`annee_id`) REFERENCES `ECOLE_ANNEES_SCOLAIRES`(`id`)
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 6. Étudiants (modèle EtudiantEcole)
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `ECOLE_ETUDIANTS` (
  `id` VARCHAR(64) NOT NULL,
  `code_acces` VARCHAR(12) NOT NULL,
  `prenom` VARCHAR(100) NOT NULL,
  `nom` VARCHAR(100) NOT NULL,
  `date_naissance_iso` VARCHAR(40) NOT NULL DEFAULT '',
  `email` VARCHAR(150) NOT NULL DEFAULT '',
  `telephone` VARCHAR(40) NOT NULL DEFAULT '',
  `classe_id` VARCHAR(64) DEFAULT NULL,
  `actif` TINYINT(1) NOT NULL DEFAULT 1,
  `cree_le_iso` VARCHAR(40) NOT NULL,
  `modifie_le_iso` VARCHAR(40) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ecole_etudiants_code` (`code_acces`),
  INDEX `idx_ecole_etudiants_nom` (`nom`, `prenom`),
  INDEX `idx_ecole_etudiants_classe` (`classe_id`),
  INDEX `idx_ecole_etudiants_actif` (`actif`),
  CONSTRAINT `chk_ecole_etudiants_code` CHECK (`code_acces` REGEXP '^ESTEM-[0-9]{4,5}$'),
  CONSTRAINT `fk_ecole_etudiants_classe`
    FOREIGN KEY (`classe_id`) REFERENCES `ECOLE_CLASSES`(`id`)
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 7. Matières et coefficients
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `ECOLE_MATIERES` (
  `id` VARCHAR(64) NOT NULL,
  `semestre_id` VARCHAR(64) NOT NULL,
  `code` VARCHAR(30) NOT NULL,
  `nom` VARCHAR(120) NOT NULL,
  `coefficient` DOUBLE NOT NULL,
  `cree_le_iso` VARCHAR(40) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ecole_matieres_semestre_code` (`semestre_id`, `code`),
  CONSTRAINT `chk_ecole_matieres_coeff` CHECK (`coefficient` > 0),
  CONSTRAINT `fk_ecole_matieres_semestre`
    FOREIGN KEY (`semestre_id`) REFERENCES `ECOLE_SEMESTRES`(`id`)
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 8. Évaluations définies par matière (somme des poids = 100 % côté service)
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `ECOLE_EVALUATIONS_MODELE` (
  `id` VARCHAR(64) NOT NULL,
  `matiere_id` VARCHAR(64) NOT NULL,
  `nom` VARCHAR(120) NOT NULL,
  `type_eval` ENUM('controle', 'tp', 'examen', 'projet') NOT NULL,
  `poids_pourcentage` DOUBLE NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `idx_ecole_eval_modele_matiere` (`matiere_id`),
  CONSTRAINT `chk_ecole_eval_poids` CHECK (`poids_pourcentage` > 0 AND `poids_pourcentage` <= 100),
  CONSTRAINT `fk_ecole_eval_modele_matiere`
    FOREIGN KEY (`matiere_id`) REFERENCES `ECOLE_MATIERES`(`id`)
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 9. Affectations enseignant <-> classe <-> matière (par année)
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `ECOLE_AFFECTATIONS_ENSEIGNANT` (
  `id` VARCHAR(64) NOT NULL,
  `annee_id` VARCHAR(64) NOT NULL,
  `enseignant_id` VARCHAR(64) NOT NULL,
  `classe_id` VARCHAR(64) NOT NULL,
  `matiere_id` VARCHAR(64) NOT NULL,
  `cree_le_iso` VARCHAR(40) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ecole_affectation` (`annee_id`, `enseignant_id`, `classe_id`, `matiere_id`),
  INDEX `idx_ecole_aff_enseignant` (`enseignant_id`),
  INDEX `idx_ecole_aff_classe` (`classe_id`),
  INDEX `idx_ecole_aff_matiere` (`matiere_id`),
  CONSTRAINT `fk_ecole_aff_annee`
    FOREIGN KEY (`annee_id`) REFERENCES `ECOLE_ANNEES_SCOLAIRES`(`id`)
    ON DELETE RESTRICT,
  CONSTRAINT `fk_ecole_aff_enseignant`
    FOREIGN KEY (`enseignant_id`) REFERENCES `ECOLE_ENSEIGNANTS`(`id`)
    ON DELETE RESTRICT,
  CONSTRAINT `fk_ecole_aff_classe`
    FOREIGN KEY (`classe_id`) REFERENCES `ECOLE_CLASSES`(`id`)
    ON DELETE RESTRICT,
  CONSTRAINT `fk_ecole_aff_matiere`
    FOREIGN KEY (`matiere_id`) REFERENCES `ECOLE_MATIERES`(`id`)
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 10. Notes sur 20 (avec décimales ; NULL = note manquante, jamais 0)
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `ECOLE_NOTES` (
  `id` VARCHAR(64) NOT NULL,
  `etudiant_id` VARCHAR(64) NOT NULL,
  `matiere_id` VARCHAR(64) NOT NULL,
  `evaluation_id` VARCHAR(64) NOT NULL,
  `valeur` DOUBLE DEFAULT NULL,
  `saisie_par_id` VARCHAR(64) NOT NULL,
  `modifiee_le_iso` VARCHAR(40) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ecole_notes_etud_eval` (`etudiant_id`, `evaluation_id`),
  INDEX `idx_ecole_notes_matiere` (`matiere_id`),
  INDEX `idx_ecole_notes_evaluation` (`evaluation_id`),
  CONSTRAINT `chk_ecole_notes_valeur` CHECK (`valeur` IS NULL OR (`valeur` >= 0 AND `valeur` <= 20)),
  CONSTRAINT `fk_ecole_notes_etudiant`
    FOREIGN KEY (`etudiant_id`) REFERENCES `ECOLE_ETUDIANTS`(`id`)
    ON DELETE RESTRICT,
  CONSTRAINT `fk_ecole_notes_matiere`
    FOREIGN KEY (`matiere_id`) REFERENCES `ECOLE_MATIERES`(`id`)
    ON DELETE RESTRICT,
  CONSTRAINT `fk_ecole_notes_evaluation`
    FOREIGN KEY (`evaluation_id`) REFERENCES `ECOLE_EVALUATIONS_MODELE`(`id`)
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 11. Absences / présences / retards par séance
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `ECOLE_ABSENCES` (
  `id` VARCHAR(64) NOT NULL,
  `etudiant_id` VARCHAR(64) NOT NULL,
  `classe_id` VARCHAR(64) NOT NULL,
  `matiere_id` VARCHAR(64) NOT NULL,
  `enseignant_id` VARCHAR(64) NOT NULL,
  `date_seance_iso` VARCHAR(40) NOT NULL,
  `statut` ENUM('present', 'absent', 'retard') NOT NULL,
  `justifiee` TINYINT(1) NOT NULL DEFAULT 0,
  `motif` VARCHAR(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ecole_absences_seance` (`etudiant_id`, `matiere_id`, `date_seance_iso`),
  INDEX `idx_ecole_absences_classe_date` (`classe_id`, `date_seance_iso`),
  CONSTRAINT `fk_ecole_abs_etudiant`
    FOREIGN KEY (`etudiant_id`) REFERENCES `ECOLE_ETUDIANTS`(`id`)
    ON DELETE RESTRICT,
  CONSTRAINT `fk_ecole_abs_classe`
    FOREIGN KEY (`classe_id`) REFERENCES `ECOLE_CLASSES`(`id`)
    ON DELETE RESTRICT,
  CONSTRAINT `fk_ecole_abs_matiere`
    FOREIGN KEY (`matiere_id`) REFERENCES `ECOLE_MATIERES`(`id`)
    ON DELETE RESTRICT,
  CONSTRAINT `fk_ecole_abs_enseignant`
    FOREIGN KEY (`enseignant_id`) REFERENCES `ECOLE_ENSEIGNANTS`(`id`)
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 12. Annonces et rôles ciblés
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `ECOLE_ANNONCES` (
  `id` VARCHAR(64) NOT NULL,
  `titre` VARCHAR(160) NOT NULL,
  `contenu` TEXT NOT NULL,
  `auteur_id` VARCHAR(64) NOT NULL,
  `classe_id` VARCHAR(64) DEFAULT NULL,
  `publiee_le_iso` VARCHAR(40) NOT NULL,
  PRIMARY KEY (`id`),
  INDEX `idx_ecole_annonces_classe` (`classe_id`),
  INDEX `idx_ecole_annonces_date` (`publiee_le_iso`),
  CONSTRAINT `fk_ecole_annonces_auteur`
    FOREIGN KEY (`auteur_id`) REFERENCES `ECOLE_ADMINS`(`id`)
    ON DELETE RESTRICT,
  CONSTRAINT `fk_ecole_annonces_classe`
    FOREIGN KEY (`classe_id`) REFERENCES `ECOLE_CLASSES`(`id`)
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `ECOLE_ANNONCES_CIBLES` (
  `annonce_id` VARCHAR(64) NOT NULL,
  `role_cible` ENUM('admin', 'enseignant', 'etudiant') NOT NULL,
  PRIMARY KEY (`annonce_id`, `role_cible`),
  CONSTRAINT `fk_ecole_annonces_cibles_annonce`
    FOREIGN KEY (`annonce_id`) REFERENCES `ECOLE_ANNONCES`(`id`)
    ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 13. Emploi du temps
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `ECOLE_EMPLOIS_DU_TEMPS` (
  `id` VARCHAR(64) NOT NULL,
  `annee_id` VARCHAR(64) NOT NULL,
  `semestre_id` VARCHAR(64) NOT NULL,
  `classe_id` VARCHAR(64) NOT NULL,
  `matiere_id` VARCHAR(64) NOT NULL,
  `enseignant_id` VARCHAR(64) NOT NULL,
  `jour_numero` TINYINT NOT NULL COMMENT '1=Lundi à 6=Samedi',
  `heure_debut` VARCHAR(10) NOT NULL COMMENT 'Format HH:MM',
  `heure_fin` VARCHAR(10) NOT NULL COMMENT 'Format HH:MM',
  `salle` VARCHAR(60) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  INDEX `idx_ecole_edt_classe` (`semestre_id`, `classe_id`, `jour_numero`),
  INDEX `idx_ecole_edt_enseignant` (`semestre_id`, `enseignant_id`, `jour_numero`),
  CONSTRAINT `chk_ecole_edt_jour` CHECK (`jour_numero` BETWEEN 1 AND 6),
  CONSTRAINT `fk_ecole_edt_annee`
    FOREIGN KEY (`annee_id`) REFERENCES `ECOLE_ANNEES_SCOLAIRES`(`id`)
    ON DELETE RESTRICT,
  CONSTRAINT `fk_ecole_edt_semestre`
    FOREIGN KEY (`semestre_id`) REFERENCES `ECOLE_SEMESTRES`(`id`)
    ON DELETE RESTRICT,
  CONSTRAINT `fk_ecole_edt_classe`
    FOREIGN KEY (`classe_id`) REFERENCES `ECOLE_CLASSES`(`id`)
    ON DELETE RESTRICT,
  CONSTRAINT `fk_ecole_edt_matiere`
    FOREIGN KEY (`matiere_id`) REFERENCES `ECOLE_MATIERES`(`id`)
    ON DELETE RESTRICT,
  CONSTRAINT `fk_ecole_edt_enseignant`
    FOREIGN KEY (`enseignant_id`) REFERENCES `ECOLE_ENSEIGNANTS`(`id`)
    ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 14. Journal d'audit des modifications de notes
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `ECOLE_JOURNAL_NOTES` (
  `id` VARCHAR(64) NOT NULL,
  `note_id` VARCHAR(64) NOT NULL,
  `etudiant_id` VARCHAR(64) NOT NULL,
  `matiere_id` VARCHAR(64) NOT NULL,
  `evaluation_id` VARCHAR(64) NOT NULL,
  `ancienne_valeur` DOUBLE DEFAULT NULL,
  `nouvelle_valeur` DOUBLE DEFAULT NULL,
  `auteur_id` VARCHAR(64) NOT NULL,
  `auteur_role` ENUM('admin', 'enseignant', 'etudiant') NOT NULL,
  `date_modification_iso` VARCHAR(40) NOT NULL,
  `motif` VARCHAR(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  INDEX `idx_ecole_journal_note` (`note_id`),
  INDEX `idx_ecole_journal_etudiant` (`etudiant_id`),
  INDEX `idx_ecole_journal_date` (`date_modification_iso`),
  CONSTRAINT `chk_ecole_journal_anc` CHECK (`ancienne_valeur` IS NULL OR (`ancienne_valeur` >= 0 AND `ancienne_valeur` <= 20)),
  CONSTRAINT `chk_ecole_journal_nouv` CHECK (`nouvelle_valeur` IS NULL OR (`nouvelle_valeur` >= 0 AND `nouvelle_valeur` <= 20))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 15. Sécurité de connexion (blocage 1 minute après 5 échecs par rôle)
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS `ECOLE_SECURITE_CONNEXION` (
  `role_cle` ENUM('admin', 'enseignant', 'etudiant') NOT NULL,
  `echecs_consecutifs` INT NOT NULL DEFAULT 0,
  `bloque_jusqua_iso` VARCHAR(40) DEFAULT NULL,
  PRIMARY KEY (`role_cle`),
  CONSTRAINT `chk_ecole_sec_echecs` CHECK (`echecs_consecutifs` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ----------------------------------------------------------------------------
-- 16. Triggers garantissant l'unicité globale de `code_acces` entre les 3 rôles
-- ----------------------------------------------------------------------------
DELIMITER $$

CREATE TRIGGER `trg_ecole_admins_code_unique_ins`
BEFORE INSERT ON `ECOLE_ADMINS`
FOR EACH ROW
BEGIN
  IF EXISTS (SELECT 1 FROM `ECOLE_ENSEIGNANTS` WHERE `code_acces` = NEW.`code_acces`)
     OR EXISTS (SELECT 1 FROM `ECOLE_ETUDIANTS` WHERE `code_acces` = NEW.`code_acces`) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ce code ESTEM est déjà attribué à un autre rôle.';
  END IF;
END$$

CREATE TRIGGER `trg_ecole_admins_code_unique_upd`
BEFORE UPDATE ON `ECOLE_ADMINS`
FOR EACH ROW
BEGIN
  IF NEW.`code_acces` <> OLD.`code_acces` AND (
     EXISTS (SELECT 1 FROM `ECOLE_ENSEIGNANTS` WHERE `code_acces` = NEW.`code_acces`)
     OR EXISTS (SELECT 1 FROM `ECOLE_ETUDIANTS` WHERE `code_acces` = NEW.`code_acces`)
  ) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ce code ESTEM est déjà attribué à un autre rôle.';
  END IF;
END$$

CREATE TRIGGER `trg_ecole_enseignants_code_unique_ins`
BEFORE INSERT ON `ECOLE_ENSEIGNANTS`
FOR EACH ROW
BEGIN
  IF EXISTS (SELECT 1 FROM `ECOLE_ADMINS` WHERE `code_acces` = NEW.`code_acces`)
     OR EXISTS (SELECT 1 FROM `ECOLE_ETUDIANTS` WHERE `code_acces` = NEW.`code_acces`) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ce code ESTEM est déjà attribué à un autre rôle.';
  END IF;
END$$

CREATE TRIGGER `trg_ecole_enseignants_code_unique_upd`
BEFORE UPDATE ON `ECOLE_ENSEIGNANTS`
FOR EACH ROW
BEGIN
  IF NEW.`code_acces` <> OLD.`code_acces` AND (
     EXISTS (SELECT 1 FROM `ECOLE_ADMINS` WHERE `code_acces` = NEW.`code_acces`)
     OR EXISTS (SELECT 1 FROM `ECOLE_ETUDIANTS` WHERE `code_acces` = NEW.`code_acces`)
  ) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ce code ESTEM est déjà attribué à un autre rôle.';
  END IF;
END$$

CREATE TRIGGER `trg_ecole_etudiants_code_unique_ins`
BEFORE INSERT ON `ECOLE_ETUDIANTS`
FOR EACH ROW
BEGIN
  IF EXISTS (SELECT 1 FROM `ECOLE_ADMINS` WHERE `code_acces` = NEW.`code_acces`)
     OR EXISTS (SELECT 1 FROM `ECOLE_ENSEIGNANTS` WHERE `code_acces` = NEW.`code_acces`) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ce code ESTEM est déjà attribué à un autre rôle.';
  END IF;
END$$

CREATE TRIGGER `trg_ecole_etudiants_code_unique_upd`
BEFORE UPDATE ON `ECOLE_ETUDIANTS`
FOR EACH ROW
BEGIN
  IF NEW.`code_acces` <> OLD.`code_acces` AND (
     EXISTS (SELECT 1 FROM `ECOLE_ADMINS` WHERE `code_acces` = NEW.`code_acces`)
     OR EXISTS (SELECT 1 FROM `ECOLE_ENSEIGNANTS` WHERE `code_acces` = NEW.`code_acces`)
  ) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Ce code ESTEM est déjà attribué à un autre rôle.';
  END IF;
END$$

DELIMITER ;
