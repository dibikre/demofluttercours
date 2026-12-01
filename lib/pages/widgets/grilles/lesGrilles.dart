import 'package:flutter/material.dart';
import 'gridview_exemple.dart';
import 'table_exemple.dart';

// Page de présentation des widgets GridView et Table (cours p. 113-114)
class LesGrilles extends StatelessWidget {
  const LesGrilles({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'GridView & Table',
          style: TextStyle(fontSize: 30, color: Colors.green),
        ),
        iconTheme: IconThemeData(color: Colors.green, size: 35),
        backgroundColor: Colors.amberAccent,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            'GridView dispose des éléments en grille scrollable ; Table aligne des cellules '
            'en lignes (TableRow) et colonnes.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          GridViewExemple(),
          TableExemple(),
        ],
      ),
    );
  }
}
