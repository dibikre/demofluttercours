import 'package:flutter/material.dart';

// Formulaire de saisie de l'URL de l'API et des informations d'un étudiant
class FormulaireEtudiant extends StatelessWidget {
  final TextEditingController controleurUrl;
  final TextEditingController controleurId;
  final TextEditingController controleurPrenom;
  final TextEditingController controleurNom;
  final TextEditingController controleurDate;
  final TextEditingController controleurEnseignant;
  final TextEditingController controleurMatiere;
  final TextEditingController controleurNote;
  final ValueChanged<String> surChangementUrl;

  const FormulaireEtudiant({
    super.key,
    required this.controleurUrl,
    required this.controleurId,
    required this.controleurPrenom,
    required this.controleurNom,
    required this.controleurDate,
    required this.controleurEnseignant,
    required this.controleurMatiere,
    required this.controleurNote,
    required this.surChangementUrl,
  });

  Future<void> _choisirDate(BuildContext context) async {
    final DateTime dateActuelle = DateTime.now();
    final DateTime? selection = await showDatePicker(
      context: context,
      initialDate: DateTime(2002, 1, 1),
      firstDate: DateTime(1940),
      lastDate: dateActuelle,
    );
    if (selection == null) return;

    final String annee = selection.year.toString().padLeft(4, '0');
    final String mois = selection.month.toString().padLeft(2, '0');
    final String jour = selection.day.toString().padLeft(2, '0');
    controleurDate.text = '$annee-$mois-$jour';
  }

  void _remplacerHote(String hoteCible) {
    final Uri? uri = Uri.tryParse(controleurUrl.text.trim());
    if (uri == null || uri.host.isEmpty) return;
    final String nouvelleUrl = uri.replace(host: hoteCible).toString();
    controleurUrl.text = nouvelleUrl;
    surChangementUrl(nouvelleUrl);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controleurUrl,
          onChanged: surChangementUrl,
          keyboardType: TextInputType.url,
          decoration: InputDecoration(
            labelText: 'URL du service API',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.link, color: Colors.green),
          ),
        ),
        SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: [
            ActionChip(
              avatar: Icon(Icons.computer, size: 16, color: Colors.green),
              label: Text('localhost'),
              onPressed: () => _remplacerHote('localhost'),
            ),
          ],
        ),
        SizedBox(height: 16),
        TextField(
          controller: controleurId,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: 'ID étudiant (pour Afficher par ID, Modifier, Supprimer)',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.badge, color: Colors.green),
          ),
        ),
        SizedBox(height: 12),
        TextField(
          controller: controleurPrenom,
          decoration: InputDecoration(
            labelText: 'Prénom',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.person_outline, color: Colors.green),
          ),
        ),
        SizedBox(height: 12),
        TextField(
          controller: controleurNom,
          decoration: InputDecoration(
            labelText: 'Nom',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.person, color: Colors.green),
          ),
        ),
        SizedBox(height: 12),
        TextField(
          controller: controleurDate,
          keyboardType: TextInputType.datetime,
          decoration: InputDecoration(
            labelText: 'Date de naissance (AAAA-MM-JJ)',
            hintText: '2002-05-14',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.calendar_today, color: Colors.green),
            suffixIcon: IconButton(
              tooltip: 'Choisir une date',
              icon: Icon(Icons.date_range, color: Colors.green),
              onPressed: () => _choisirDate(context),
            ),
          ),
        ),
        SizedBox(height: 12),
        TextField(
          controller: controleurEnseignant,
          decoration: InputDecoration(
            labelText: 'Enseignant',
            hintText: 'Pr. Alami',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.school, color: Colors.green),
          ),
        ),
        SizedBox(height: 12),
        TextField(
          controller: controleurMatiere,
          decoration: InputDecoration(
            labelText: 'Matière',
            hintText: 'Java JEE / Flutter',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.menu_book, color: Colors.green),
          ),
        ),
        SizedBox(height: 12),
        TextField(
          controller: controleurNote,
          keyboardType: TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: 'Note (0 à 20)',
            hintText: '14.5',
            helperText: '≥ 10 : validée  |  < 10 : échouée',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.grade, color: Colors.green),
          ),
        ),
      ],
    );
  }
}
