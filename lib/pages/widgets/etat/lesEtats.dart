import 'package:flutter/material.dart';
import 'demo_etats.dart';

// Page de présentation des widgets de maintenance d'état (Stateless / Stateful)
// Cette page elle-même est un StatelessWidget qui contient un StatefulWidget
class LesEtats extends StatelessWidget {
  const LesEtats({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: Text(
            'Stateless & Stateful',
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
            'Chaque widget Flutter hérite soit de StatelessWidget, soit de StatefulWidget.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          CarteStateless(message: 'Contenu fixe (StatelessWidget)'),
          CarteStateful(),
        ],
      ),
    );
  }
}
