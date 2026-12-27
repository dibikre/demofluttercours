import 'package:flutter/material.dart';

import 'vues/page_etudiant_rest.dart';

// Page d'entrée du module "Gestion étudiant" (API REST uniquement)
class GestionEtudiantPage extends StatelessWidget {
  const GestionEtudiantPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const PageEtudiantRest();
  }
}
