import 'package:flutter/material.dart';

import '../../composants/entete_soleil.dart';
import '../../composants/ui_soleil_foret.dart';
import '../../theme/soleil_foret_theme.dart';
import '../menu.bottom.dart';
import '../menu.page.dart';
import 'liste.widgets.dart';

/// Page d'entrée de la section « Les Widgets » : catalogue des 24 exemples.
class LesWidgets extends StatelessWidget {
  const LesWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return PageSoleilForet(
      titre: 'Les Widgets',
      drawer: const MenuPage(routeActive: 'widgets'),
      navigationLaterale:
          const BarreNavigationLaterale(routeActive: 'widgets'),
      enfants: [
        for (int i = 0; i < listeWidgets.length; i++) ...[
          ApparitionDecalee(
            index: i,
            child: LigneListe(
              icone: listeWidgets[i].icone,
              titre: listeWidgets[i].titre,
              legende: listeWidgets[i].description,
              onTap: () => Navigator.push(
                context,
                routeSoleilForet(listeWidgets[i].page),
              ),
            ),
          ),
          if (i < listeWidgets.length - 1)
            const SizedBox(height: AppSpacing.entreCartes),
        ],
      ],
    );
  }
}