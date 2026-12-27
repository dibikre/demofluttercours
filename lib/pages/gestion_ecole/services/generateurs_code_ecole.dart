import 'dart:math';

/// Préfixe fixe obligatoire de tous les codes d'accès ESTEM.
const String prefixeCodeEcole = 'ESTEM-';

/// Expression régulière officielle : `ESTEM-` suivi de 4 ou 5 chiffres.
final RegExp regexCodeEcole = RegExp(r'^ESTEM-\d{4,5}$');

/// Expression régulière pour la partie numérique seule (4 ou 5 chiffres).
final RegExp regexChiffresCodeEcole = RegExp(r'^\d{4,5}$');

/// Construit un code complet à partir de la partie numérique saisie.
String construireCodeEcole(String chiffres) =>
    '$prefixeCodeEcole${chiffres.trim()}';

/// Vérifie que la partie numérique comporte exactement 4 ou 5 chiffres.
bool sontChiffresCodeValides(String chiffres) =>
    regexChiffresCodeEcole.hasMatch(chiffres.trim());

/// Vérifie qu'un code complet respecte `ESTEM-` + 4 ou 5 chiffres.
bool estCodeEcoleValide(String code) =>
    regexCodeEcole.hasMatch(code.trim().toUpperCase());

/// Génère un code unique, aléatoire et non séquentiel (`ESTEM-XXXX` ou
/// `ESTEM-XXXXX`) en utilisant `Random.secure()`.
String genererCodeEcoleUnique(Set<String> codesExistants, {Random? random}) {
  final Random rng = random ?? Random.secure();
  for (int essai = 0; essai < 500; essai++) {
    // Alternance aléatoire entre 5 chiffres (majoritaire) et 4 chiffres
    final bool cinqChiffres = rng.nextInt(10) >= 2;
    final int numero = cinqChiffres
        ? 10000 + rng.nextInt(90000)
        : 1000 + rng.nextInt(9000);
    final String candidat = '$prefixeCodeEcole$numero';
    if (!codesExistants.contains(candidat)) {
      return candidat;
    }
  }
  // Filet de sécurité garanti unique dans l'espace 10000..99999
  for (int n = 10000; n <= 99999; n++) {
    final String candidat = '$prefixeCodeEcole$n';
    if (!codesExistants.contains(candidat)) {
      return candidat;
    }
  }
  throw StateError('Aucun code d’accès disponible.');
}

/// Génère un identifiant unique horodaté non prédictible pour les entités.
String genererIdEntite(String prefixe, {Random? random}) {
  final Random rng = random ?? Random.secure();
  final int ts = DateTime.now().microsecondsSinceEpoch;
  final int sel = rng.nextInt(0xFFFFFF);
  return '${prefixe}_${ts.toRadixString(36)}_${sel.toRadixString(36)}';
}
