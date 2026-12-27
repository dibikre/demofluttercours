-- ============================================================================
-- Données d'exemple pour la table STUDENTS (reprises de TestDao.java REST/SOAP)
-- Exécuter après create_eclipse_bd.sql
-- ============================================================================

USE `eclipse_bd`;

INSERT INTO `STUDENTS` (
  `FIRST_NAME_STUDENT`,
  `LAST_NAME_STUDENT`,
  `DATE_BIRTH_STUDENT`,
  `ENSEIGNANT`,
  `MATIERE`,
  `NOTE`,
  `STATUT`
) VALUES
  ('ANWAR', 'ANWAR', '1996-03-16', 'Pr. Alami', 'Java JEE', 15.5, 'validée'),
  ('Samah', 'Samha', '2003-03-16', 'Pr. Bennani', 'Flutter', 8.5, 'échouée'),
  ('Asmae', 'ELBAZE', '2004-03-16', 'Pr. Idrissi', 'REST', 14.0, 'validée');
