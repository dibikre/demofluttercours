import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemple de StatelessWidget : interface fixe sans état mutable
class CarteStateless extends StatelessWidget {
  final String message;

  const CarteStateless({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      titre: 'StatelessWidget',
      description:
          'Sert à créer une interface dont l\'état n\'a pas vocation à évoluer dans le temps.',
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(Icons.lock_outline, color: Colors.green, size: 32),
        title: Text(message, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('Affiché une fois avec ses paramètres constants.'),
      ),
    );
  }
}

// Exemple de StatefulWidget : interface qui évolue dans le temps via setState()
class CarteStateful extends StatefulWidget {
  const CarteStateful({super.key});

  @override
  State<CarteStateful> createState() => _CarteStatefulState();
}

class _CarteStatefulState extends State<CarteStateful> {
  int _compteur = 0;

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      titre: 'StatefulWidget',
      description:
          'A vocation à voir son état évoluer dans le temps grâce à setState(). '
          'Un StatelessWidget peut contenir un StatefulWidget.',
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'État actuel : $_compteur',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Wrap(
            spacing: 8,
            children: [
              FilledButton.icon(
                onPressed: () => setState(() => _compteur++),
                icon: Icon(Icons.add),
                label: Text('Incrémenter'),
              ),
              OutlinedButton(
                onPressed: () => setState(() => _compteur = 0),
                child: Text('RAZ'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
