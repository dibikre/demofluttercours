import 'package:flutter/material.dart';

import '../composants/entete_soleil.dart';
import '../composants/ui_soleil_foret.dart';
import '../theme/soleil_foret_theme.dart';
import 'TPs/les_tps.page.dart';
import 'bottom/liste.chapitre.dart';
import 'calculs.page.dart';
import 'gestion_ecole/vues/menu_gestion_ecole.page.dart';
import 'menu.bottom.dart';
import 'menu.page.dart';
import 'meteo/meteo.page.dart';
import 'widgets/leswidgets.dart';

/// Page d'accueil : message de bienvenue puis tuiles sur 2, 3 ou 4 colonnes.
class Accueil extends StatelessWidget {
  const Accueil({super.key});

  @override
  Widget build(BuildContext context) {
    final double largeur = MediaQuery.sizeOf(context).width;
    final int colonnes = AppBreakpoints.colonnesTuiles(largeur);

    final List<_ModuleAccueil> modules = [
      const _ModuleAccueil(
        icone: Icons.calculate_rounded,
        titre: 'Calculatrice',
        sousTitre: 'Addition, division et produit',
        destination: Calculs(),
      ),
      const _ModuleAccueil(
        icone: Icons.widgets_rounded,
        titre: 'Les Widgets',
        sousTitre: '24 exemples Material et layouts',
        destination: LesWidgets(),
      ),
      const _ModuleAccueil(
        icone: Icons.science_rounded,
        titre: 'Les TPs',
        sousTitre: 'TP 1 à TP 4 du cours',
        destination: LesTPs(),
      ),
      const _ModuleAccueil(
        icone: Icons.people_rounded,
        titre: 'Gestion étudiant',
        sousTitre: 'Administration, Enseignant et Étudiant',
        destination: MenuGestionEcolePage(),
      ),
      const _ModuleAccueil(
        icone: Icons.cloud_rounded,
        titre: 'Météo',
        sousTitre: 'Conditions actuelles par ville',
        destination: MeteoPage(),
      ),
      const _ModuleAccueil(
        icone: Icons.menu_book_rounded,
        titre: 'Liste des cours',
        sousTitre: '10 chapitres à suivre',
        destination: ListeChapitre(),
      ),
    ];

    return PageSoleilForet(
      titre: 'Accueil',
      drawer: const MenuPage(surAccueil: true, routeActive: 'accueil'),
      bottomNavigationBar: const MenuBottom(currentIndex: 0),
      navigationLaterale:
          const BarreNavigationLaterale(routeActive: 'accueil'),
      enfants: [
        Text(
          'Bienvenue',
          style: AppTypography.affichage.copyWith(color: AppColors.foret),
        ),
        const SizedBox(height: 8),
        Text(
          'Utilisez le menu latéral gauche ou naviguez en bas pour accéder aux modules du cours.',
          style: AppTypography.corps.copyWith(color: AppColors.texteDoux),
        ),
        const SizedBox(height: AppSpacing.entreSections),
        const Text('Modules', style: AppTypography.titreSection),
        const SizedBox(height: AppSpacing.sousTitreSection),
        LayoutBuilder(
          builder: (context, constraints) {
            const double espace = AppSpacing.entreCartes;
            final double largeurTuile =
                (constraints.maxWidth - espace * (colonnes - 1)) / colonnes;
            return Wrap(
              spacing: espace,
              runSpacing: espace,
              children: [
                for (int i = 0; i < modules.length; i++)
                  SizedBox(
                    width: largeurTuile,
                    child: ApparitionDecalee(
                      index: i,
                      child: TuileModule(
                        icone: modules[i].icone,
                        titre: modules[i].titre,
                        sousTitre: modules[i].sousTitre,
                        onTap: () => Navigator.push(
                          context,
                          routeSoleilForet(modules[i].destination),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _ModuleAccueil {
  final IconData icone;
  final String titre;
  final String sousTitre;
  final Widget destination;

  const _ModuleAccueil({
    required this.icone,
    required this.titre,
    required this.sousTitre,
    required this.destination,
  });
}
