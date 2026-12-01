import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemples de DropdownButton (liste déroulante simple et avec bordure)
class DropdownMenus extends StatefulWidget {
  const DropdownMenus({super.key});

  @override
  State<DropdownMenus> createState() => _DropdownMenusState();
}

class _DropdownMenusState extends State<DropdownMenus> {
  static const List<String> _langages = ['Dart', 'Flutter', 'Kotlin', 'Swift'];
  String _selection = 'Dart';

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      titre: 'DropdownButton',
      description: 'Menu déroulant pour choisir une valeur dans une liste.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Langage choisi : ', style: TextStyle(fontSize: 16)),
              SizedBox(width: 12),
              DropdownButton<String>(
                value: _selection,
                items: [
                  for (final item in _langages)
                    DropdownMenuItem(value: item, child: Text(item)),
                ],
                onChanged: (valeur) {
                  if (valeur != null) setState(() => _selection = valeur);
                },
              ),
            ],
          ),
          SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _selection,
            decoration: InputDecoration(
              labelText: 'Avec bordure (DropdownButtonFormField)',
              border: OutlineInputBorder(),
            ),
            items: [
              for (final item in _langages)
                DropdownMenuItem(value: item, child: Text(item)),
            ],
            onChanged: (valeur) {
              if (valeur != null) setState(() => _selection = valeur);
            },
          ),
        ],
      ),
    );
  }
}
