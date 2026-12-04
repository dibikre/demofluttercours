import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemples de PopupMenuButton et OverflowBar (remplaçant moderne de ButtonBar)
class PopupMenus extends StatefulWidget {
  const PopupMenus({super.key});

  @override
  State<PopupMenus> createState() => _PopupMenusState();
}

class _PopupMenusState extends State<PopupMenus> {
  String _derniereAction = 'Aucune';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionCard(
          titre: 'PopupMenuButton',
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Action sélectionnée : $_derniereAction',
                style: TextStyle(fontSize: 16),
              ),
              PopupMenuButton<String>(
                onSelected: (valeur) =>
                    setState(() => _derniereAction = valeur),
                itemBuilder: (context) => [
                  PopupMenuItem(value: 'Modifier', child: Text('Modifier')),
                  PopupMenuItem(value: 'Partager', child: Text('Partager')),
                  PopupMenuItem(value: 'Supprimer', child: Text('Supprimer')),
                ],
              ),
            ],
          ),
        ),
        SectionCard(
          titre: 'OverflowBar (ex-ButtonBar)',
          child: OverflowBar(
            alignment: MainAxisAlignment.end,
            spacing: 8,
            overflowSpacing: 8,
            children: [
              TextButton(
                onPressed: () => setState(() => _derniereAction = 'Annuler'),
                child: Text('Annuler'),
              ),
              OutlinedButton(
                onPressed: () => setState(() => _derniereAction = 'Aperçu'),
                child: Text('Aperçu'),
              ),
              FilledButton(
                onPressed: () => setState(() => _derniereAction = 'Valider'),
                child: Text('Valider'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
