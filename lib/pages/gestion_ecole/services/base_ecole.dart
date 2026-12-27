import 'package:sembast/sembast.dart';

import 'base_ecole_adaptateur.dart';

/// Gestionnaire unique de la base locale Sembast (Android/Web).
/// Démarre toujours avec une base vide, sans aucune donnée fictive.
class BaseEcole {
  BaseEcole._();

  static final BaseEcole instance = BaseEcole._();

  static const String nomBaseDefaut = 'estem_gestion_ecole';

  Database? _db;

  // Stores typés (clés chaîne ISO/UUID)
  final StoreRef<String, Map<String, Object?>> admins =
      stringMapStoreFactory.store('admins');
  final StoreRef<String, Map<String, Object?>> enseignants =
      stringMapStoreFactory.store('enseignants');
  final StoreRef<String, Map<String, Object?>> etudiants =
      stringMapStoreFactory.store('etudiants');
  final StoreRef<String, Map<String, Object?>> annees =
      stringMapStoreFactory.store('annees');
  final StoreRef<String, Map<String, Object?>> semestres =
      stringMapStoreFactory.store('semestres');
  final StoreRef<String, Map<String, Object?>> classes =
      stringMapStoreFactory.store('classes');
  final StoreRef<String, Map<String, Object?>> matieres =
      stringMapStoreFactory.store('matieres');
  final StoreRef<String, Map<String, Object?>> affectations =
      stringMapStoreFactory.store('affectations');
  final StoreRef<String, Map<String, Object?>> notes =
      stringMapStoreFactory.store('notes');
  final StoreRef<String, Map<String, Object?>> absences =
      stringMapStoreFactory.store('absences');
  final StoreRef<String, Map<String, Object?>> annonces =
      stringMapStoreFactory.store('annonces');
  final StoreRef<String, Map<String, Object?>> emplois =
      stringMapStoreFactory.store('emplois');
  final StoreRef<String, Map<String, Object?>> journalNotes =
      stringMapStoreFactory.store('journal_notes');
  final StoreRef<String, Map<String, Object?>> securiteConnexion =
      stringMapStoreFactory.store('securite_connexion');

  bool get estOuverte => _db != null;

  /// Ouvre la base persistante de la plateforme courante.
  Future<Database> obtenirBase() async {
    if (_db != null) return _db!;
    _db = await ouvrirBasePlateforme(nomBaseDefaut);
    return _db!;
  }

  /// Injecte une base personnalisée (ex. `databaseFactoryMemory` pour les tests).
  void utiliserBasePourTest(Database db) {
    _db = db;
  }

  /// Ferme proprement la base active.
  Future<void> fermer() async {
    await _db?.close();
    _db = null;
  }
}
