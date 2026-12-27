import 'dart:convert';

import '../../gestion_etudiant/services/client_http_adaptateur.dart';
import '../../gestion_etudiant/services/reponse_http_simple.dart';
import '../configuration_meteo.dart';
import '../modeles/meteo.modele.dart';

// Service d'appel à l'API OpenWeather (compatible Mobile, Desktop et Web)
class ServiceMeteo {
  static const Duration delaiExpiration = Duration(seconds: 10);

  Future<Meteo> obtenirMeteoParVille(String ville) async {
    final String villePropre = ville.trim();
    if (villePropre.isEmpty) {
      throw Exception('Veuillez saisir le nom d\'une ville.');
    }

    final String cle = cleApiOpenWeather.trim();
    if (cle.isEmpty || cle == 'METTRE_VOTRE_CLE_API_OPENWEATHER_ICI') {
      throw Exception(
        'Clé API OpenWeather manquante. Renseignez la constante cleApiOpenWeather '
        'dans lib/pages/meteo/configuration_meteo.dart.',
      );
    }

    final String url =
        '$urlBaseOpenWeather'
        '?q=${Uri.encodeQueryComponent(villePropre)}'
        '&appid=${Uri.encodeQueryComponent(cle)}'
        '&units=metric'
        '&lang=fr';

    final ReponseHttpSimple reponse = await executerRequeteHttp(
      methode: 'GET',
      url: url,
      entetes: {'Accept': 'application/json'},
      delaiExpiration: delaiExpiration,
    );

    if (reponse.codeStatut == 401) {
      throw Exception(
        'Clé API OpenWeather invalide ou pas encore activée (HTTP 401).',
      );
    }
    if (reponse.codeStatut == 404) {
      throw Exception('Ville "$villePropre" introuvable (HTTP 404).');
    }
    if (reponse.codeStatut < 200 || reponse.codeStatut >= 300) {
      throw Exception(
        'Erreur OpenWeather HTTP ${reponse.codeStatut} : ${reponse.corps.trim()}',
      );
    }

    final dynamic decode = jsonDecode(reponse.corps);
    if (decode is! Map<String, dynamic>) {
      throw Exception('Réponse JSON inattendue de OpenWeather.');
    }

    return Meteo.depuisJson(decode);
  }
}
