import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemples de Padding (EdgeInsets) et Align (FractionalOffset) — cours p. 101-103
class PaddingAlign extends StatefulWidget {
  const PaddingAlign({super.key});

  @override
  State<PaddingAlign> createState() => _PaddingAlignState();
}

class _PaddingAlignState extends State<PaddingAlign> {
  double _x = 0.1;
  double _y = 0.1;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionCard(
          titre: 'Padding (EdgeInsets)',
          description:
              'Ajoute une marge intérieure autour d\'un enfant (Text ou Column).',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                color: Colors.amber[50],
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Text(
                    'Ceci est le seul widget fils de Padding',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.red,
                      fontStyle: FontStyle.italic,
                      fontSize: 20,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12),
              Container(
                color: Colors.green[50],
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Ceci le fils 1 du widget Column',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.deepOrangeAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Ceci le fils 2 du widget Column',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.deepOrangeAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        SectionCard(
          titre: 'Align (FractionalOffset)',
          description:
              'Positionne son widget enfant selon une fraction (x, y) entre 0.0 et 1.0.',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  border: Border.all(color: Colors.grey),
                ),
                child: Align(
                  alignment: FractionalOffset(_x, _y),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    color: Colors.green,
                    child: Text(
                      'Fils de Align',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 8),
              Text('FractionalOffset(${_x.toStringAsFixed(1)}, ${_y.toStringAsFixed(1)})'),
              Row(
                children: [
                  Text('x : '),
                  Expanded(
                    child: Slider(
                      value: _x,
                      onChanged: (v) => setState(() => _x = v),
                    ),
                  ),
                  Text('y : '),
                  Expanded(
                    child: Slider(
                      value: _y,
                      onChanged: (v) => setState(() => _y = v),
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
