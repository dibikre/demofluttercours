import '../modeles/etudiant.modele.dart';

// Résultat unifié d'une opération CRUD sur les étudiants
class ResultatOperationEtudiant {
  final String message;
  final List<Etudiant>? etudiants;

  const ResultatOperationEtudiant({
    required this.message,
    this.etudiants,
  });
}

// Contrat d'abstraction du service étudiant (API REST)
abstract class ServiceEtudiantContrat {
  String get libelleProtocole;
  String get urlBase;

  void definirUrlBase(String nouvelleUrl);

  Future<List<Etudiant>> listerEtudiants();
  Future<Etudiant?> obtenirEtudiantParId(int identifiant);
  Future<ResultatOperationEtudiant> ajouterEtudiant(Etudiant etudiant);
  Future<ResultatOperationEtudiant> modifierEtudiant(
    int identifiant,
    Etudiant etudiant,
  );
  Future<ResultatOperationEtudiant> supprimerEtudiant(int identifiant);
}
