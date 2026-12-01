import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemple interactif de TabBar et TabBarView (cours p. 86)
class TabBarNavigation extends StatelessWidget {
  const TabBarNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      titre: 'TabBar & TabBarView',
      description:
          'Onglets synchronisés avec leur contenu via DefaultTabController.',
      child: SizedBox(
        height: 210,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: DefaultTabController(
            length: 3,
            child: Scaffold(
              appBar: AppBar(
                automaticallyImplyLeading: false,
                toolbarHeight: 0,
                backgroundColor: Colors.blue,
                bottom: TabBar(
                  indicatorColor: Colors.white,
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.white70,
                  tabs: [
                    Tab(icon: Icon(Icons.cloud_outlined)),
                    Tab(icon: Icon(Icons.beach_access_sharp)),
                    Tab(icon: Icon(Icons.brightness_5_sharp)),
                  ],
                ),
              ),
              body: TabBarView(
                children: [
                  Center(child: Text('Contenu : Nuages')),
                  Center(child: Text('Contenu : Plage')),
                  Center(child: Text('Contenu : Paramètres')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
