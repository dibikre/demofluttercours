import 'package:flutter/material.dart';

import '../../../composants/entete_soleil.dart';
import '../../../composants/ui_soleil_foret.dart';
import '../../../theme/soleil_foret_theme.dart';

/// TP 1 : Test Bonjour (exemple 1 du cours).
class TestBonjour extends StatelessWidget {
  const TestBonjour({super.key});

  @override
  Widget build(BuildContext context) {
    return PageSoleilForet(
      titre: 'TP 1 : Test Bonjour',
      afficherRetour: true,
      largeurMaxContenu: 560,
      enfants: [
        CarteStatique(
          padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
          child: Center(
            child: Text(
              'Bonjour mes étudiants',
              textAlign: TextAlign.center,
              style: AppTypography.titrePage.copyWith(color: AppColors.foret),
            ),
          ),
        ),
      ],
    );
  }
}