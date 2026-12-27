import 'package:flutter/material.dart';

import '../composants/composants_ecole.dart';
import '../modeles/modeles_ecole.dart';

/// Espace Enseignant (Étape 1 : écran vide avec déconnexion).
class EspaceEnseignantEcolePage extends StatelessWidget {
  final SessionEcole session;

  const EspaceEnseignantEcolePage({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    return EspaceVideEcole(
      session: session,
      titrePage: 'Espace enseignant',
      icone: Icons.co_present_rounded,
      messageEtape:
          'Votre session enseignant est active. Vos classes, la saisie des notes et le suivi des absences seront ajoutés à l’étape 3.',
    );
  }
}
