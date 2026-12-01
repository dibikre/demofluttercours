import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemple de Table avec TableRow et TableBorder.all() (cours p. 114)
class TableExemple extends StatelessWidget {
  const TableExemple({super.key});

  static const double _iconSize = 36;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      titre: 'Table & TableRow',
      description:
          'Organise ses enfants en lignes et colonnes avec bordures via TableBorder.all().',
      child: Container(
        margin: EdgeInsets.all(4),
        child: Table(
          border: TableBorder.all(),
          children: [
            TableRow(
              children: [
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Icon(Icons.account_box, size: _iconSize),
                      Text('My Account'),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Icon(Icons.settings, size: _iconSize),
                      Text('Settings'),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Icon(Icons.lightbulb_outline, size: _iconSize),
                      Text('Ideas'),
                    ],
                  ),
                ),
              ],
            ),
            TableRow(
              children: [
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Icon(Icons.cake, size: _iconSize),
                ),
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Icon(Icons.voice_chat, size: _iconSize),
                ),
                Padding(
                  padding: EdgeInsets.all(8),
                  child: Icon(Icons.add_location, size: _iconSize),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
