import 'enums_ecole.dart';

/// Retourne l'horodatage courant au format ISO 8601.
String maintenantIso() => DateTime.now().toIso8601String();

/// Arrondit un nombre à 2 décimales exactes (ex. 12.345 -> 12.35).
double arrondir2Decimales(double valeur) =>
    (valeur * 100.0).roundToDouble() / 100.0;

/// Session utilisateur active en mémoire après connexion réussie.
class SessionEcole {
  final String utilisateurId;
  final RoleUtilisateur role;
  final String codeAcces;
  final String prenom;
  final String nom;
  final String connecteLeIso;

  const SessionEcole({
    required this.utilisateurId,
    required this.role,
    required this.codeAcces,
    required this.prenom,
    required this.nom,
    required this.connecteLeIso,
  });

  String get nomComplet => '$prenom $nom'.trim();
}

/// Compte administrateur de l'école.
class AdminEcole {
  final String id;
  final String codeAcces;
  final String prenom;
  final String nom;
  final String email;
  final bool actif;
  final String creeLeIso;
  final String modifieLeIso;

  const AdminEcole({
    required this.id,
    required this.codeAcces,
    required this.prenom,
    required this.nom,
    required this.email,
    this.actif = true,
    required this.creeLeIso,
    required this.modifieLeIso,
  });

  String get nomComplet => '$prenom $nom'.trim();

  AdminEcole copyWith({
    String? codeAcces,
    String? prenom,
    String? nom,
    String? email,
    bool? actif,
    String? modifieLeIso,
  }) {
    return AdminEcole(
      id: id,
      codeAcces: codeAcces ?? this.codeAcces,
      prenom: prenom ?? this.prenom,
      nom: nom ?? this.nom,
      email: email ?? this.email,
      actif: actif ?? this.actif,
      creeLeIso: creeLeIso,
      modifieLeIso: modifieLeIso ?? this.modifieLeIso,
    );
  }

  Map<String, Object?> toMap() => {
        'id': id,
        'codeAcces': codeAcces,
        'prenom': prenom,
        'nom': nom,
        'email': email,
        'actif': actif,
        'creeLeIso': creeLeIso,
        'modifieLeIso': modifieLeIso,
      };

  factory AdminEcole.fromMap(Map<String, Object?> map) => AdminEcole(
        id: map['id'] as String? ?? '',
        codeAcces: map['codeAcces'] as String? ?? '',
        prenom: map['prenom'] as String? ?? '',
        nom: map['nom'] as String? ?? '',
        email: map['email'] as String? ?? '',
        actif: map['actif'] as bool? ?? true,
        creeLeIso: map['creeLeIso'] as String? ?? maintenantIso(),
        modifieLeIso: map['modifieLeIso'] as String? ?? maintenantIso(),
      );
}

/// Année scolaire (ex. 2025-2026).
class AnneeScolaireEcole {
  final String id;
  final String libelle;
  final String dateDebutIso;
  final String dateFinIso;
  final bool estActive;
  final String creeLeIso;

  const AnneeScolaireEcole({
    required this.id,
    required this.libelle,
    required this.dateDebutIso,
    required this.dateFinIso,
    this.estActive = false,
    required this.creeLeIso,
  });

  AnneeScolaireEcole copyWith({
    String? libelle,
    String? dateDebutIso,
    String? dateFinIso,
    bool? estActive,
  }) {
    return AnneeScolaireEcole(
      id: id,
      libelle: libelle ?? this.libelle,
      dateDebutIso: dateDebutIso ?? this.dateDebutIso,
      dateFinIso: dateFinIso ?? this.dateFinIso,
      estActive: estActive ?? this.estActive,
      creeLeIso: creeLeIso,
    );
  }

  Map<String, Object?> toMap() => {
        'id': id,
        'libelle': libelle,
        'dateDebutIso': dateDebutIso,
        'dateFinIso': dateFinIso,
        'estActive': estActive,
        'creeLeIso': creeLeIso,
      };

  factory AnneeScolaireEcole.fromMap(Map<String, Object?> map) =>
      AnneeScolaireEcole(
        id: map['id'] as String? ?? '',
        libelle: map['libelle'] as String? ?? '',
        dateDebutIso: map['dateDebutIso'] as String? ?? maintenantIso(),
        dateFinIso: map['dateFinIso'] as String? ?? maintenantIso(),
        estActive: map['estActive'] as bool? ?? false,
        creeLeIso: map['creeLeIso'] as String? ?? maintenantIso(),
      );
}

