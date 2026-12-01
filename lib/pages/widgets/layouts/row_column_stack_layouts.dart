import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemples de Row, Column et Stack avec sélection interactive d'alignement
class RowColumnStackLayouts extends StatefulWidget {
  const RowColumnStackLayouts({super.key});

  @override
  State<RowColumnStackLayouts> createState() => _RowColumnStackLayoutsState();
}

class _RowColumnStackLayoutsState extends State<RowColumnStackLayouts> {
  MainAxisAlignment _alignement = MainAxisAlignment.spaceEvenly;

  Widget _boite(String texte, Color couleur) {
    return Container(
      width: 52,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: couleur,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        texte,
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionCard(
          titre: 'Row',
          description: 'Dispose les widgets enfants horizontalement.',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SegmentedButton<MainAxisAlignment>(
                segments: [
                  ButtonSegment(
                    value: MainAxisAlignment.start,
                    label: Text('start'),
                  ),
                  ButtonSegment(
                    value: MainAxisAlignment.center,
                    label: Text('center'),
                  ),
                  ButtonSegment(
                    value: MainAxisAlignment.spaceEvenly,
                    label: Text('even'),
                  ),
                ],
                selected: {_alignement},
                onSelectionChanged: (sel) =>
                    setState(() => _alignement = sel.first),
              ),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.all(8),
                color: Colors.grey[200],
                child: Row(
                  mainAxisAlignment: _alignement,
                  children: [
                    _boite('1', Colors.blue),
                    _boite('2', Colors.green),
                    _boite('3', Colors.orange),
                  ],
                ),
              ),
            ],
          ),
        ),
        SectionCard(
          titre: 'Column',
          description: 'Dispose les widgets enfants verticalement.',
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(8),
            color: Colors.grey[200],
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _boite('A', Colors.purple),
                SizedBox(height: 8),
                _boite('B', Colors.teal),
                SizedBox(height: 8),
                _boite('C', Colors.deepOrange),
              ],
            ),
          ),
        ),
        SectionCard(
          titre: 'Stack',
          description:
              'Superpose les widgets enfants l\'un au-dessus de l\'autre (cours p. 124).',
          child: Column(
            children: [
              SizedBox(
                width: 240,
                height: 240,
                child: Center(
                  child: Stack(
                    children: <Widget>[
                      Container(width: 240, height: 240, color: Colors.red),
                      Container(width: 200, height: 200, color: Colors.black),
                      Container(width: 160, height: 160, color: Colors.purple),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16),
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 180,
                    height: 110,
                    decoration: BoxDecoration(
                      color: Colors.blue[200],
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  Container(
                    width: 120,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.green[400],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  Positioned(
                    bottom: 8,
                    right: 10,
                    child: Chip(
                      label: Text('Positioned'),
                      backgroundColor: Colors.amberAccent,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
