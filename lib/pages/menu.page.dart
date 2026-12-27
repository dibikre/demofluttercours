import 'package:flutter/material.dart';

import '../composants/ui_soleil_foret.dart';
import '../theme/soleil_foret_theme.dart';
import 'TPs/les_tps.page.dart';
import 'calculs.page.dart';
import 'gestion_ecole/vues/menu_gestion_ecole.page.dart';
import 'gestion_etudiant/gestion_etudiant.page.dart';
import 'meteo/meteo.page.dart';
import 'widgets/leswidgets.dart';

/// Menu latéral gauche (Drawer) selon DESIGN.md §6.
class MenuPage extends StatelessWidget {
  final bool surAccueil;
  final String routeActive;

  const MenuPage({
    super.key,
    this.surAccueil = false,
    this.routeActive = '',
  });

  @override
  Widget build(BuildContext context) {
    final double largeur = (MediaQuery.sizeOf(context).width * 0.8)
        .clamp(240.0, 304.0);

    return Drawer(
      width: largeur,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(
          right: Radius.circular(AppRadii.menu),
        ),
      ),
      child: Column(
        children: [
          Container(
            height: 180,
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.paddingOf(context).top + 16,
              20,
              20,
            ),
            decoration: const BoxDecoration(gradient: AppColors.degradeForet),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.surface, width: 2),
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/photo.jpg',
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const ColoredBox(
                        color: AppColors.vertClair,
                        child: Icon(
                          Icons.person_rounded,
                          color: AppColors.vert,
                          size: 32,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'DIBI Kre Michael',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.titreSection.copyWith(
                    color: AppColors.surface,
                  ),
                ),
                Text(
                  'SDDI4 · SDDI4 G2',
                  style: AppTypography.legende.copyWith(
                    color: AppColors.surface.withAlpha(220),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 12),
              children: [
                _entree(
                  context,
                  id: 'calculs',
                  icone: Icons.calculate_rounded,
                  titre: 'Calculatrice',
                  page: const Calculs(),
                ),
                _entree(
                  context,
                  id: 'widgets',
                  icone: Icons.widgets_rounded,
                  titre: 'Les Widgets',
                  page: const LesWidgets(),
                ),
                _entree(
                  context,
                  id: 'tps',
                  icone: Icons.science_rounded,
                  titre: 'Les TPs',
                  page: const LesTPs(),
                ),
                _entree(
                  context,
                  id: 'etudiants',
                  icone: Icons.people_rounded,
                  titre: 'Gestion étudiant',
                  page: const MenuGestionEcolePage(),
                ),
                _entree(
                  context,
                  id: 'tests_crud',
                  icone: Icons.http_rounded,
                  titre: 'Tests REST et SOAP',
                  page: const GestionEtudiantPage(),
                ),
                _entree(
                  context,
                  id: 'meteo',
                  icone: Icons.cloud_rounded,
                  titre: 'Météo',
                  page: const MeteoPage(),
                ),
                if (!surAccueil) ...[
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                    child: Divider(),
                  ),
                  _entreeAccueil(context),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _entree(
    BuildContext context, {
    required String id,
    required IconData icone,
    required String titre,
    required Widget page,
  }) {
    final bool actif = routeActive == id;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: Material(
        color: actif ? AppColors.vertClair : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadii.champ),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadii.champ),
          onTap: () {
            Navigator.pop(context);
            if (!actif) {
              Navigator.push(context, routeSoleilForet(page));
            }
          },
          child: SizedBox(
            height: 56,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Icon(
                    icone,
                    size: 24,
                    color: actif ? AppColors.foret : AppColors.vert,
                  ),
                  const SizedBox(width: AppSpacing.entreIconeEtTexte),
                  Expanded(
                    child: Text(
                      titre,
                      style: AppTypography.corps.copyWith(
                        color: actif ? AppColors.foret : AppColors.texte,
                        fontWeight: actif ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _entreeAccueil(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadii.champ),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadii.champ),
          onTap: () {
            Navigator.pop(context);
            Navigator.popUntil(context, (route) => route.isFirst);
          },
          child: const SizedBox(
            height: 56,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Icon(Icons.home_rounded, size: 24, color: AppColors.vert),
                  SizedBox(width: AppSpacing.entreIconeEtTexte),
                  Expanded(
                    child: Text('Accueil', style: AppTypography.corps),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
