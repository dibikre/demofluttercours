import 'package:flutter/material.dart';

import '../../../../composants/entete_soleil.dart';
import '../../../../theme/soleil_foret_theme.dart';
import '../variables_chaines/onglet_executer.dart';

/// TP 4 : Boucles et instructions conditionnelles (Chapitre 4 : Langage Dart).
class Boucles extends StatefulWidget {
  const Boucles({super.key});

  @override
  State<Boucles> createState() => _BouclesState();
}

class _BouclesState extends State<Boucles> {
  static const String _dossier = 'lib/pages/TPs/liste_tps/boucles/console';

  static const List<({String onglet, String titre, String fichier})> _sections =
      [
    (
      onglet: 'for',
      titre: 'Boucle for',
      fichier: '$_dossier/boucle_for.dart',
    ),
    (
      onglet: 'for in',
      titre: 'Boucle for in',
      fichier: '$_dossier/boucle_for_in.dart',
    ),
    (
      onglet: 'forEach',
      titre: 'Méthode forEach()',
      fichier: '$_dossier/boucle_foreach.dart',
    ),
    (
      onglet: 'do-while',
      titre: 'Boucles while et do-while',
      fichier: '$_dossier/boucle_while.dart',
    ),
    (
      onglet: 'if / else',
      titre: 'Instructions if ... else',
      fichier: '$_dossier/if_else.dart',
    ),
    (
      onglet: 'switch',
      titre: 'Instruction switch case',
      fichier: '$_dossier/switch_case.dart',
    ),
  ];

  int _indexActif = 0;

  @override
  Widget build(BuildContext context) {
    final section = _sections[_indexActif];
    return PageSoleilForet(
      titre: 'TP 4 : Boucles et conditions',
      afficherRetour: true,
      largeurMaxContenu: 720,
      enfants: [
        Container(
          height: 44,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: AppColors.vertClair,
            borderRadius: BorderRadius.circular(AppRadii.champ),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (int i = 0; i < _sections.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(right: 2),
                    child: GestureDetector(
                      onTap: () => setState(() => _indexActif = i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: i == _indexActif
                              ? AppColors.surface
                              : Colors.transparent,
                          borderRadius:
                              BorderRadius.circular(AppRadii.pastille),
                        ),
                        child: Text(
                          _sections[i].onglet,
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
