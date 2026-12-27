import 'package:flutter/material.dart';

import '../../../theme/soleil_foret_theme.dart';

/// Formulaire de saisie de l'URL de l'API et des informations d'un étudiant.
/// Respecte le modèle « Formulaire » (DESIGN.md §8) : champs empilés espacés de 16.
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
          decoration: const InputDecoration(
            labelText: 'URL du service API',
            prefixIcon: Icon(Icons.link_rounded),
          ),
        ),
        const SizedBox(height: 8),
        ActionChip(
          avatar: const Icon(
            Icons.computer_rounded,
            size: 16,
            color: AppColors.vert,
          ),
          label: Text(
            'localhost',
            style: AppTypography.legende.copyWith(
              color: AppColors.foret,
              fontWeight: FontWeight.w600,
            ),
          ),
          backgroundColor: AppColors.vertClair,
          side: BorderSide.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadii.pastille),
          ),
          onPressed: () => _remplacerHote('localhost'),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: controleurId,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'ID étudiant (Afficher par ID, Modifier, Supprimer)',
            prefixIcon: Icon(Icons.badge_rounded),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: controleurPrenom,
          decoration: const InputDecoration(
            labelText: 'Prénom',
            prefixIcon: Icon(Icons.person_outline_rounded),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: controleurNom,
          decoration: const InputDecoration(
            labelText: 'Nom',
            prefixIcon: Icon(Icons.person_rounded),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: controleurDate,
          keyboardType: TextInputType.datetime,
          decoration: InputDecoration(
            labelText: 'Date de naissance (AAAA-MM-JJ)',
            hintText: '2002-05-14',
            prefixIcon: const Icon(Icons.calendar_today_rounded),
            suffixIcon: IconButton(
              tooltip: 'Choisir une date',
              icon: const Icon(Icons.date_range_rounded),
              onPressed: () => _choisirDate(context),
            ),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: controleurEnseignant,
          decoration: const InputDecoration(
            labelText: 'Enseignant',
            hintText: 'Pr. Alami',
            prefixIcon: Icon(Icons.school_rounded),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: controleurMatiere,
          decoration: const InputDecoration(
            labelText: 'Matière',
            hintText: 'Java JEE / Flutter',
            prefixIcon: Icon(Icons.menu_book_rounded),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: controleurNote,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: 'Note (0 à 20)',
            hintText: '14.5',
            helperText: '≥ 10 : validée · < 10 : échouée',
            helperStyle: AppTypography.legende,
            prefixIcon: const Icon(Icons.grade_rounded),
          ),
        ),
      ],
    );
  }
}
