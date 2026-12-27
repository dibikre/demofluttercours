-- ============================================================================
-- Base de données partagée par les deux backends Java :
--   - BACKEND_WEBSERVICE/REST  (dao.DaoImp)
--   - BACKEND_WEBSERVICE/SOAP  (demosoap.dao.DaoImpl)
--
-- URL JDBC utilisée par les deux backends :
--   jdbc:mysql://localhost:3400/eclipse_bd?useUnicode=true&serverTimezone=UTC
-- (Remplacer le port 3400 par 3306 si MySQL utilise le port par défaut.)
-- ============================================================================

CREATE DATABASE IF NOT EXISTS `eclipse_bd`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `eclipse_bd`;

-- Table principale des étudiants (commune aux services REST et SOAP)
CREATE TABLE IF NOT EXISTS `STUDENTS` (
  `ID_STUDENT` INT NOT NULL AUTO_INCREMENT,
  `FIRST_NAME_STUDENT` VARCHAR(100) NOT NULL,
  `LAST_NAME_STUDENT` VARCHAR(100) NOT NULL,
  `DATE_BIRTH_STUDENT` DATE NOT NULL,
  `ENSEIGNANT` VARCHAR(100) DEFAULT NULL,
  `MATIERE` VARCHAR(100) DEFAULT NULL,
  `NOTE` DOUBLE DEFAULT NULL,
  `STATUT` VARCHAR(20) DEFAULT NULL COMMENT 'Valeurs attendues : validée (note >= 10) ou échouée (note < 10)',
  PRIMARY KEY (`ID_STUDENT`),
  CONSTRAINT `chk_students_note` CHECK (`NOTE` IS NULL OR (`NOTE` >= 0 AND `NOTE` <= 20)),
  CONSTRAINT `chk_students_statut` CHECK (`STATUT` IS NULL OR `STATUT` IN ('validée', 'échouée'))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Index utiles pour la recherche et le filtrage
CREATE INDEX `idx_students_nom_prenom` ON `STUDENTS` (`LAST_NAME_STUDENT`, `FIRST_NAME_STUDENT`);
CREATE INDEX `idx_students_matiere` ON `STUDENTS` (`MATIERE`);
CREATE INDEX `idx_students_statut` ON `STUDENTS` (`STATUT`);

-- ============================================================================
-- Migration optionnelle (si une ancienne table STUDENTS sans ces colonnes existe) :
--
-- ALTER TABLE `STUDENTS`
--   ADD COLUMN `ENSEIGNANT` VARCHAR(100) DEFAULT NULL,
--   ADD COLUMN `MATIERE` VARCHAR(100) DEFAULT NULL,
--   ADD COLUMN `NOTE` DOUBLE DEFAULT NULL,
--   ADD COLUMN `STATUT` VARCHAR(20) DEFAULT NULL;
-- ============================================================================
