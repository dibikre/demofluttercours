import 'package:flutter/material.dart';

import '../services/service_etudiant_soap.dart';
import 'page_crud_etudiant.dart';

// Page dédiée à la gestion des étudiants via le service SOAP (SOAP_COURS)
class PageEtudiantSoap extends StatelessWidget {
  const PageEtudiantSoap({super.key});

  @override
  Widget build(BuildContext context) {
    return PageCrudEtudiant(
      titrePage: 'Gestion étudiant (SOAP)',
      service: ServiceEtudiantSoap(),
    );
  }
}
