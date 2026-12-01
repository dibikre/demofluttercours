import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemples de Radio / RadioListTile pour une sélection unique
class RadioPickers extends StatefulWidget {
  const RadioPickers({super.key});

  @override
  State<RadioPickers> createState() => _RadioPickersState();
}

class _RadioPickersState extends State<RadioPickers> {
  String _niveau = 'Débutant';

  static const List<String> _niveaux = ['Débutant', 'Intermédiaire', 'Avancé'];

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      titre: 'Radio & RadioListTile',
      description: 'Boutons radio pour choisir une seule option parmi plusieurs.',
      child: RadioGroup<String>(
        groupValue: _niveau,
        onChanged: (valeur) {
          if (valeur != null) setState(() => _niveau = valeur);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final n in _niveaux)
              RadioListTile<String>(
                contentPadding: EdgeInsets.zero,
                activeColor: Colors.green,
                title: Text(n),
                value: n,
              ),
            SizedBox(height: 4),
            Text(
              'Niveau sélectionné : $_niveau',
              style: TextStyle(color: Colors.grey[700]),
            ),
          ],
        ),
      ),
    );
  }
}
