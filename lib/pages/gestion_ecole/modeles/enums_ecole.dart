/// Rôles d'accès du module « Gestion d'école » ESTEM.
enum RoleUtilisateur {
  admin('admin', 'Administration'),
  enseignant('enseignant', 'Enseignant'),
  etudiant('etudiant', 'Étudiant');

  final String cle;
  final String libelle;

  const RoleUtilisateur(this.cle, this.libelle);

  static RoleUtilisateur depuisCle(String? cle) {
    for (final role in RoleUtilisateur.values) {
      if (role.cle == cle) return role;
    }
    return RoleUtilisateur.etudiant;
  }
}

/// Semestres académiques d'une année scolaire.
enum CodeSemestre {
  s1('S1', 'Semestre 1'),
  s2('S2', 'Semestre 2');

  final String cle;
  final String libelle;

  const CodeSemestre(this.cle, this.libelle);

  static CodeSemestre depuisCle(String? cle) {
    return cle == 'S2' ? CodeSemestre.s2 : CodeSemestre.s1;
  }
}

/// Types d'évaluation pondérée dans une matière.
enum TypeEvaluationEcole {
  controle('controle', 'Contrôle'),
  tp('tp', 'TP'),
  examen('examen', 'Examen'),
  projet('projet', 'Projet');

  final String cle;
  final String libelle;

  const TypeEvaluationEcole(this.cle, this.libelle);

  static TypeEvaluationEcole depuisCle(String? cle) {
    for (final t in TypeEvaluationEcole.values) {
      if (t.cle == cle) return t;
    }
    return TypeEvaluationEcole.controle;
  }
}

/// Statut de présence d'un étudiant à une séance.
enum StatutPresence {
  present('present', 'Présent'),
  absent('absent', 'Absent'),
  retard('retard', 'Retard');

  final String cle;
  final String libelle;

  const StatutPresence(this.cle, this.libelle);

  static StatutPresence depuisCle(String? cle) {
    for (final s in StatutPresence.values) {
      if (s.cle == cle) return s;
    }
    return StatutPresence.present;
  }
}

/// Mentions officielles calculées à partir d'une moyenne arrondie à 2 décimales.
enum MentionAcademique {
  ajourne('Ajourné'),
  passable('Passable'),
  assezBien('Assez bien'),
  bien('Bien'),
  tresBien('Très bien');

  final String libelle;

  const MentionAcademique(this.libelle);

  /// Passable dès 10, Assez bien dès 12, Bien dès 14, Très bien dès 16.
  static MentionAcademique pourMoyenne(double moyenneArrondie) {
    if (moyenneArrondie >= 16.0) return MentionAcademique.tresBien;
    if (moyenneArrondie >= 14.0) return MentionAcademique.bien;
    if (moyenneArrondie >= 12.0) return MentionAcademique.assezBien;
    if (moyenneArrondie >= 10.0) return MentionAcademique.passable;
    return MentionAcademique.ajourne;
  }
}

/// Jours utilisés dans l'emploi du temps.
enum JourSemaine {
  lundi(1, 'Lundi'),
  mardi(2, 'Mardi'),
  mercredi(3, 'Mercredi'),
  jeudi(4, 'Jeudi'),
  vendredi(5, 'Vendredi'),
  samedi(6, 'Samedi');

  final int numero;
  final String libelle;

  const JourSemaine(this.numero, this.libelle);

  static JourSemaine depuisNumero(int? numero) {
    for (final j in JourSemaine.values) {
      if (j.numero == numero) return j;
    }
    return JourSemaine.lundi;
  }
}
