// Modèle métier représentant un étudiant exposé par l'API REST (REST_SDDI4)
class Etudiant {
  final int? identifiant;
  final String prenom;
  final String nom;
  final String dateNaissance; // Format AAAA-MM-JJ
  final String enseignant;
  final String matiere;
  final double? note;
  final String statut; // "validée" ou "échouée"

  const Etudiant({
    this.identifiant,
    required this.prenom,
    required this.nom,
    required this.dateNaissance,
    this.enseignant = '',
    this.matiere = '',
    this.note,
    this.statut = '',
  });

  // Calcule le statut automatiquement à partir de la note
  static String calculerStatut(double? note) {
    if (note == null) return '';
    return note >= 10.0 ? 'validée' : 'échouée';
  }

  // Construction depuis un objet JSON renvoyé par l'API REST (REST_SDDI4)
  factory Etudiant.depuisJson(Map<String, dynamic> donnees) {
    final dynamic valeurId = donnees['idStudent'];
    final int? idParse = valeurId is int
        ? valeurId
        : int.tryParse(valeurId?.toString() ?? '');

    final dynamic valeurNote = donnees['note'];
    final double? noteParse = valeurNote is num
        ? valeurNote.toDouble()
        : double.tryParse(valeurNote?.toString().replaceAll(',', '.') ?? '');

    final String statutApi = (donnees['statut'] ?? '').toString().trim();

    return Etudiant(
      identifiant: idParse,
      prenom: (donnees['firstNameStudent'] ?? '').toString(),
      nom: (donnees['lastNameStudent'] ?? '').toString(),
      dateNaissance: _normaliserDate((donnees['dateBirthStudent'] ?? '').toString()),
      enseignant: (donnees['enseignant'] ?? '').toString(),
      matiere: (donnees['matiere'] ?? '').toString(),
      note: noteParse,
      statut: statutApi.isNotEmpty ? statutApi : calculerStatut(noteParse),
    );
  }

  // Conversion en JSON conforme au POJO Java dao.Student (REST_SDDI4)
  Map<String, dynamic> versJson({bool inclureIdentifiant = false}) {
    final String statutFinal = statut.trim().isNotEmpty
        ? statut.trim()
        : calculerStatut(note);

    final Map<String, dynamic> carte = {
      'firstNameStudent': prenom.trim(),
      'lastNameStudent': nom.trim(),
      'dateBirthStudent': dateNaissance.trim(),
      'enseignant': enseignant.trim(),
      'matiere': matiere.trim(),
      'note': note,
      'statut': statutFinal.isEmpty ? null : statutFinal,
    };
    if (inclureIdentifiant && identifiant != null) {
      carte['idStudent'] = identifiant;
    }
    return carte;
  }

  // Certaines versions de Jackson/RESTEasy renvoient une date ISO avec heure
  static String _normaliserDate(String valeurBrute) {
    final String propre = valeurBrute.trim();
    if (propre.length >= 10 && RegExp(r'^\d{4}-\d{2}-\d{2}').hasMatch(propre)) {
      return propre.substring(0, 10);
    }
    return propre;
  }

  // Indique si l'étudiant possède un identifiant valide en base
  bool get possedeIdentifiantValide => identifiant != null && identifiant! > 0;

  // Indique si la matière est validée
  bool get estValidee => statut.toLowerCase().contains('valid');
}
