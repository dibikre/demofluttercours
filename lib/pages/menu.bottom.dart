import 'package:flutter/material.dart';

import '../composants/ui_soleil_foret.dart';
import '../theme/soleil_foret_theme.dart';
import 'TPs/les_tps.page.dart';
import 'bottom/liste.chapitre.dart';
import 'bottom/monprofil.dart';
import 'calculs.page.dart';
import 'gestion_ecole/vues/menu_gestion_ecole.page.dart';
import 'gestion_etudiant/gestion_etudiant.page.dart';
import 'meteo/meteo.page.dart';
import 'widgets/leswidgets.dart';

/// Barre de navigation flottante en bas (DESIGN.md §6) :
/// 0 = Accueil, 1 = Cours, 2 = Profil.
class MenuBottom extends StatelessWidget {
  final int currentIndex;

  const MenuBottom({super.key, required this.currentIndex});

  void _onTap(BuildContext context, int index) {
    if (index == currentIndex) return;

    if (index == 0) {
      Navigator.popUntil(context, (route) => route.isFirst);
      return;
    }

    final Widget page = index == 1 ? const ListeChapitre() : const MonProfil();
    Navigator.pushAndRemoveUntil(
      context,
      routeSoleilForet(page),
      (route) => route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: Container(
          height: 72,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadii.menu),
            boxShadow: AppColors.ombreDouce,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _DestinationBas(
                libelle: 'Accueil',
                icone: Icons.home_rounded,
                actif: currentIndex == 0,
                onTap: () => _onTap(context, 0),
              ),
              _DestinationBas(
                libelle: 'Cours',
                icone: Icons.menu_book_rounded,
                actif: currentIndex == 1,
                onTap: () => _onTap(context, 1),
              ),
              _DestinationProfilBas(
                actif: currentIndex == 2,
                onTap: () => _onTap(context, 2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DestinationBas extends StatelessWidget {
  final String libelle;
  final IconData icone;
  final bool actif;
  final VoidCallback onTap;

  const _DestinationBas({
    required this.libelle,
    required this.icone,
    required this.actif,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color couleur = actif ? AppColors.foret : AppColors.texteDoux;
    return Semantics(
      button: true,
      selected: actif,
      label: libelle,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.champ),
        child: SizedBox(
          width: 84,
          height: 72,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icone, size: 24, color: couleur),
              const SizedBox(height: 4),
              Text(
                libelle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.legende.copyWith(
                  color: couleur,
                  fontWeight: actif ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                width: actif ? 20 : 0,
                height: 3,
                decoration: BoxDecoration(
                  color: actif ? AppColors.soleil : Colors.transparent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DestinationProfilBas extends StatelessWidget {
  final bool actif;
  final VoidCallback onTap;

  const _DestinationProfilBas({
    required this.actif,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color couleur = actif ? AppColors.foret : AppColors.texteDoux;
    return Semantics(
      button: true,
      selected: actif,
      label: 'Profil',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.champ),
        child: SizedBox(
          width: 84,
          height: 72,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: actif ? AppColors.vert : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/photo.jpg',
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => const ColoredBox(
                      color: AppColors.vertClair,
                      child: Icon(
                        Icons.person_rounded,
                        size: 16,
                        color: AppColors.vert,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Profil',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTypography.legende.copyWith(
                  color: couleur,
                  fontWeight: actif ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                width: actif ? 20 : 0,
                height: 3,
                decoration: BoxDecoration(
                  color: actif ? AppColors.soleil : Colors.transparent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Barre de navigation verticale à gauche pour tablette large et web (>= 840 dp).
class BarreNavigationLaterale extends StatelessWidget {
  final String routeActive;

  const BarreNavigationLaterale({
    super.key,
    required this.routeActive,
  });

  void _allerVers(BuildContext context, String id, Widget? page) {
    if (routeActive == id) return;
    if (id == 'accueil') {
      Navigator.popUntil(context, (route) => route.isFirst);
      return;
    }
    if (page == null) return;
    Navigator.push(context, routeSoleilForet(page));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 264,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(right: BorderSide(color: AppColors.contour, width: 1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 168,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(gradient: AppColors.degradeForet),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  children: [
                    ClipOval(
                      child: Image.asset(
                        'assets/images/photo.jpg',
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          width: 56,
                          height: 56,
                          color: AppColors.vertClair,
                          child: const Icon(
                            Icons.person_rounded,
                            color: AppColors.vert,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'DIBI Kre Michael',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.titreCarte.copyWith(
                              color: AppColors.surface,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'SDDI4 · SDDI4 G2',
                            style: AppTypography.legende.copyWith(
                              color: AppColors.surface.withAlpha(215),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 12),
              children: [
                _EntreeRail(
                  icone: Icons.home_rounded,
                  libelle: 'Accueil',
                  actif: routeActive == 'accueil',
                  onTap: () => _allerVers(context, 'accueil', null),
                ),
                _EntreeRail(
                  icone: Icons.menu_book_rounded,
                  libelle: 'Cours',
                  actif: routeActive == 'cours',
                  onTap: () => _allerVers(
                    context,
                    'cours',
                    const ListeChapitre(),
                  ),
                ),
                _EntreeRail(
                  icone: Icons.person_rounded,
                  libelle: 'Profil',
                  actif: routeActive == 'profil',
                  onTap: () => _allerVers(
                    context,
                    'profil',
                    const MonProfil(),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Divider(),
                ),
                _EntreeRail(
                  icone: Icons.calculate_rounded,
                  libelle: 'Calculatrice',
                  actif: routeActive == 'calculs',
                  onTap: () => _allerVers(
                    context,
                    'calculs',
                    const Calculs(),
                  ),
                ),
                _EntreeRail(
                  icone: Icons.widgets_rounded,
                  libelle: 'Les Widgets',
                  actif: routeActive == 'widgets',
                  onTap: () => _allerVers(
                    context,
                    'widgets',
                    const LesWidgets(),
                  ),
                ),
                _EntreeRail(
                  icone: Icons.science_rounded,
                  libelle: 'Les TPs',
                  actif: routeActive == 'tps',
                  onTap: () => _allerVers(
                    context,
                    'tps',
                    const LesTPs(),
                  ),
                ),
                _EntreeRail(
                  icone: Icons.people_rounded,
                  libelle: 'Gestion étudiant',
                  actif: routeActive == 'etudiants',
                  onTap: () => _allerVers(
                    context,
                    'etudiants',
                    const MenuGestionEcolePage(),
                  ),
                ),
                _EntreeRail(
                  icone: Icons.http_rounded,
                  libelle: 'Tests REST et SOAP',
                  actif: routeActive == 'tests_crud',
                  onTap: () => _allerVers(
                    context,
                    'tests_crud',
                    const GestionEtudiantPage(),
                  ),
                ),
                _EntreeRail(
                  icone: Icons.cloud_rounded,
                  libelle: 'Météo',
                  actif: routeActive == 'meteo',
                  onTap: () => _allerVers(
                    context,
                    'meteo',
                    const MeteoPage(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EntreeRail extends StatelessWidget {
  final IconData icone;
  final String libelle;
  final bool actif;
  final VoidCallback onTap;

  const _EntreeRail({
    required this.icone,
    required this.libelle,
    required this.actif,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: Material(
        color: actif ? AppColors.vertClair : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadii.champ),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadii.champ),
          onTap: onTap,
          child: SizedBox(
            height: 52,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                children: [
                  Icon(
                    icone,
                    size: 24,
                    color: actif ? AppColors.foret : AppColors.vert,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      libelle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.corps.copyWith(
                        fontSize: 15,
                        color: actif ? AppColors.foret : AppColors.texte,
                        fontWeight: actif ? FontWeight.w600 : FontWeight.w500,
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
}