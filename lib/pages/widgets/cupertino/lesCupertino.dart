import 'package:flutter/material.dart';
import 'controles_cupertino.dart';
import 'pickers_dialogs_cupertino.dart';
import 'navigation_cupertino.dart';

// Page de présentation des widgets Cupertino (iOS)
class LesCupertino extends StatelessWidget {
  const LesCupertino({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Cupertino (iOS)',
          style: TextStyle(fontSize: 30, color: Colors.green),
        ),
        iconTheme: IconThemeData(color: Colors.green, size: 35),
        backgroundColor: Colors.amberAccent,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            'Les widgets Cupertino reproduisent l\'interface et les interactions '
            'natives iOS (boutons, pickers, dialogues, barres et navigation).',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          ControlesCupertino(),
          PickersDialogsCupertino(),
          NavigationCupertino(),
        ],
      ),
    );
  }
}
