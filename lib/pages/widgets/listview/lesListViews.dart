import 'package:flutter/material.dart';
import 'variantes_listview.dart';

// Page de présentation du widget ListView (cours p. 108-112)
class LesListViews extends StatelessWidget {
  const LesListViews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'ListView',
          style: TextStyle(fontSize: 30, color: Colors.green),
        ),
        iconTheme: IconThemeData(color: Colors.green, size: 35),
        backgroundColor: Colors.amberAccent,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            'ListView affiche une liste défilante de widgets enfants '
            '(textes, icônes, ListTile ou Card).',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          VariantesListView(),
        ],
      ),
    );
  }
}
