import 'package:flutter/material.dart';

import '../../theme/soleil_foret_theme.dart';

/// Titre regroupant des exemples d'un widget, harmonisé avec « Soleil et forêt ».
class SectionCard extends StatelessWidget {
  final String titre;
  final Widget child;

  const SectionCard({
    super.key,
    required this.titre,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titre,
          style: AppTypography.titreSection.copyWith(color: AppColors.foret),
        ),
        const SizedBox(height: AppSpacing.sousTitreSection),
        child,
        const SizedBox(height: AppSpacing.entreSections),
      ],
    );
  }
}

/// Un exemple : le widget avec sa légende en dessous.
class ExempleLegende extends StatelessWidget {
  final String legende;
  final Widget child;

  const ExempleLegende({
    super.key,
    required this.legende,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        child,
        const SizedBox(height: 8),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 130),
          child: Text(
            legende,
            textAlign: TextAlign.center,
            style: AppTypography.legende,
          ),
        ),
      ],
    );
  }
}

/// Cellule d'une grille : zone de hauteur fixe pour le widget (centré), puis le titre.
class CelluleGrille extends StatelessWidget {
  final String titre;
  final String? sousTitre;
  final Widget child;
  final double largeur;
  final double hauteur;

  const CelluleGrille({
    super.key,
    required this.titre,
    this.sousTitre,
    required this.child,
    this.largeur = 92,
    this.hauteur = 80,
  });

  @override
  Widget build(BuildContext context) {
    final String? sous = sousTitre;
    return SizedBox(
      width: largeur,
      child: Column(
        children: [
          SizedBox(height: hauteur, child: Center(child: child)),
          const SizedBox(height: 4),
          Text(
            titre,
            textAlign: TextAlign.center,
            style: AppTypography.legende.copyWith(
              color: AppColors.vert,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (sous != null)
            Text(
              sous,
              textAlign: TextAlign.center,
              style: AppTypography.legende.copyWith(fontSize: 11),
            ),
        ],
      ),
    );
  }
}