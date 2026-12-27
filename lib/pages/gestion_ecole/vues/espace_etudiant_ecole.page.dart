import 'package:flutter/material.dart';

import '../composants/composants_ecole.dart';
import '../modeles/modeles_ecole.dart';

/// Espace Étudiant (Étape 1 : écran vide avec déconnexion).
class EspaceEtudiantEcolePage extends StatelessWidget {
  final SessionEcole session;

  const EspaceEtudiantEcolePage({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    return EspaceVideEcole(
      session: session,
      titrePage: 'Espace étudiant',
      icone: Icons.school_rounded,
      messageEtape:
          'Votre session étudiant est active. La consultation des notes, moyennes, mentions, classements et graphiques sera ajoutée à l’étape 4.',
    );
  }
}
