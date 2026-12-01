import 'package:flutter/material.dart';
import '../section_card.dart';

// Les 4 variantes progressives de ListView (cours p. 108-112)
class VariantesListView extends StatelessWidget {
  const VariantesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionCard(
          titre: 'ListView : simple avec texte',
          description: 'Liste de fruits (ListTile avec title uniquement).',
          child: ListView(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(8),
            children: const <Widget>[
              ListTile(title: Text('Orange')),
              ListTile(title: Text('Banane')),
              ListTile(title: Text('Pomme')),
            ],
          ),
        ),
        SectionCard(
          titre: 'ListView : simple avec icônes',
          description: 'Moyens de transport avec icônes centrées.',
          child: ListView(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(8),
            children: const <Widget>[
              ListTile(title: Icon(Icons.airplanemode_active_sharp)),
              ListTile(title: Icon(Icons.directions_car_sharp)),
              ListTile(title: Icon(Icons.motorcycle_outlined)),
            ],
          ),
        ),
        SectionCard(
          titre: 'ListView : ListTile (leading + title + trailing)',
          description: 'Chaque ligne combine icône gauche, texte et icône droite.',
          child: ListView(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(8),
            children: const <Widget>[
              ListTile(
                title: Text('Voiture électrique'),
                leading: Icon(Icons.electric_car),
                trailing: Icon(Icons.check_rounded),
              ),
              ListTile(
                title: Text('طائرة'),
                leading: Icon(Icons.airplanemode_active),
                trailing: Icon(Icons.star),
              ),
              ListTile(
                title: Text('Motorcycle'),
                leading: Icon(Icons.motorcycle),
                trailing: Icon(Icons.flag),
              ),
            ],
          ),
        ),
        SectionCard(
          titre: 'ListView : Card + ListTile',
          description: 'Chaque élément est encapsulé dans une Card avec subtitle.',
          child: ListView(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(8),
            children: const <Widget>[
              Card(
                child: ListTile(
                  title: Text('Avion'),
                  subtitle: Text('Plus rapide et sécurisé!!'),
                  leading: Icon(Icons.airplanemode_active),
                  trailing: Icon(Icons.star),
                ),
              ),
              Card(
                child: ListTile(
                  title: Text('Voiture électrique'),
                  subtitle: Text('Écologique et silencieuse'),
                  leading: Icon(Icons.electric_car),
                  trailing: Icon(Icons.check_rounded),
                ),
              ),
              Card(
                child: ListTile(
                  title: Text('Motorcycle'),
                  subtitle: Text('Agile en ville'),
                  leading: Icon(Icons.motorcycle),
                  trailing: Icon(Icons.flag),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
