import 'dart:convert';

import '../modeles/etudiant.modele.dart';
import 'client_http_adaptateur.dart';
import 'reponse_http_simple.dart';
import 'service_etudiant.contrat.dart';

// Implémentation cliente de l'API REST exposée par REST_SDDI4 (@Path("/stdsoir"))
class ServiceEtudiantRest implements ServiceEtudiantContrat {
  static const String urlParDefaut = 'http://localhost:8080/SDDI4/stdsoir';
  static const Duration delaiExpiration = Duration(seconds: 10);

  String _urlBase;

  ServiceEtudiantRest({String? urlInitiale})
    : _urlBase = _nettoyerUrl(urlInitiale ?? urlParDefaut);

  @override
  String get libelleProtocole => 'REST';

  @override
  String get urlBase => _urlBase;

  @override
  void definirUrlBase(String nouvelleUrl) {
    _urlBase = _nettoyerUrl(nouvelleUrl);
  }

  static String _nettoyerUrl(String url) {
    final String propre = url.trim();
    if (propre.endsWith('/')) {
      return propre.substring(0, propre.length - 1);
    }
    return propre;
  }

  Future<String> _executerRequete({
    required String methode,
    String chemin = '',
    Map<String, dynamic>? corpsJson,
  }) async {
    final Map<String, String> entetes = {
      'Accept': 'application/json, text/plain',
    };
    String? corpsTexte;
    if (corpsJson != null) {
      entetes['Content-Type'] = 'application/json; charset=utf-8';
      corpsTexte = jsonEncode(corpsJson);
    }

    final ReponseHttpSimple reponse = await executerRequeteHttp(
      methode: methode,
      url: '$_urlBase$chemin',
      entetes: entetes,
      corps: corpsTexte,
      delaiExpiration: delaiExpiration,
    );

    if (reponse.codeStatut < 200 || reponse.codeStatut >= 300) {
      final String detail = reponse.corps.trim().isEmpty
          ? 'Erreur HTTP ${reponse.codeStatut}'
          : 'Erreur HTTP ${reponse.codeStatut} : ${reponse.corps.trim()}';
      throw Exception(detail);
    }
    return reponse.corps;
  }

  @override
  Future<List<Etudiant>> listerEtudiants() async {
    final String corps = await _executerRequete(methode: 'GET', chemin: '/all');
    if (corps.trim().isEmpty) return [];

    final dynamic decode = jsonDecode(corps);
    if (decode is List) {
      return decode
          .whereType<Map<String, dynamic>>()
          .map(Etudiant.depuisJson)
          .toList();
    }
    return [];
  }

  @override
  Future<Etudiant?> obtenirEtudiantParId(int identifiant) async {
    final String corps = await _executerRequete(
      methode: 'GET',
      chemin: '/$identifiant',
    );
    if (corps.trim().isEmpty || corps.trim() == 'null') return null;

    final dynamic decode = jsonDecode(corps);
    if (decode is Map<String, dynamic>) {
      return Etudiant.depuisJson(decode);
    }
    return null;
  }

  @override
  Future<ResultatOperationEtudiant> ajouterEtudiant(Etudiant etudiant) async {
    final String reponse = await _executerRequete(
      methode: 'POST',
      corpsJson: etudiant.versJson(),
    );
    return ResultatOperationEtudiant(
      message: reponse.trim().isEmpty ? 'Etudiant ajouté' : reponse.trim(),
    );
  }

  @override
  Future<ResultatOperationEtudiant> modifierEtudiant(
    int identifiant,
    Etudiant etudiant,
  ) async {
    final String reponse = await _executerRequete(
      methode: 'PUT',
      chemin: '/$identifiant',
      corpsJson: etudiant.versJson(),
    );
    final List<Etudiant> liste = await listerEtudiants();
    return ResultatOperationEtudiant(
      message: reponse.trim().isEmpty
          ? 'Etudiant $identifiant modifié'
          : reponse.trim(),
      etudiants: liste,
    );
  }

  @override
  Future<ResultatOperationEtudiant> supprimerEtudiant(int identifiant) async {
    final String reponse = await _executerRequete(
      methode: 'DELETE',
      chemin: '/$identifiant',
    );
    final List<Etudiant> liste = await listerEtudiants();
    return ResultatOperationEtudiant(
      message: reponse.trim().isEmpty
          ? 'Etudiant $identifiant supprimé'
          : reponse.trim(),
      etudiants: liste,
    );
  }
}
