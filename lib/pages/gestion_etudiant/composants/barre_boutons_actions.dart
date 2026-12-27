import 'package:flutter/material.dart';

import '../../../theme/soleil_foret_theme.dart';

/// Barre réutilisable regroupant les 5 boutons CRUD alignés sur DESIGN.md §7.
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

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        ElevatedButton.icon(
          onPressed: desactive ? null : surAjouter,
          icon: const Icon(Icons.person_add_rounded, size: 20),
          label: const Text('Ajouter'),
        ),
        OutlinedButton.icon(
          onPressed: desactive ? null : surAfficher,
          icon: const Icon(Icons.list_alt_rounded, size: 20),
          label: const Text('Afficher'),
        ),
        OutlinedButton.icon(
          onPressed: desactive ? null : surModifier,
          icon: const Icon(Icons.edit_rounded, size: 20),
          label: const Text('Modifier'),
        ),
        ElevatedButton.icon(
          onPressed: desactive ? null : surSupprimer,
          icon: const Icon(Icons.delete_rounded, size: 20),
          label: const Text('Supprimer'),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.erreur,
            foregroundColor: AppColors.surface,
          ),
        ),
        TextButton.icon(
          onPressed: desactive ? null : surEffacer,
          icon: const Icon(Icons.clear_all_rounded, size: 20),
          label: const Text('Effacer'),
        ),
      ],
    );
  }
}
