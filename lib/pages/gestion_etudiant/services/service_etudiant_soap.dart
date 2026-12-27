import '../modeles/etudiant.modele.dart';
import 'client_http_adaptateur.dart';
import 'reponse_http_simple.dart';
import 'service_etudiant.contrat.dart';
import 'utilitaire_xml_soap.dart';

// Implémentation cliente du service SOAP exposé par SOAP_COURS (/demoWsSoap)
class ServiceEtudiantSoap implements ServiceEtudiantContrat {
  static const String urlParDefaut = 'http://localhost:8080/wssoap2/demoWsSoap';
  static const Duration delaiExpiration = Duration(seconds: 10);

  String _urlBase;

  ServiceEtudiantSoap({String? urlInitiale})
      : _urlBase = (urlInitiale ?? urlParDefaut).trim();

  @override
  String get libelleProtocole => 'SOAP';

  @override
  String get urlBase => _urlBase;

  @override
  void definirUrlBase(String nouvelleUrl) {
    _urlBase = nouvelleUrl.trim();
  }

  Future<String> _envoyerRequeteSoap(String contenuCorps) async {
    final String enveloppe = UtilitaireXmlSoap.construireEnveloppe(contenuCorps);
    final ReponseHttpSimple reponse = await executerRequeteHttp(
      methode: 'POST',
      url: _urlBase,
      entetes: {
        'Content-Type': 'text/xml; charset=utf-8',
        'SOAPAction': '""',
      },
      corps: enveloppe,
      delaiExpiration: delaiExpiration,
    );

    final String? erreurSoap = UtilitaireXmlSoap.extraireErreurSoap(reponse.corps);
    if (erreurSoap != null) {
      throw Exception('Erreur SOAP : $erreurSoap');
    }

    if (reponse.codeStatut < 200 || reponse.codeStatut >= 300) {
      throw Exception('Erreur HTTP ${reponse.codeStatut} du service SOAP');
    }
    return reponse.corps;
  }

  @override
  Future<List<Etudiant>> listerEtudiants() async {
    final String xmlReponse = await _envoyerRequeteSoap('<ws:getAllStudent/>');
    return UtilitaireXmlSoap.extraireListeEtudiants(xmlReponse);
  }

  @override
  Future<Etudiant?> obtenirEtudiantParId(int identifiant) async {
    final String xmlReponse = await _envoyerRequeteSoap(
      '<ws:getStudentById><arg0>$identifiant</arg0></ws:getStudentById>',
    );
    return UtilitaireXmlSoap.extraireEtudiantUnique(xmlReponse);
  }

  @override
  Future<ResultatOperationEtudiant> ajouterEtudiant(Etudiant etudiant) async {
    final String champsXml = UtilitaireXmlSoap.serialiserChampsEtudiant(etudiant);
    await _envoyerRequeteSoap(
      '<ws:addStudent><arg0>$champsXml</arg0></ws:addStudent>',
    );
    return const ResultatOperationEtudiant(
      message: 'Etudiant ajouté',
    );
  }

  @override
  Future<ResultatOperationEtudiant> modifierEtudiant(
      int identifiant,
      Etudiant etudiant,
      ) async {
    final String champsXml = UtilitaireXmlSoap.serialiserChampsEtudiant(etudiant);
    final String xmlReponse = await _envoyerRequeteSoap(
      '<ws:updateStudent><arg0>$identifiant</arg0><arg1>$champsXml</arg1></ws:updateStudent>',
    );
    final List<Etudiant> liste = UtilitaireXmlSoap.extraireListeEtudiants(xmlReponse);
    return ResultatOperationEtudiant(
      message: 'Etudiant $identifiant modifié',
      etudiants: liste,
    );
  }

  @override
  Future<ResultatOperationEtudiant> supprimerEtudiant(int identifiant) async {
    final String xmlReponse = await _envoyerRequeteSoap(
      '<ws:deleteStudentById><arg0>$identifiant</arg0></ws:deleteStudentById>',
    );
    final List<Etudiant> liste = UtilitaireXmlSoap.extraireListeEtudiants(xmlReponse);
    return ResultatOperationEtudiant(
      message: 'Etudiant $identifiant supprimé',
      etudiants: liste,
    );
  }
}
