import 'package:flutter/material.dart';
import '../variables_chaines/onglet_executer.dart';

// TP 4 : Boucles et instructions conditionnelles (Chapitre 4 : Langage Dart)
// Chaque onglet indique le fichier console à exécuter
class Boucles extends StatelessWidget {
  const Boucles({super.key});

  static const String _dossier = 'lib/pages/TPs/liste_tps/boucles/console';

  static const List<({IconData icone, String onglet, String titre, String description, String fichier})>
      _sections = [
    (
      icone: Icons.repeat,
      onglet: 'for',
      titre: 'Boucle for',
      description: 'Itérer sur les éléments d\'une liste avec un compteur i.',
      fichier: '$_dossier/boucle_for.dart',
    ),
    (
      icone: Icons.playlist_play,
      onglet: 'for in',
      titre: 'Boucle for in',
      description: 'Itérer sur tous les éléments d\'une collection sans compteur.',
      fichier: '$_dossier/boucle_for_in.dart',
    ),
    (
      icone: Icons.functions,
      onglet: 'forEach',
      titre: 'Méthode forEach()',
      description: 'Parcourir une collection ou une map avec une closure (=>).',
      fichier: '$_dossier/boucle_foreach.dart',
    ),
    (
      icone: Icons.loop,
      onglet: 'do-while',
      titre: 'Boucles while et do-while',
      description: 'Évaluer la condition après l\'exécution (exécuté au moins une fois).',
      fichier: '$_dossier/boucle_while.dart',
    ),
    (
      icone: Icons.alt_route,
      onglet: 'if / else',
      titre: 'Instructions if ... else',
      description: 'Exécuter un bloc selon une condition (ex. séparer pairs et impairs).',
      fichier: '$_dossier/if_else.dart',
    ),
    (
      icone: Icons.call_split,
      onglet: 'switch',
      titre: 'Instruction switch case',
      description: 'Comparer une valeur à des constantes (case / break / default).',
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
                description: s.description,
                fichier: s.fichier,
              ),
          ],
        ),
      ),
    );
  }
}
