import 'package:flutter/material.dart';

import '../../../../composants/entete_soleil.dart';
import '../../../../theme/soleil_foret_theme.dart';
import 'onglet_executer.dart';

/// TP 3 : Variables et chaînes (Chapitre 4 : Langage Dart).
class VariablesChaines extends StatefulWidget {
  const VariablesChaines({super.key});

  @override
  State<VariablesChaines> createState() => _VariablesChainesState();
}

class _VariablesChainesState extends State<VariablesChaines> {
  static const String _dossier =
      'lib/pages/TPs/liste_tps/variables_chaines/console';

  static const List<({String onglet, String titre, String fichier})> _sections =
      [
    (
      onglet: 'Chaînes',
      titre: 'Chaînes de caractères',
      fichier: '$_dossier/chaines.dart',
    ),
    (
      onglet: 'Nombres',
      titre: 'Nombres',
      fichier: '$_dossier/nombres.dart',
    ),
    (
      onglet: 'Booléens',
      titre: 'Booléens',
      fichier: '$_dossier/booleens.dart',
    ),
    (
      onglet: 'Listes/Maps',
      titre: 'Listes et Maps',
      fichier: '$_dossier/collections.dart',
    ),
  ];

  int _indexActif = 0;

  @override
  Widget build(BuildContext context) {
    final section = _sections[_indexActif];
    return PageSoleilForet(
      titre: 'TP 3 : Variables et chaînes',
      afficherRetour: true,
      largeurMaxContenu: 720,
      enfants: [
        // Barre d'onglets DESIGN.md §6 : hauteur 44, fond Vert clair, actif Surface arrondi 12
        Container(
          height: 44,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.vertClair,
            borderRadius: BorderRadius.circular(AppRadii.champ),
          ),
          child: Row(
            children: [
              for (int i = 0; i < _sections.length; i++)
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _indexActif = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: i == _indexActif
                            ? AppColors.surface
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(AppRadii.pastille),
                      ),
                      child: Text(
                        _sections[i].onglet,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.legende.copyWith(
                          color: i == _indexActif
                              ? AppColors.foret
                              : AppColors.texteDoux,
                          fontWeight: i == _indexActif
                              ? FontWeight.w700
                              : FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: KeyedSubtree(
            key: ValueKey(_indexActif),
            child: OngletExecuter(
              titre: section.titre,
              fichier: section.fichier,
            ),
          ),
        ),
      ],
    );
  }
}