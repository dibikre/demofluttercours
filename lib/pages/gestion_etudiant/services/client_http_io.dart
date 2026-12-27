import 'dart:convert';
import 'dart:io';

import 'reponse_http_simple.dart';

// Adaptateur HTTP pour Android, iOS et Desktop (basé sur dart:io)
Future<ReponseHttpSimple> executerRequeteHttp({
  required String methode,
  required String url,
  Map<String, String>? entetes,
  String? corps,
  Duration delaiExpiration = const Duration(seconds: 10),
}) async {
  final Uri uri = Uri.parse(url);
  final HttpClient client = HttpClient()..connectionTimeout = delaiExpiration;

  try {
    final HttpClientRequest requete = await client
        .openUrl(methode, uri)
        .timeout(delaiExpiration);

    entetes?.forEach((cle, valeur) {
      requete.headers.set(cle, valeur);
    });

    if (corps != null) {
      final List<int> octets = utf8.encode(corps);
      requete.contentLength = octets.length;
      requete.add(octets);
    }

    final HttpClientResponse reponse = await requete.close().timeout(delaiExpiration);
    final String texteReponse = await utf8.decoder.bind(reponse).join();

    return ReponseHttpSimple(
      codeStatut: reponse.statusCode,
      corps: texteReponse,
    );
  } on SocketException catch (e) {
    throw Exception('Impossible de joindre le serveur ($uri) : ${e.message}');
  } finally {
    client.close(force: true);
  }
}