/// Semestre S1 ou S2 rattaché à une année scolaire.
class SemestreEcole {
  final String id;
  final String anneeId;
  final CodeSemestre code;
  final String dateDebutIso;
  final String dateFinIso;
  final bool publie;
  final String? publieLeIso;

  const SemestreEcole({
    required this.id,
    required this.anneeId,
    required this.code,
    required this.dateDebutIso,
    required this.dateFinIso,
    this.publie = false,
    this.publieLeIso,
  });

  SemestreEcole copyWith({
    String? dateDebutIso,
    String? dateFinIso,
    bool? publie,
    String? publieLeIso,
    bool effacerPublication = false,
  }) {
    return SemestreEcole(
      id: id,
      anneeId: anneeId,
      code: code,
      dateDebutIso: dateDebutIso ?? this.dateDebutIso,
      dateFinIso: dateFinIso ?? this.dateFinIso,
      publie: publie ?? this.publie,
      publieLeIso: effacerPublication ? null : (publieLeIso ?? this.publieLeIso),
    );
  }

  Map<String, Object?> toMap() => {
        'id': id,
        'anneeId': anneeId,
        'code': code.cle,
        'dateDebutIso': dateDebutIso,
        'dateFinIso': dateFinIso,
        'publie': publie,
        'publieLeIso': publieLeIso,
      };

  factory SemestreEcole.fromMap(Map<String, Object?> map) => SemestreEcole(
        id: map['id'] as String? ?? '',
        anneeId: map['anneeId'] as String? ?? '',
        code: CodeSemestre.depuisCle(map['code'] as String?),
        dateDebutIso: map['dateDebutIso'] as String? ?? maintenantIso(),
        dateFinIso: map['dateFinIso'] as String? ?? maintenantIso(),
        publie: map['publie'] as bool? ?? false,
        publieLeIso: map['publieLeIso'] as String?,
      );
}

/// Classe académique définie par filière, niveau et groupe.
class ClasseEcole {
  final String id;
  final String anneeId;
  final String filiere;
  final String niveau;
  final String groupe;
  final String creeLeIso;

  const ClasseEcole({
    required this.id,
    required this.anneeId,
    required this.filiere,
    required this.niveau,
    required this.groupe,
    required this.creeLeIso,
  });

  String get libelle => '$filiere $niveau · $groupe'.trim();

  ClasseEcole copyWith({
    String? anneeId,
    String? filiere,
    String? niveau,
    String? groupe,
  }) {
    return ClasseEcole(
      id: id,
      anneeId: anneeId ?? this.anneeId,
      filiere: filiere ?? this.filiere,
      niveau: niveau ?? this.niveau,
      groupe: groupe ?? this.groupe,
      creeLeIso: creeLeIso,
    );
  }

  Map<String, Object?> toMap() => {
        'id': id,
        'anneeId': anneeId,
        'filiere': filiere,
        'niveau': niveau,
        'groupe': groupe,
        'creeLeIso': creeLeIso,
      };

  factory ClasseEcole.fromMap(Map<String, Object?> map) => ClasseEcole(
        id: map['id'] as String? ?? '',
        anneeId: map['anneeId'] as String? ?? '',
        filiere: map['filiere'] as String? ?? '',
        niveau: map['niveau'] as String? ?? '',
        groupe: map['groupe'] as String? ?? '',
        creeLeIso: map['creeLeIso'] as String? ?? maintenantIso(),
      );
}

/// Définition d'une évaluation dans une matière (la somme des poids vaut 100 %).
class EvaluationModele {
  final String id;
  final String nom;
  final TypeEvaluationEcole type;
  final double poidsPourcentage;

  const EvaluationModele({
    required this.id,
    required this.nom,
    required this.type,
    required this.poidsPourcentage,
  });

  Map<String, Object?> toMap() => {
        'id': id,
        'nom': nom,
        'type': type.cle,
        'poidsPourcentage': poidsPourcentage,
      };

  factory EvaluationModele.fromMap(Map<String, Object?> map) =>
      EvaluationModele(
        id: map['id'] as String? ?? '',
        nom: map['nom'] as String? ?? '',
        type: TypeEvaluationEcole.depuisCle(map['type'] as String?),
        poidsPourcentage:
            (map['poidsPourcentage'] as num?)?.toDouble() ?? 0.0,
      );
}

