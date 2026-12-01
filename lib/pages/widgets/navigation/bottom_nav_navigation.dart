import 'package:flutter/material.dart';
import '../section_card.dart';

// Aperçu interactif de Scaffold, AppBar et BottomNavigationBar (cours p. 85)
class BottomNavNavigation extends StatefulWidget {
  const BottomNavNavigation({super.key});

  @override
  State<BottomNavNavigation> createState() => _BottomNavNavigationState();
}

class _BottomNavNavigationState extends State<BottomNavNavigation> {
  int _index = 0;

  static const List<({String titre, IconData icone, Color couleur})> _onglets = [
    (titre: 'Home', icone: Icons.home, couleur: Colors.blue),
    (titre: 'Business', icone: Icons.business, couleur: Colors.green),
    (titre: 'School', icone: Icons.school, couleur: Colors.orange),
  ];

  @override
  Widget build(BuildContext context) {
    final actuel = _onglets[_index];
    return SectionCard(
      titre: 'Scaffold, AppBar & BottomNavigationBar',
      description:
          'Structure d\'écran Material avec barre supérieure et navigation basse (Home, Business, School).',
      child: SizedBox(
        height: 240,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              title: Text('Test Flutter', style: TextStyle(color: Colors.white)),
              backgroundColor: Colors.blue,
            ),
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(actuel.icone, size: 42, color: actuel.couleur),
                  SizedBox(height: 8),
                  Text(
                    'Onglet : ${actuel.titre}',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: _index,
              selectedItemColor: Colors.blue,
              onTap: (i) => setState(() => _index = i),
              items: const <BottomNavigationBarItem>[
                BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.business),
                  label: 'Business',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.school),
                  label: 'School',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
