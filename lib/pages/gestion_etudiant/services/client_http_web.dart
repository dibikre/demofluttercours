import 'dart:async';
// ignore: avoid_web_libraries_in_flutter, deprecated_member_use
import 'dart:html' as html;

import 'reponse_http_simple.dart';

// Adaptateur HTTP pour Flutter Web (évite dart:io et Platform._version)
Future<ReponseHttpSimple> executerRequeteHttp({
  required String methode,
  required String url,
  Map<String, String>? entetes,
  String? corps,
  Duration delaiExpiration = const Duration(seconds: 10),
}) {
  final Completer<ReponseHttpSimple> completeur = Completer<ReponseHttpSimple>();
  final html.HttpRequest requete = html.HttpRequest();

  requete.open(methode, url);
  requete.timeout = delaiExpiration.inMilliseconds;

  entetes?.forEach((cle, valeur) {
    requete.setRequestHeader(cle, valeur);
  });

  requete.onLoad.listen((_) {
    if (!completeur.isCompleted) {
      completeur.complete(
        ReponseHttpSimple(
          codeStatut: requete.status ?? 0,
          corps: requete.responseText ?? '',
        ),
      );
    }
  });

  requete.onError.listen((_) {
    if (!completeur.isCompleted) {
      completeur.completeError(
        Exception(
          'Requête bloquée ou serveur inaccessible ($url). '
          'Sur Flutter Web, vérifiez que CORS est autorisé ou testez sur émulateur/desktop.',
        ),
      );
    }
  });

  requete.onTimeout.listen((_) {
    if (!completeur.isCompleted) {
      completeur.completeError(
        Exception('Délai d\'attente dépassé pour $url.'),
      );
    }
  });

  if (corps != null) {
    requete.send(corps);
  } else {
    requete.send();
  }

  return completeur.future;
}