/// Matière avec coefficient et évaluations pondérées totalisant 100 %.
class MatiereEcole {
  final String id;
  final String semestreId;
  final String code;
  final String nom;
  final double coefficient;
  final List<EvaluationModele> evaluations;
  final String creeLeIso;

  const MatiereEcole({
    required this.id,
    required this.semestreId,
    required this.code,
    required this.nom,
    required this.coefficient,
    required this.evaluations,
    required this.creeLeIso,
  });

  double get totalPoids =>
      evaluations.fold<double>(0.0, (somme, e) => somme + e.poidsPourcentage);

  bool get poidsValides => (totalPoids - 100.0).abs() < 0.01;

  Map<String, Object?> toMap() => {
        'id': id,
        'semestreId': semestreId,
        'code': code,
        'nom': nom,
        'coefficient': coefficient,
        'evaluations': evaluations.map((e) => e.toMap()).toList(),
        'creeLeIso': creeLeIso,
      };

  factory MatiereEcole.fromMap(Map<String, Object?> map) {
    final List<Object?> bruts =
        (map['evaluations'] as List<Object?>?) ?? const [];
    return MatiereEcole(
      id: map['id'] as String? ?? '',
      semestreId: map['semestreId'] as String? ?? '',
      code: map['code'] as String? ?? '',
      nom: map['nom'] as String? ?? '',
      coefficient: (map['coefficient'] as num?)?.toDouble() ?? 1.0,
      evaluations: bruts
          .whereType<Map<Object?, Object?>>()
          .map(
            (e) => EvaluationModele.fromMap(
              e.map((k, v) => MapEntry(k.toString(), v)),
            ),
          )
          .toList(),
      creeLeIso: map['creeLeIso'] as String? ?? maintenantIso(),
    );
  }
}

/// Compte enseignant.
class EnseignantEcole {
  final String id;
  final String codeAcces;
  final String prenom;
  final String nom;
  final String email;
  final String telephone;
  final String specialite;
  final bool actif;
  final String creeLeIso;
  final String modifieLeIso;

  const EnseignantEcole({
    required this.id,
    required this.codeAcces,
    required this.prenom,
    required this.nom,
    required this.email,
    this.telephone = '',
    this.specialite = '',
    this.actif = true,
    required this.creeLeIso,
    required this.modifieLeIso,
  });

  String get nomComplet => '$prenom $nom'.trim();

  EnseignantEcole copyWith({
    String? codeAcces,
    String? prenom,
    String? nom,
    String? email,
    String? telephone,
    String? specialite,
    bool? actif,
    String? modifieLeIso,
  }) {
    return EnseignantEcole(
      id: id,
      codeAcces: codeAcces ?? this.codeAcces,
      prenom: prenom ?? this.prenom,
      nom: nom ?? this.nom,
      email: email ?? this.email,
      telephone: telephone ?? this.telephone,
      specialite: specialite ?? this.specialite,
      actif: actif ?? this.actif,
      creeLeIso: creeLeIso,
      modifieLeIso: modifieLeIso ?? this.modifieLeIso,
    );
  }

  Map<String, Object?> toMap() => {
        'id': id,
        'codeAcces': codeAcces,
        'prenom': prenom,
        'nom': nom,
        'email': email,
        'telephone': telephone,
        'specialite': specialite,
        'actif': actif,
        'creeLeIso': creeLeIso,
        'modifieLeIso': modifieLeIso,
      };

  factory EnseignantEcole.fromMap(Map<String, Object?> map) => EnseignantEcole(
        id: map['id'] as String? ?? '',
        codeAcces: map['codeAcces'] as String? ?? '',
        prenom: map['prenom'] as String? ?? '',
        nom: map['nom'] as String? ?? '',
        email: map['email'] as String? ?? '',
        telephone: map['telephone'] as String? ?? '',
        specialite: map['specialite'] as String? ?? '',
        actif: map['actif'] as bool? ?? true,
        creeLeIso: map['creeLeIso'] as String? ?? maintenantIso(),
        modifieLeIso: map['modifieLeIso'] as String? ?? maintenantIso(),
      );
}

/// Modèle étudiant du nouveau module (nommé EtudiantEcole pour éviter tout
/// conflit avec le modèle Etudiant de lib/pages/gestion_etudiant/).
class EtudiantEcole {
  final String id;
  final String codeAcces;
  final String prenom;
  final String nom;
  final String dateNaissanceIso;
  final String email;
  final String telephone;
  final String? classeId;
  final bool actif;
  final String creeLeIso;
  final String modifieLeIso;

