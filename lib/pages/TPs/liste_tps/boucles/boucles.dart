import 'package:flutter/material.dart';
import '../variables_chaines/onglet_executer.dart';

// TP 4 : Boucles et instructions conditionnelles (Chapitre 4 : Langage Dart)
// Chaque onglet indique le fichier console à exécuter
class Boucles extends StatelessWidget {
  const Boucles({super.key});

  static const String _dossier = 'lib/pages/TPs/liste_tps/boucles/console';

  static const List<({IconData icone, String onglet, String titre, String fichier})>
      _sections = [
    (
      icone: Icons.repeat,
      onglet: 'for',
      titre: 'Boucle for',
      fichier: '$_dossier/boucle_for.dart',
    ),
    (
      icone: Icons.playlist_play,
      onglet: 'for in',
      titre: 'Boucle for in',
      fichier: '$_dossier/boucle_for_in.dart',
    ),
    (
      icone: Icons.functions,
      onglet: 'forEach',
      titre: 'Méthode forEach()',
      fichier: '$_dossier/boucle_foreach.dart',
    ),
    (
      icone: Icons.loop,
      onglet: 'do-while',
      titre: 'Boucles while et do-while',
      fichier: '$_dossier/boucle_while.dart',
    ),
    (
      icone: Icons.alt_route,
      onglet: 'if / else',
      titre: 'Instructions if ... else',
      fichier: '$_dossier/if_else.dart',
    ),
    (
      icone: Icons.call_split,
      onglet: 'switch',
      titre: 'Instruction switch case',
      fichier: '$_dossier/switch_case.dart',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _sections.length,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text('TP 4 : Boucles et conditions'),
          backgroundColor: Colors.amberAccent,
          bottom: TabBar(
            isScrollable: true,
            labelColor: Colors.green,
            indicatorColor: Colors.green,
            tabs: [
              for (final s in _sections)
                Tab(icon: Icon(s.icone), text: s.onglet),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            for (final s in _sections)
              OngletExecuter(
                titre: s.titre,
                fichier: s.fichier,
              ),
          ],
        ),
      ),
    );
  }
}
