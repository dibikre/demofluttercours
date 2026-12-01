import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemples de CupertinoPicker, DatePicker, TimerPicker, AlertDialog, ActionSheet et PopupSurface
class PickersDialogsCupertino extends StatefulWidget {
  const PickersDialogsCupertino({super.key});

  @override
  State<PickersDialogsCupertino> createState() =>
      _PickersDialogsCupertinoState();
}

class _PickersDialogsCupertinoState extends State<PickersDialogsCupertino> {
  static const List<String> _villes = ['Abidjan', 'Paris', 'Casablanca', 'Dakar'];
  String _ville = _villes[0];
  String _action = 'Aucune';

  void _afficherPickerModal(String titre, Widget picker) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (context) => CupertinoPopupSurface(
        child: Container(
          height: 260,
          color: CupertinoColors.systemBackground.resolveFrom(context),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(titre, style: TextStyle(fontWeight: FontWeight.bold)),
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => Navigator.pop(context),
                      child: Text('OK'),
                    ),
                  ],
                ),
              ),
              Expanded(child: picker),
            ],
          ),
        ),
      ),
    );
  }

  void _ouvrirAlertDialog() {
    showCupertinoDialog<void>(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: Text('CupertinoAlertDialog'),
        content: Text('Confirmer cette action iOS ?'),
        actions: [
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              setState(() => _action = 'Annuler');
              Navigator.pop(context);
            },
            child: Text('Annuler'),
          ),
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () {
              setState(() => _action = 'Valider');
              Navigator.pop(context);
            },
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  void _ouvrirActionSheet() {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (context) => CupertinoActionSheet(
        title: Text('CupertinoActionSheet'),
        message: Text('Choisissez une option'),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () {
              setState(() => _action = 'Option 1');
              Navigator.pop(context);
            },
            child: Text('Option 1'),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              setState(() => _action = 'Option 2');
              Navigator.pop(context);
            },
            child: Text('Option 2'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          isDefaultAction: true,
          onPressed: () => Navigator.pop(context),
          child: Text('Fermer'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionCard(
          titre: 'CupertinoPicker, DatePicker & TimerPicker',
          description:
              'Roues de sélection iOS affichées dans une CupertinoPopupSurface.',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  CupertinoButton.filled(
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    onPressed: () => _afficherPickerModal(
                      'CupertinoPicker',
                      CupertinoPicker(
                        itemExtent: 34,
                        onSelectedItemChanged: (i) =>
                            setState(() => _ville = _villes[i]),
                        children: [
                          for (final v in _villes) Center(child: Text(v)),
                        ],
                      ),
                    ),
                    child: Text('Picker ($_ville)'),
                  ),
                  CupertinoButton.filled(
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    onPressed: () => _afficherPickerModal(
                      'CupertinoDatePicker',
                      CupertinoDatePicker(
                        mode: CupertinoDatePickerMode.date,
                        onDateTimeChanged: (_) {},
                      ),
                    ),
                    child: Text('DatePicker'),
                  ),
                  CupertinoButton.filled(
                    padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    onPressed: () => _afficherPickerModal(
                      'CupertinoTimerPicker',
                      CupertinoTimerPicker(onTimerDurationChanged: (_) {}),
                    ),
                    child: Text('TimerPicker'),
                  ),
                ],
              ),
            ],
          ),
        ),
        SectionCard(
          titre: 'CupertinoAlertDialog & ActionSheet',
          description:
              'Boîtes de dialogue iOS avec CupertinoDialogAction et feuille d\'actions.',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  OutlinedButton(
                    onPressed: _ouvrirAlertDialog,
                    child: Text('CupertinoAlertDialog'),
                  ),
                  OutlinedButton(
                    onPressed: _ouvrirActionSheet,
                    child: Text('CupertinoActionSheet'),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Text('Dernière action : $_action'),
            ],
          ),
        ),
      ],
    );
  }
}
