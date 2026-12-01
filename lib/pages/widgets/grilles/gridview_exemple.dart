import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemple de GridView.count (cours p. 113)
class GridViewExemple extends StatelessWidget {
  const GridViewExemple({super.key});

  static const List<int> _nuances = [100, 200, 300, 400, 500, 600];

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      titre: 'GridView.count',
      description:
          'Grille à 2 colonnes avec espacement horizontal et vertical (crossAxisCount: 2).',
      child: GridView.count(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.all(8),
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        crossAxisCount: 2,
        children: [
          for (int i = 0; i < _nuances.length; i++)
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.teal[_nuances[i]],
              child: Text(
                'Fils Container ${i + 1}',
                style: TextStyle(
                  color: i >= 4 ? Colors.white : Colors.black87,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
