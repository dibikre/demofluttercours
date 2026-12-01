import 'package:flutter/material.dart';
import 'padding_align.dart';
import 'expanded_layout.dart';

// Page de présentation des widgets Padding, Align et Expanded (cours p. 101-103, 107)
class LesEspacements extends StatelessWidget {
  const LesEspacements({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            'Padding, Align & Expanded',
            style: TextStyle(fontSize: 30, color: Colors.green),
          ),
        ),
        iconTheme: IconThemeData(color: Colors.green, size: 35),
        backgroundColor: Colors.amberAccent,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            'Padding gère les marges intérieures, Align positionne un enfant dans son parent '
            'et Expanded répartit l\'espace disponible dans Row ou Column.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          PaddingAlign(),
          ExpandedLayout(),
        ],
      ),
    );
  }
}
