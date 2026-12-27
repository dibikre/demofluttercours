import 'package:flutter/material.dart';

import '../../composants/entete_soleil.dart';
import '../../composants/ui_soleil_foret.dart';
import '../../theme/soleil_foret_theme.dart';
import '../menu.bottom.dart';
import '../menu.page.dart';
import 'liste_tps/boucles/boucles.dart';
import 'liste_tps/compteur.dart';
import 'liste_tps/test_bonjour.dart';
import 'liste_tps/variables_chaines/variables_chaines.dart';

/// Page « Les TPs » : liste des travaux pratiques du cours.
class LesTPs extends StatelessWidget {
  const LesTPs({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_EntreeTp> tps = const [
      _EntreeTp(
        titre: 'TP 1 : Test Bonjour',
        legende: 'Premier écran statique (StatelessWidget)',
        page: TestBonjour(),
      ),
      _EntreeTp(
        titre: 'TP 2 : Compteur',
        legende: 'Gestion d’état interactif (StatefulWidget)',
        page: Compteur(),
      ),
      _EntreeTp(
        titre: 'TP 3 : Variables et chaînes',
        legende: 'Chaînes, nombres, booléens, listes et maps',
        page: VariablesChaines(),
      ),
      _EntreeTp(
        titre: 'TP 4 : Boucles et conditions',
        legende: 'for, for in, forEach, do-while, if/else, switch',
        page: Boucles(),
      ),
    ];

    return PageSoleilForet(
      titre: 'Les TPs',
      drawer: const MenuPage(routeActive: 'tps'),
      navigationLaterale: const BarreNavigationLaterale(routeActive: 'tps'),
      enfants: [
        for (int i = 0; i < tps.length; i++) ...[
          ApparitionDecalee(
            index: i,
            child: LigneListe(
              icone: Icons.science_rounded,
              titre: tps[i].titre,
              legende: tps[i].legende,
              onTap: () => Navigator.push(
                context,
                routeSoleilForet(tps[i].page),
              ),
            ),
          ),
          if (i < tps.length - 1)
            const SizedBox(height: AppSpacing.entreCartes),
        ],
      ],
    );
  }
}

class _EntreeTp {
  final String titre;
  final String legende;
  final Widget page;

  const _EntreeTp({
    required this.titre,
    required this.legende,
    required this.page,
  });
}