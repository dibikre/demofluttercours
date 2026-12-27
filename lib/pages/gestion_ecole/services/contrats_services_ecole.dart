import '../modeles/modeles_ecole.dart';

/// Contrat du service d'authentification et de session.
/// Permet de remplacer Sembast par un serveur distant sans toucher aux écrans.
abstract class ContratAuthEcole {
  SessionEcole? get sessionActive;

  Future<bool> aUnAdministrateur();

  Future<SessionEcole> creerPremierAdministrateur({
    required String prenom,
    required String nom,
    required String email,
    String? chiffresPersonnalises,
  });

  Future<String> genererCodeDisponible();

  Future<int> secondesBlocageRestantes(RoleUtilisateur role);

  Future<SessionEcole> connecter({
    required RoleUtilisateur role,
    required String chiffres,
  });

  void deconnecter();

  /// Vérifie que la session active correspond bien au rôle attendu.
  SessionEcole verifierRole(RoleUtilisateur roleAttendu);
}

/// Contrat du service d'administration (implémenté à l'étape 2).
abstract class ContratAdminEcole {
  Future<List<AnneeScolaireEcole>> listerAnnees();
  Future<List<SemestreEcole>> listerSemestres(String anneeId);
  Future<List<ClasseEcole>> listerClasses({String? anneeId});
  Future<List<MatiereEcole>> listerMatieres({String? semestreId});
  Future<List<EnseignantEcole>> listerEnseignants();
  Future<List<EtudiantEcole>> listerEtudiants({String? classeId});
}

/// Contrat du service enseignant (implémenté à l'étape 3).
abstract class ContratEnseignantEcole {
  Future<List<AffectationEnseignantEcole>> listerMesAffectations();
  Future<List<NoteEcole>> listerNotesMatiere(String classeId, String matiereId);
  Future<List<AbsenceEcole>> listerAbsencesSeance({
    required String classeId,
    required String matiereId,
    required String dateSeanceIso,
  });
}

/// Contrat du service étudiant en lecture seule (implémenté à l'étape 4).
abstract class ContratEtudiantEcole {
  Future<List<NoteEcole>> listerMesNotes({String? semestreId});
  Future<List<AbsenceEcole>> listerMesAbsences();
  Future<List<AnnonceEcole>> listerAnnoncesVisibles();
  Future<List<CreneauEmploiEcole>> listerMonEmploiDuTemps({
    required String semestreId,
  });
}
