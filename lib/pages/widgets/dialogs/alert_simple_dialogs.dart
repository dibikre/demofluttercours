import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemples d'AlertDialog (cours p. 88) et de SimpleDialog
class AlertSimpleDialogs extends StatefulWidget {
  const AlertSimpleDialogs({super.key});

  @override
  State<AlertSimpleDialogs> createState() => _AlertSimpleDialogsState();
}

class _AlertSimpleDialogsState extends State<AlertSimpleDialogs> {
  String _resultat = 'Aucune réponse';

  Future<void> _ouvrirAlertDialog() async {
    final reponse = await showDialog<String>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: const Text('AlertDialog Title'),
        content: const Text('AlertDialog description'),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context, 'Cancel'),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, 'OK'),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    if (reponse != null) {
      setState(() => _resultat = 'AlertDialog -> $reponse');
    }
  }

  Future<void> _ouvrirSimpleDialog() async {
    final choix = await showDialog<String>(
      context: context,
      builder: (BuildContext context) => SimpleDialog(
        title: const Text('Choisir un thème'),
        children: [
          for (final option in ['Clair', 'Sombre', 'Système'])
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, option),
              child: Text(option),
            ),
        ],
      ),
    );
    if (choix != null) {
      setState(() => _resultat = 'SimpleDialog -> $choix');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionCard(
          titre: 'AlertDialog & SimpleDialog',
          description:
              'Boîtes de dialogue modales pour confirmer une action ou proposer une liste de choix.',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  FilledButton(
                    onPressed: _ouvrirAlertDialog,
                    child: Text('Show AlertDialog'),
                  ),
                  OutlinedButton(
                    onPressed: _ouvrirSimpleDialog,
                    child: Text('Show SimpleDialog'),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Text(
                'Dernier résultat : $_resultat',
                style: TextStyle(fontSize: 15, color: Colors.grey[700]),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