  const EtudiantEcole({
    required this.id,
    required this.codeAcces,
    required this.prenom,
    required this.nom,
    required this.dateNaissanceIso,
    required this.email,
    this.telephone = '',
    this.classeId,
    this.actif = true,
    required this.creeLeIso,
    required this.modifieLeIso,
  });

  String get nomComplet => '$prenom $nom'.trim();

  EtudiantEcole copyWith({
    String? codeAcces,
    String? prenom,
    String? nom,
    String? dateNaissanceIso,
    String? email,
    String? telephone,
    String? classeId,
    bool effacerClasse = false,
    bool? actif,
    String? modifieLeIso,
  }) {
    return EtudiantEcole(
      id: id,
      codeAcces: codeAcces ?? this.codeAcces,
      prenom: prenom ?? this.prenom,
      nom: nom ?? this.nom,
      dateNaissanceIso: dateNaissanceIso ?? this.dateNaissanceIso,
      email: email ?? this.email,
      telephone: telephone ?? this.telephone,
      classeId: effacerClasse ? null : (classeId ?? this.classeId),
      actif: actif ?? this.actif,
      creeLeIso: creeLeIso,
      modifieLeIso: modifieLeIso ?? this.modifieLeIso,
    );
  }

  Map<String, Object?> toMap() => {
        'id': id,
        'codeAcces': codeAcces,
        'prenom': prenom,
        'nom': nom,
        'dateNaissanceIso': dateNaissanceIso,
        'email': email,
        'telephone': telephone,
        'classeId': classeId,
        'actif': actif,
        'creeLeIso': creeLeIso,
        'modifieLeIso': modifieLeIso,
      };

  factory EtudiantEcole.fromMap(Map<String, Object?> map) => EtudiantEcole(
        id: map['id'] as String? ?? '',
        codeAcces: map['codeAcces'] as String? ?? '',
        prenom: map['prenom'] as String? ?? '',
        nom: map['nom'] as String? ?? '',
        dateNaissanceIso: map['dateNaissanceIso'] as String? ?? '',
        email: map['email'] as String? ?? '',
        telephone: map['telephone'] as String? ?? '',
        classeId: map['classeId'] as String?,
        actif: map['actif'] as bool? ?? true,
        creeLeIso: map['creeLeIso'] as String? ?? maintenantIso(),
        modifieLeIso: map['modifieLeIso'] as String? ?? maintenantIso(),
      );
}

/// Affectation d'un enseignant à une classe pour une matière donnée.
class AffectationEnseignantEcole {
  final String id;
  final String anneeId;
  final String enseignantId;
  final String classeId;
  final String matiereId;
  final String creeLeIso;

  const AffectationEnseignantEcole({
    required this.id,
    required this.anneeId,
    required this.enseignantId,
    required this.classeId,
    required this.matiereId,
    required this.creeLeIso,
  });

  Map<String, Object?> toMap() => {
        'id': id,
        'anneeId': anneeId,
        'enseignantId': enseignantId,
        'classeId': classeId,
        'matiereId': matiereId,
        'creeLeIso': creeLeIso,
      };

  factory AffectationEnseignantEcole.fromMap(Map<String, Object?> map) =>
      AffectationEnseignantEcole(
        id: map['id'] as String? ?? '',
        anneeId: map['anneeId'] as String? ?? '',
        enseignantId: map['enseignantId'] as String? ?? '',
        classeId: map['classeId'] as String? ?? '',
        matiereId: map['matiereId'] as String? ?? '',
        creeLeIso: map['creeLeIso'] as String? ?? maintenantIso(),
      );
}

/// Note saisie pour un étudiant et une évaluation donnée.
/// Une note manquante est représentée par `valeur == null` (jamais 0).
class NoteEcole {
  final String id;
  final String etudiantId;
  final String matiereId;
  final String evaluationId;
  final double? valeur;
  final String saisieParId;
  final String modifieeLeIso;

  const NoteEcole({
    required this.id,
    required this.etudiantId,
    required this.matiereId,
    required this.evaluationId,
    required this.valeur,
    required this.saisieParId,
    required this.modifieeLeIso,
  });

  Map<String, Object?> toMap() => {
        'id': id,
        'etudiantId': etudiantId,
        'matiereId': matiereId,
        'evaluationId': evaluationId,
        'valeur': valeur,
        'saisieParId': saisieParId,
        'modifieeLeIso': modifieeLeIso,
      };

