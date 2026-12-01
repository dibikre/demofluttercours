import 'package:flutter/material.dart';
import 'flow_menu.dart';

// Page de présentation du widget Flow (cours p. 115-122)
class LesFlow extends StatelessWidget {
  const LesFlow({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Flow (Menu animé)',
          style: TextStyle(fontSize: 30, color: Colors.green),
        ),
        iconTheme: IconThemeData(color: Colors.green, size: 35),
        backgroundColor: Colors.amberAccent,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text(
            'Flow optimise le positionnement et l\'animation de plusieurs enfants '
            'à l\'aide d\'un FlowDelegate et de matrices de transformation.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          FlowMenu(),
        ],
      ),
    );
  }
}
