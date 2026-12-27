import 'package:flutter/material.dart';

import '../../composants/entete_soleil.dart';
import '../../composants/ui_soleil_foret.dart';
import '../../theme/soleil_foret_theme.dart';
import '../menu.bottom.dart';

/// Liste des chapitres avec carte de progression et cases à cocher stylisées.
class ListeChapitre extends StatefulWidget {
  const ListeChapitre({super.key});

  @override
  State<ListeChapitre> createState() => _ListeChapitreState();
}

class _ListeChapitreState extends State<ListeChapitre> {
  final List<String> _chapitres = const [
    'Chapitre 1: Introduction',
    'Chapitre 2: Installation, création de la première application sous Android',
    'Chapitre 3: Architecture du Framework Flutter',
    'Chapitre 4: Langage de programmation Dart',
    'Chapitre 5: Widgets et Layouts en Flutter',
    'Chapitre 6: Gestion des évènements, de navigation et de routage en Flutter',
    'Chapitre 7: Animation en Flutter',
    'Chapitre 8: Accès à REST API',
    'Chapitre 9: Concepts des Bases de données',
    'Chapitre 10: Tests et déploiement',
  ];

  // Les chapitres 1 à 8 sont cochés par défaut (comportement conservé)
  late final List<bool> _coches = List.generate(
    _chapitres.length,
    (index) => index < 8,
  );

  void _basculer(int index) {
    setState(() {
      _coches[index] = !_coches[index];
    });
  }

  @override
  Widget build(BuildContext context) {
    final int completes = _coches.where((e) => e).length;
    final double ratio = completes / _chapitres.length;
    final int pourcentage = (ratio * 100).round();

    return PageSoleilForet(
      titre: 'Liste des cours',
      bottomNavigationBar: const MenuBottom(currentIndex: 1),
      navigationLaterale: const BarreNavigationLaterale(routeActive: 'cours'),
      enfants: [
        CarteStatique(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '$completes sur ${_chapitres.length} chapitres',
                    style: AppTypography.titreCarte,
                  ),
                  Text(
                    '$pourcentage %',
                    style: AppTypography.titreSection.copyWith(
                      color: AppColors.vert,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: ratio),
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOutCubic,
                  builder: (context, valeur, _) => LinearProgressIndicator(
                    value: valeur,
                    minHeight: 8,
                    backgroundColor: AppColors.vertClair,
                    color: AppColors.vert,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.entreSections),
        for (int i = 0; i < _chapitres.length; i++) ...[
          ApparitionDecalee(
            index: i,
            child: CarteInteractive(
              onTap: () => _basculer(i),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 44),
                child: Row(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: _coches[i]
                            ? AppColors.vert
                            : AppColors.surface,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: _coches[i]
                              ? AppColors.vert
                              : AppColors.contour,
                          width: 2,
                        ),
                      ),
                      child: _coches[i]
                          ? const Icon(
                              Icons.check_rounded,
                              size: 16,
                              color: AppColors.surface,
                            )
                          : null,
                    ),
                    const SizedBox(width: AppSpacing.entreIconeEtTexte),
                    Expanded(
                      child: Text(
                        _chapitres[i],
                        style: AppTypography.corps.copyWith(
                          color: _coches[i]
                              ? AppColors.foret
                              : AppColors.texte,
                          fontWeight: _coches[i]
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _coches[i] ? 'Vu' : 'À voir',
                      style: AppTypography.legende,
                    ),
                  ],
                ),
              ),
            ),
          ),
          if (i < _chapitres.length - 1)
            const SizedBox(height: AppSpacing.entreCartes),
        ],
      ],
    );
  }
}