import 'package:flutter/material.dart';
import 'radio_pickers.dart';
import 'date_time_pickers.dart';

// Page de présentation des widgets Radio et Date & Time Pickers
class LesPickers extends StatelessWidget {
  const LesPickers({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Radio & Pickers',
          style: TextStyle(fontSize: 30, color: Colors.green),
        ),
        iconTheme: IconThemeData(color: Colors.green, size: 35),
        backgroundColor: Colors.amberAccent,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            'Radio permet une sélection unique dans une liste ; les Date & Time Pickers '
            'ouvrent un sélecteur de date ou d\'heure.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          RadioPickers(),
          DateTimePickers(),
        ],
      ),
    );
  }
}
