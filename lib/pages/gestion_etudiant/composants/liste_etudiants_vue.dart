import 'package:flutter/material.dart';

import '../modeles/etudiant.modele.dart';

// Composant dédié à l'affichage des étudiants renvoyés par le service
class ListeEtudiantsVue extends StatelessWidget {
  final List<Etudiant> etudiants;
  final ValueChanged<Etudiant> surSelectionEtudiant;

  const ListeEtudiantsVue({
    super.key,
    required this.etudiants,
    required this.surSelectionEtudiant,
  });

  @override
  Widget build(BuildContext context) {
    if (etudiants.isEmpty) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Center(
          child: Text(
            'Aucun étudiant affiché pour le moment.',
            style: TextStyle(fontSize: 15, color: Colors.grey),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Étudiants (${etudiants.length}) — touchez une ligne pour remplir le formulaire',
          style: TextStyle(fontSize: 14, color: Colors.black54),
        ),
        SizedBox(height: 8),
        ListView.separated(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: etudiants.length,
          separatorBuilder: (_, __) => SizedBox(height: 8),
          itemBuilder: (context, index) {
            final Etudiant etudiant = etudiants[index];
            return Card(
              elevation: 1,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.amberAccent,
                  foregroundColor: Colors.green,
                  child: Text(
                    etudiant.identifiant?.toString() ?? '-',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                title: Text(
                  '${etudiant.prenom} ${etudiant.nom}',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Naissance : ${etudiant.dateNaissance}'),
                    if (etudiant.matiere.isNotEmpty || etudiant.enseignant.isNotEmpty)
                      Text(
                        '${etudiant.matiere.isNotEmpty ? etudiant.matiere : "-"} — ${etudiant.enseignant.isNotEmpty ? etudiant.enseignant : "-"}',
                      ),
                    if (etudiant.note != null || etudiant.statut.isNotEmpty)
                      Text(
                        'Note : ${etudiant.note != null ? "${etudiant.note!.toStringAsFixed(2)}/20" : "-"}  •  ${etudiant.statut.isNotEmpty ? etudiant.statut.toUpperCase() : ""}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: etudiant.estValidee
                              ? Colors.green.shade700
                              : Colors.red.shade700,
                        ),
                      ),
                  ],
                ),
                isThreeLine: true,
                trailing: Icon(Icons.touch_app, color: Colors.green, size: 20),
                onTap: () => surSelectionEtudiant(etudiant),
              ),
            );
          },
        ),
      ],
    );
  }
}