  factory NoteEcole.fromMap(Map<String, Object?> map) => NoteEcole(
        id: map['id'] as String? ?? '',
        etudiantId: map['etudiantId'] as String? ?? '',
        matiereId: map['matiereId'] as String? ?? '',
        evaluationId: map['evaluationId'] as String? ?? '',
        valeur: (map['valeur'] as num?)?.toDouble(),
        saisieParId: map['saisieParId'] as String? ?? '',
        modifieeLeIso: map['modifieeLeIso'] as String? ?? maintenantIso(),
      );
}

/// Enregistrement d'absence / présence / retard par séance.
class AbsenceEcole {
  final String id;
  final String etudiantId;
  final String classeId;
  final String matiereId;
  final String enseignantId;
  final String dateSeanceIso;
  final StatutPresence statut;
  final bool justifiee;
  final String motif;

  const AbsenceEcole({
    required this.id,
    required this.etudiantId,
    required this.classeId,
    required this.matiereId,
    required this.enseignantId,
    required this.dateSeanceIso,
    required this.statut,
    this.justifiee = false,
    this.motif = '',
  });

  Map<String, Object?> toMap() => {
        'id': id,
        'etudiantId': etudiantId,
        'classeId': classeId,
        'matiereId': matiereId,
        'enseignantId': enseignantId,
        'dateSeanceIso': dateSeanceIso,
        'statut': statut.cle,
        'justifiee': justifiee,
        'motif': motif,
      };

  factory AbsenceEcole.fromMap(Map<String, Object?> map) => AbsenceEcole(
        id: map['id'] as String? ?? '',
        etudiantId: map['etudiantId'] as String? ?? '',
        classeId: map['classeId'] as String? ?? '',
        matiereId: map['matiereId'] as String? ?? '',
        enseignantId: map['enseignantId'] as String? ?? '',
        dateSeanceIso: map['dateSeanceIso'] as String? ?? maintenantIso(),
        statut: StatutPresence.depuisCle(map['statut'] as String?),
        justifiee: map['justifiee'] as bool? ?? false,
        motif: map['motif'] as String? ?? '',
      );
}

/// Annonce publiée par l'administration.
class AnnonceEcole {
  final String id;
  final String titre;
  final String contenu;
  final String auteurId;
  final List<RoleUtilisateur> cibles;
  final String? classeId;
  final String publieeLeIso;

  const AnnonceEcole({
    required this.id,
    required this.titre,
    required this.contenu,
    required this.auteurId,
    required this.cibles,
    this.classeId,
    required this.publieeLeIso,
  });

  Map<String, Object?> toMap() => {
        'id': id,
        'titre': titre,
        'contenu': contenu,
        'auteurId': auteurId,
        'cibles': cibles.map((r) => r.cle).toList(),
        'classeId': classeId,
        'publieeLeIso': publieeLeIso,
      };

  factory AnnonceEcole.fromMap(Map<String, Object?> map) {
    final List<Object?> rawCibles =
        (map['cibles'] as List<Object?>?) ?? const [];
    return AnnonceEcole(
      id: map['id'] as String? ?? '',
      titre: map['titre'] as String? ?? '',
      contenu: map['contenu'] as String? ?? '',
      auteurId: map['auteurId'] as String? ?? '',
      cibles: rawCibles
          .map((c) => RoleUtilisateur.depuisCle(c?.toString()))
          .toList(),
      classeId: map['classeId'] as String?,
      publieeLeIso: map['publieeLeIso'] as String? ?? maintenantIso(),
    );
  }
}

/// Créneau d'emploi du temps.
class CreneauEmploiEcole {
  final String id;
  final String anneeId;
  final String semestreId;
  final String classeId;
  final String matiereId;
  final String enseignantId;
  final JourSemaine jour;
  final String heureDebut;
  final String heureFin;
  final String salle;

  const CreneauEmploiEcole({
    required this.id,
    required this.anneeId,
    required this.semestreId,
    required this.classeId,
    required this.matiereId,
    required this.enseignantId,
    required this.jour,
    required this.heureDebut,
    required this.heureFin,
    required this.salle,
  });

  Map<String, Object?> toMap() => {
        'id': id,
        'anneeId': anneeId,
        'semestreId': semestreId,
        'classeId': classeId,
        'matiereId': matiereId,
        'enseignantId': enseignantId,
        'jour': jour.numero,
        'heureDebut': heureDebut,
        'heureFin': heureFin,
        'salle': salle,
      };

