import 'package:flutter/foundation.dart';

import '../modeles/etudiant.modele.dart';
import '../services/service_etudiant.contrat.dart';

// Contrôleur gérant l'état et la logique des opérations étudiants (MVC)
class ControleurGestionEtudiant extends ChangeNotifier {
  final ServiceEtudiantContrat service;

  bool _chargementEnCours = false;
  bool _estErreur = false;
  String _messageStatut = '';
  List<Etudiant> _etudiants = [];

  ControleurGestionEtudiant({required this.service});

  bool get chargementEnCours => _chargementEnCours;
  bool get estErreur => _estErreur;
  String get messageStatut => _messageStatut;
  List<Etudiant> get etudiants => List.unmodifiable(_etudiants);
  String get urlBase => service.urlBase;
  String get libelleProtocole => service.libelleProtocole;

  void mettreAJourUrlBase(String nouvelleUrl) {
    if (nouvelleUrl.trim().isNotEmpty) {
      service.definirUrlBase(nouvelleUrl.trim());
    }
  }

  // Action 1 : Ajouter un étudiant
  Future<bool> ajouter({
    required String prenom,
    required String nom,
    required String dateNaissance,
    required String enseignant,
    required String matiere,
    required String texteNote,
  }) async {
    final String? erreurValidation = _validerChampsEtudiant(
      prenom,
      nom,
      dateNaissance,
      enseignant,
      matiere,
      texteNote,
    );
    if (erreurValidation != null) {
      _definirMessage(erreurValidation, estErreur: true);
      return false;
    }

    final double? note = _parserNote(texteNote);
    final Etudiant nouveau = Etudiant(
      prenom: prenom.trim(),
      nom: nom.trim(),
      dateNaissance: dateNaissance.trim(),
      enseignant: enseignant.trim(),
      matiere: matiere.trim(),
      note: note,
      statut: Etudiant.calculerStatut(note),
    );

    return _executerOperation(() async {
      final ResultatOperationEtudiant resultat = await service.ajouterEtudiant(nouveau);
      if (resultat.etudiants != null) {
        _etudiants = resultat.etudiants!;
      }
      _definirMessage(resultat.message, estErreur: false);
    });
  }

  // Action 2 : Afficher tous les étudiants ou rechercher par identifiant si saisi
  Future<bool> afficher({String texteIdentifiant = ''}) async {
    final String idPropre = texteIdentifiant.trim();
    if (idPropre.isNotEmpty) {
      final int? identifiant = int.tryParse(idPropre);
      if (identifiant == null || identifiant <= 0) {
        _definirMessage('Veuillez saisir un ID numérique positif.', estErreur: true);
        return false;
      }

      return _executerOperation(() async {
        final Etudiant? trouve = await service.obtenirEtudiantParId(identifiant);
        if (trouve == null) {
          _etudiants = [];
          _definirMessage('Aucun étudiant trouvé pour l\'ID $identifiant.', estErreur: true);
        } else {
          _etudiants = [trouve];
          _definirMessage('Étudiant $identifiant chargé.', estErreur: false);
        }
      });
    }

    return _executerOperation(() async {
      _etudiants = await service.listerEtudiants();
      final int total = _etudiants.length;
      _definirMessage(
        total == 0
            ? 'Aucun étudiant enregistré.'
            : '$total étudiant(s) affiché(s).',
        estErreur: false,
      );
    });
  }

  // Action 3 : Modifier un étudiant existant
  Future<bool> modifier({
    required String texteIdentifiant,
    required String prenom,
    required String nom,
    required String dateNaissance,
    required String enseignant,
    required String matiere,
    required String texteNote,
  }) async {
    final int? identifiant = _validerIdentifiant(texteIdentifiant);
    if (identifiant == null) {
      _definirMessage('Veuillez saisir un ID valide pour modifier.', estErreur: true);
      return false;
    }

    final String? erreurValidation = _validerChampsEtudiant(
      prenom,
      nom,
      dateNaissance,
      enseignant,
      matiere,
      texteNote,
    );
    if (erreurValidation != null) {
      _definirMessage(erreurValidation, estErreur: true);
      return false;
    }

    final double? note = _parserNote(texteNote);
    final Etudiant misAJour = Etudiant(
      identifiant: identifiant,
      prenom: prenom.trim(),
      nom: nom.trim(),
      dateNaissance: dateNaissance.trim(),
      enseignant: enseignant.trim(),
      matiere: matiere.trim(),
      note: note,
      statut: Etudiant.calculerStatut(note),
    );

    return _executerOperation(() async {
      final ResultatOperationEtudiant resultat = await service.modifierEtudiant(
        identifiant,
        misAJour,
      );
      if (resultat.etudiants != null) {
        _etudiants = resultat.etudiants!;
      }
      _definirMessage(resultat.message, estErreur: false);
    });
  }

  // Action 4 : Supprimer un étudiant par identifiant
  Future<bool> supprimer({required String texteIdentifiant}) async {
    final int? identifiant = _validerIdentifiant(texteIdentifiant);
    if (identifiant == null) {
      _definirMessage('Veuillez saisir un ID valide pour supprimer.', estErreur: true);
      return false;
    }

    return _executerOperation(() async {
      final ResultatOperationEtudiant resultat = await service.supprimerEtudiant(
        identifiant,
      );
      if (resultat.etudiants != null) {
        _etudiants = resultat.etudiants!;
      }
      _definirMessage(resultat.message, estErreur: false);
    });
  }

  // Action 5 : Effacer l'état affiché (les champs texte sont vidés par la vue)
  void effacerAffichage() {
    _etudiants = [];
    _messageStatut = 'Champs et affichage effacés.';
    _estErreur = false;
    notifyListeners();
  }

  int? _validerIdentifiant(String texteIdentifiant) {
    final int? valeur = int.tryParse(texteIdentifiant.trim());
    if (valeur == null || valeur <= 0) return null;
    return valeur;
  }

  double? _parserNote(String texteNote) {
    final String propre = texteNote.trim().replaceAll(',', '.');
    if (propre.isEmpty) return null;
    return double.tryParse(propre);
  }

  String? _validerChampsEtudiant(
    String prenom,
    String nom,
    String dateNaissance,
    String enseignant,
    String matiere,
    String texteNote,
  ) {
    if (prenom.trim().isEmpty || nom.trim().isEmpty) {
      return 'Le prénom et le nom sont obligatoires.';
    }
    if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(dateNaissance.trim())) {
      return 'La date doit respecter le format AAAA-MM-JJ.';
    }
    if (enseignant.trim().isEmpty || matiere.trim().isEmpty) {
      return 'L\'enseignant et la matière sont obligatoires.';
    }
    if (texteNote.trim().isNotEmpty) {
      final double? note = _parserNote(texteNote);
      if (note == null || note < 0 || note > 20) {
        return 'La note doit être un nombre entre 0 et 20.';
      }
    }
    return null;
  }

  Future<bool> _executerOperation(Future<void> Function() action) async {
    _chargementEnCours = true;
    _estErreur = false;
    _messageStatut = '';
    notifyListeners();

    try {
      await action();
      return !_estErreur;
    } catch (e) {
      final String detail = e.toString().replaceFirst('Exception: ', '');
      _definirMessage(detail, estErreur: true);
      return false;
    } finally {
      _chargementEnCours = false;
      notifyListeners();
    }
  }

  void _definirMessage(String message, {required bool estErreur}) {
    _messageStatut = message;
    _estErreur = estErreur;
    notifyListeners();
  }
}
