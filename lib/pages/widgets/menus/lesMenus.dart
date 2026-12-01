import 'package:flutter/material.dart';
import 'dropdown_menus.dart';
import 'popup_menus.dart';

// Page de présentation des menus et barres de boutons Material
class LesMenus extends StatelessWidget {
  const LesMenus({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Menus & Barres',
          style: TextStyle(fontSize: 30, color: Colors.green),
        ),
        iconTheme: IconThemeData(color: Colors.green, size: 35),
        backgroundColor: Colors.amberAccent,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            'DropdownButton, PopupMenuButton et OverflowBar (anciennement ButtonBar) '
            'permettent de proposer des choix et des groupes d\'actions.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          DropdownMenus(),
          PopupMenus(),
        ],
      ),
    );
  }
}
