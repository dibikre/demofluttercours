/// Exception métier de base du module « Gestion d'école ».
class ExceptionEcole implements Exception {
  final String message;

  const ExceptionEcole(this.message);

  @override
  String toString() => message;
}

/// Erreur de validation des données saisies.
class ErreurValidationEcole extends ExceptionEcole {
  const ErreurValidationEcole(super.message);
}

/// Erreur liée aux droits d'accès (vérifiée dans les services).
class ErreurDroitsEcole extends ExceptionEcole {
  const ErreurDroitsEcole(super.message);
}

/// Erreur de connexion ou blocage temporaire après 5 échecs.
class ErreurAccesEcole extends ExceptionEcole {
  final int? secondesBlocage;

  const ErreurAccesEcole(super.message, {this.secondesBlocage});
}
