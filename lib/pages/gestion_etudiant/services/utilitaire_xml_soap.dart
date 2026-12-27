import '../modeles/etudiant.modele.dart';

// Responsabilité unique : construction d'enveloppes XML SOAP 1.1 et analyse des réponses
class UtilitaireXmlSoap {
  static const String espaceNomService = 'http://ws.demosoap/';

  // Échappe les caractères spéciaux XML
  static String echapperXml(String texte) {
    return texte
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&apos;');
  }

  // Déséchappe les entités XML de base
  static String deseschapperXml(String texte) {
    return texte
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('&quot;', '"')
        .replaceAll('&apos;', "'")
        .replaceAll('&amp;', '&');
  }

  // Enveloppe un corps d'opération dans une requête SOAP 1.1 standard
  static String construireEnveloppe(String contenuCorps) {
    return '<?xml version="1.0" encoding="utf-8"?>'
        '<soapenv:Envelope '
        'xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" '
        'xmlns:ws="$espaceNomService">'
        '<soapenv:Header/>'
        '<soapenv:Body>$contenuCorps</soapenv:Body>'
        '</soapenv:Envelope>';
  }

  // Sérialise un étudiant en éléments XML attendus par demosoap.dao.Student
  static String serialiserChampsEtudiant(Etudiant etudiant) {
    return '<dateBirthStudent>${echapperXml(etudiant.dateNaissance.trim())}</dateBirthStudent>'
        '<firstNameStudent>${echapperXml(etudiant.prenom.trim())}</firstNameStudent>'
        '<lastNameStudent>${echapperXml(etudiant.nom.trim())}</lastNameStudent>';
  }

  // Vérifie si la réponse contient une erreur SOAP (<Fault>) et renvoie le message associé
  static String? extraireErreurSoap(String xmlReponse) {
    final String? faute = extraireValeurBalise(xmlReponse, 'faultstring');
    if (faute != null && faute.isNotEmpty) {
      return faute;
    }
    return null;
  }

  // Extrait le texte de la première occurrence d'une balise (avec ou sans préfixe de namespace)
  static String? extraireValeurBalise(String xml, String nomBalise) {
    final RegExp expression = RegExp(
      '<(?:[a-zA-Z0-9_-]+:)?$nomBalise(?:\\s[^>]*)?>(.*?)</(?:[a-zA-Z0-9_-]+:)?$nomBalise>',
      dotAll: true,
    );
    final RegExpMatch? correspondance = expression.firstMatch(xml);
    if (correspondance == null) return null;
    return deseschapperXml(correspondance.group(1)!.trim());
  }

  // Extrait la liste d'étudiants contenue dans les balises <return> d'une réponse JAX-WS
  static List<Etudiant> extraireListeEtudiants(String xmlReponse) {
    final RegExp expressionRetour = RegExp(
      '<(?:[a-zA-Z0-9_-]+:)?return(?:\\s[^>]*)?>(.*?)</(?:[a-zA-Z0-9_-]+:)?return>',
      dotAll: true,
    );

    final List<Etudiant> etudiants = [];
    for (final RegExpMatch match in expressionRetour.allMatches(xmlReponse)) {
      final String bloc = match.group(1) ?? '';
      final Etudiant? etudiant = _construireEtudiantDepuisBloc(bloc);
      if (etudiant != null && etudiant.possedeIdentifiantValide) {
        etudiants.add(etudiant);
      }
    }
    return etudiants;
  }

  // Extrait un étudiant unique depuis la première balise <return>
  static Etudiant? extraireEtudiantUnique(String xmlReponse) {
    final List<Etudiant> liste = extraireListeEtudiants(xmlReponse);
    if (liste.isEmpty) return null;
    return liste.first;
  }

  static Etudiant? _construireEtudiantDepuisBloc(String blocXml) {
    final String? texteId = extraireValeurBalise(blocXml, 'idStudent');
    final int? identifiant = int.tryParse(texteId ?? '');
    if (identifiant == null || identifiant <= 0) {
      return null;
    }

    return Etudiant(
      identifiant: identifiant,
      prenom: extraireValeurBalise(blocXml, 'firstNameStudent') ?? '',
      nom: extraireValeurBalise(blocXml, 'lastNameStudent') ?? '',
      dateNaissance: extraireValeurBalise(blocXml, 'dateBirthStudent') ?? '',
    );
  }
}
