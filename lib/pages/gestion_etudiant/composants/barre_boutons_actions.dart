import 'package:flutter/material.dart';

// Barre réutilisable regroupant les 5 boutons d'action demandés
class BarreBoutonsActions extends StatelessWidget {
  final bool desactive;
  final VoidCallback surAjouter;
  final VoidCallback surAfficher;
  final VoidCallback surModifier;
  final VoidCallback surSupprimer;
  final VoidCallback surEffacer;

  const BarreBoutonsActions({
    super.key,
    required this.desactive,
    required this.surAjouter,
    required this.surAfficher,
    required this.surModifier,
    required this.surSupprimer,
    required this.surEffacer,
  });

  Widget _construireBouton({
    required IconData icone,
    required String libelle,
    required Color couleurFond,
    required VoidCallback action,
  }) {
    return ElevatedButton.icon(
      onPressed: desactive ? null : action,
      icon: Icon(icone, size: 18),
      label: Text(libelle),
      style: ElevatedButton.styleFrom(
        backgroundColor: couleurFond,
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        _construireBouton(
          icone: Icons.person_add,
          libelle: 'Ajouter',
          couleurFond: Colors.green,
          action: surAjouter,
        ),
        _construireBouton(
          icone: Icons.list_alt,
          libelle: 'Afficher',
          couleurFond: Colors.blue,
          action: surAfficher,
        ),
        _construireBouton(
          icone: Icons.edit,
          libelle: 'Modifier',
          couleurFond: Colors.orange,
          action: surModifier,
        ),
        _construireBouton(
          icone: Icons.delete,
          libelle: 'Supprimer',
          couleurFond: Colors.red,
          action: surSupprimer,
        ),
        _construireBouton(
          icone: Icons.clear_all,
          libelle: 'Effacer',
          couleurFond: Colors.blueGrey,
          action: surEffacer,
        ),
      ],
    );
  }
}
