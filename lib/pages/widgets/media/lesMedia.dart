import 'package:flutter/material.dart';
import 'exemples_image.dart';
import 'exemples_icon.dart';

// Page de présentation des widgets basiques Image et Icon (cours p. 95-97)
class LesMedia extends StatelessWidget {
  const LesMedia({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Image & Icon',
          style: TextStyle(fontSize: 30, color: Colors.green),
        ),
        iconTheme: IconThemeData(color: Colors.green, size: 35),
        backgroundColor: Colors.amberAccent,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            'Image et Icon sont des widgets basiques indépendants de la plateforme '
            'pour afficher des visuels et des icônes.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          ExemplesImage(),
          ExemplesIcon(),
        ],
      ),
    );
  }
}