  factory CreneauEmploiEcole.fromMap(Map<String, Object?> map) =>
      CreneauEmploiEcole(
        id: map['id'] as String? ?? '',
        anneeId: map['anneeId'] as String? ?? '',
        semestreId: map['semestreId'] as String? ?? '',
        classeId: map['classeId'] as String? ?? '',
        matiereId: map['matiereId'] as String? ?? '',
        enseignantId: map['enseignantId'] as String? ?? '',
        jour: JourSemaine.depuisNumero(map['jour'] as int?),
        heureDebut: map['heureDebut'] as String? ?? '',
        heureFin: map['heureFin'] as String? ?? '',
        salle: map['salle'] as String? ?? '',
      );
}

/// Journal d'audit des modifications de notes (préparé pour l'étape 5).
class JournalNoteEcole {
  final String id;
  final String noteId;
  final String etudiantId;
  final String matiereId;
  final String evaluationId;
  final double? ancienneValeur;
  final double? nouvelleValeur;
  final String auteurId;
  final RoleUtilisateur auteurRole;
  final String dateModificationIso;
  final String motif;

  const JournalNoteEcole({
    required this.id,
    required this.noteId,
    required this.etudiantId,
    required this.matiereId,
    required this.evaluationId,
    required this.ancienneValeur,
    required this.nouvelleValeur,
    required this.auteurId,
    required this.auteurRole,
    required this.dateModificationIso,
    this.motif = '',
  });

  Map<String, Object?> toMap() => {
        'id': id,
        'noteId': noteId,
        'etudiantId': etudiantId,
        'matiereId': matiereId,
        'evaluationId': evaluationId,
        'ancienneValeur': ancienneValeur,
        'nouvelleValeur': nouvelleValeur,
        'auteurId': auteurId,
        'auteurRole': auteurRole.cle,
        'dateModificationIso': dateModificationIso,
        'motif': motif,
      };

  factory JournalNoteEcole.fromMap(Map<String, Object?> map) =>
      JournalNoteEcole(
        id: map['id'] as String? ?? '',
        noteId: map['noteId'] as String? ?? '',
        etudiantId: map['etudiantId'] as String? ?? '',
        matiereId: map['matiereId'] as String? ?? '',
        evaluationId: map['evaluationId'] as String? ?? '',
        ancienneValeur: (map['ancienneValeur'] as num?)?.toDouble(),
        nouvelleValeur: (map['nouvelleValeur'] as num?)?.toDouble(),
        auteurId: map['auteurId'] as String? ?? '',
        auteurRole: RoleUtilisateur.depuisCle(map['auteurRole'] as String?),
        dateModificationIso:
            map['dateModificationIso'] as String? ?? maintenantIso(),
        motif: map['motif'] as String? ?? '',
      );
}

/// État anti-force brute persisté par rôle (blocage 1 minute après 5 échecs).
class EtatSecuriteConnexion {
  final RoleUtilisateur role;
  final int echecsConsecutifs;
  final String? bloqueJusquaIso;

  const EtatSecuriteConnexion({
    required this.role,
    this.echecsConsecutifs = 0,
    this.bloqueJusquaIso,
  });

  DateTime? get bloqueJusqua =>
      bloqueJusquaIso != null ? DateTime.tryParse(bloqueJusquaIso!) : null;

  bool estBloque(DateTime maintenant) {
    final DateTime? fin = bloqueJusqua;
    return fin != null && fin.isAfter(maintenant);
  }

  int secondesRestantes(DateTime maintenant) {
    final DateTime? fin = bloqueJusqua;
    if (fin == null || !fin.isAfter(maintenant)) return 0;
    final int ms = fin.difference(maintenant).inMilliseconds;
    return (ms / 1000).ceil();
  }

  Map<String, Object?> toMap() => {
        'role': role.cle,
        'echecsConsecutifs': echecsConsecutifs,
        'bloqueJusquaIso': bloqueJusquaIso,
      };

  factory EtatSecuriteConnexion.fromMap(Map<String, Object?> map) =>
      EtatSecuriteConnexion(
        role: RoleUtilisateur.depuisCle(map['role'] as String?),
        echecsConsecutifs: map['echecsConsecutifs'] as int? ?? 0,
        bloqueJusquaIso: map['bloqueJusquaIso'] as String?,
      );
}
