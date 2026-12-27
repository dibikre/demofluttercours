import 'package:flutter/material.dart';

import '../../../composants/ui_soleil_foret.dart';
import '../../../theme/soleil_foret_theme.dart';
import '../modeles/etudiant.modele.dart';

/// Composant dédié à l'affichage des étudiants renvoyés par le service.
class ListeEtudiantsVue extends StatelessWidget {
  final List<Etudiant> etudiants;
  final ValueChanged<Etudiant> surSelectionEtudiant;

  const ListeEtudiantsVue({
    super.key,
    required this.etudiants,
    required this.surSelectionEtudiant,
  });

  @override
  Widget build(BuildContext context) {
    if (etudiants.isEmpty) {
      return const EtatVide(
        icone: Icons.people_outline_rounded,
        message: 'Aucun étudiant affiché pour le moment.',
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Étudiants (${etudiants.length})',
              style: AppTypography.titreSection,
            ),
            const Text(
              'Touchez une ligne pour éditer',
              style: AppTypography.legende,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sousTitreSection),
        for (int i = 0; i < etudiants.length; i++) ...[
          ApparitionDecalee(
            index: i,
            child: _carteEtudiant(etudiants[i]),
          ),
          if (i < etudiants.length - 1)
            const SizedBox(height: AppSpacing.entreCartes),
        ],
      ],
    );
  }

  Widget _carteEtudiant(Etudiant etudiant) {
    final bool validee = etudiant.estValidee;
    final bool aNoteOuStatut =
        etudiant.note != null || etudiant.statut.isNotEmpty;

    return CarteInteractive(
      onTap: () => surSelectionEtudiant(etudiant),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.vertClair,
              borderRadius: BorderRadius.circular(AppRadii.pastille),
            ),
            child: Text(
              etudiant.identifiant?.toString() ?? '-',
              style: AppTypography.titreCarte.copyWith(color: AppColors.foret),
            ),
          ),
          const SizedBox(width: AppSpacing.entreIconeEtTexte),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${etudiant.prenom} ${etudiant.nom}',
                  style: AppTypography.titreCarte,
                ),
                const SizedBox(height: 2),
                Text(
                  [
                    etudiant.dateNaissance,
                    if (etudiant.matiere.isNotEmpty) etudiant.matiere,
                    if (etudiant.enseignant.isNotEmpty) etudiant.enseignant,
                  ].join(' · '),
                  style: AppTypography.legende,
                ),
                if (aNoteOuStatut) ...[
                  const SizedBox(height: 4),
                  Text(
                    [
                      if (etudiant.note != null)
                        '${etudiant.note!.toStringAsFixed(2)}/20',
                      if (etudiant.statut.isNotEmpty) etudiant.statut,
                    ].join(' · '),
                    style: AppTypography.legende.copyWith(
                      fontWeight: FontWeight.w700,
                      color: validee ? AppColors.vert : AppColors.erreur,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.texteDoux,
            size: 24,
          ),
        ],
      ),
    );
  }
}
