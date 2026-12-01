import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemples du widget Icon et de la classe IconData (cours p. 97)
class ExemplesIcon extends StatelessWidget {
  const ExemplesIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      titre: 'Icon & IconData',
      description:
          'Affiche une icône dont les caractéristiques sont définies dans IconData.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.add_location_rounded, color: Colors.green, size: 28),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Ceci est un point de localisation',
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
          Divider(height: 24),
          Wrap(
            spacing: 20,
            runSpacing: 12,
            children: [
              CelluleGrille(
                titre: 'Taille 24',
                child: Icon(Icons.star, size: 24, color: Colors.amber),
              ),
              CelluleGrille(
                titre: 'Taille 40',
                child: Icon(Icons.favorite, size: 40, color: Colors.red),
              ),
              CelluleGrille(
                titre: 'IconData',
                child: Icon(
                  IconData(0xe047, fontFamily: 'MaterialIcons'),
                  size: 36,
                  color: Colors.blue,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
