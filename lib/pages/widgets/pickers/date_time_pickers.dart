import 'package:flutter/material.dart';
import '../section_card.dart';

// Exemples de DatePicker et TimePicker (showDatePicker / showTimePicker)
class DateTimePickers extends StatefulWidget {
  const DateTimePickers({super.key});

  @override
  State<DateTimePickers> createState() => _DateTimePickersState();
}

class _DateTimePickersState extends State<DateTimePickers> {
  DateTime _date = DateTime.now();
  TimeOfDay _heure = TimeOfDay.now();

  Future<void> _choisirDate() async {
    final choix = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (choix != null) setState(() => _date = choix);
  }

  Future<void> _choisirHeure() async {
    final choix = await showTimePicker(
      context: context,
      initialTime: _heure,
    );
    if (choix != null) setState(() => _heure = choix);
  }

  @override
  Widget build(BuildContext context) {
    final dateTxt =
        '${_date.day.toString().padLeft(2, '0')}/${_date.month.toString().padLeft(2, '0')}/${_date.year}';
    final heureTxt = _heure.format(context);

    return SectionCard(
      titre: 'Date & Time Pickers',
      description:
          'Sélecteurs modaux Material pour choisir une date ou une heure.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: [
              FilledButton.icon(
                onPressed: _choisirDate,
                icon: Icon(Icons.calendar_today),
                label: Text('Choisir une date'),
              ),
              OutlinedButton.icon(
                onPressed: _choisirHeure,
                icon: Icon(Icons.access_time),
                label: Text('Choisir une heure'),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text('Date : $dateTxt   |   Heure : $heureTxt'),
        ],
      ),
    );
  }
}
