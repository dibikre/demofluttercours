import 'package:flutter/material.dart';
import 'exemples_text.dart';

// Page de présentation du widget basique Text (indépendant de la plateforme)
class LesText extends StatelessWidget {
  const LesText({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Text',
          style: TextStyle(fontSize: 30, color: Colors.green),
        ),
        iconTheme: IconThemeData(color: Colors.green, size: 35),
        backgroundColor: Colors.amberAccent,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            'Text est un widget de base indépendant de la plateforme pour afficher '
            'du texte stylisé.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          ExemplesText(),
        ],
      ),
    );
  }
}
