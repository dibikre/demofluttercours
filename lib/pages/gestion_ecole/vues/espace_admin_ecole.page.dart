import 'package:flutter/material.dart';

import '../composants/composants_ecole.dart';
import '../modeles/modeles_ecole.dart';

/// Espace Administrateur (Étape 1 : écran vide avec déconnexion).
class EspaceAdminEcolePage extends StatelessWidget {
  final SessionEcole session;

  const EspaceAdminEcolePage({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    return EspaceVideEcole(
      session: session,
      titrePage: 'Administration',
      icone: Icons.admin_panel_settings_rounded,
      messageEtape:
          'Votre session administrateur est active. Les outils de gestion (années scolaires, classes, matières, comptes, affectations, notes et publication) seront ajoutés à l’étape 2.',
    );
  }
}
