import 'package:flutter/material.dart';
import 'alert_simple_dialogs.dart';

// Page de présentation des boîtes de dialogue (AlertDialog et SimpleDialog)
class LesDialogs extends StatelessWidget {
  const LesDialogs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Dialogs',
          style: TextStyle(fontSize: 30, color: Colors.green),
        ),
        iconTheme: IconThemeData(color: Colors.green, size: 35),
        backgroundColor: Colors.amberAccent,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            'AlertDialog et SimpleDialog affichent des fenêtres modales par-dessus '
            'l\'écran courant via showDialog().',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          AlertSimpleDialogs(),
        ],
      ),
    );
  }
}
