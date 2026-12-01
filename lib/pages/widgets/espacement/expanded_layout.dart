import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemples d'Expanded dans Row et Column (cours p. 106-107)
class ExpandedLayout extends StatelessWidget {
  const ExpandedLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      titre: 'Expanded (dans Row & Column)',
      description:
          'Permet aux enfants de Row et Column d\'occuper tout l\'espace disponible.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Row simple :', style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 6),
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.airplanemode_active_sharp),
                onPressed: () {},
              ),
              Text('Ceci est un avion'),
            ],
          ),
          Divider(height: 20),
          Text(
            'Row avec Expanded (flex 1 et 2) :',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: Container(
                  height: 44,
                  color: Colors.blue[200],
                  alignment: Alignment.center,
                  child: Text('flex: 1'),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: Container(
                  height: 44,
                  color: Colors.green[300],
                  alignment: Alignment.center,
                  child: Text('flex: 2'),
                ),
              ),
            ],
          ),
          Divider(height: 20),
          Text(
            'Column avec Expanded :',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          SizedBox(
            height: 120,
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    width: double.infinity,
                    color: Colors.amber[100],
                    child: IconButton(
                      icon: Icon(Icons.airplanemode_active_sharp),
                      onPressed: () {},
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    color: Colors.amber[200],
                    alignment: Alignment.center,
                    child: Text('Ceci est un avion'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
