import 'package:flutter/material.dart';

import '../services/service_etudiant_rest.dart';
import 'page_crud_etudiant.dart';

// Page dédiée à la gestion des étudiants via l'API REST (REST_SDDI4)
class PageEtudiantRest extends StatelessWidget {
  const PageEtudiantRest({super.key});

  @override
  Widget build(BuildContext context) {
    return PageCrudEtudiant(
      titrePage: 'Gestion étudiant (REST)',
      service: ServiceEtudiantRest(),
    );
  }
}
